C3AlignZero30 equ 0x0
C3AlignZero27 equ 0x0
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x006a101d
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
; Script API declaration C3ScriptWorld.RegisterCalendar[222], VA 006A101D..006A105B
    db `ByHandle(const reghnd: Integer; groupindex: Integer): Integer`
    db 0
opaque 0x3e, 0x2a045b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[223], VA 006A105C..006A10B4
    dd -1, 79
    db ` function GetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[224], VA 006A10B4..006A1112
    dd -1, 85
    db ` function GetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer`
    db 0
opaque 0xf5, 0x2a0512, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[225], VA 006A1114..006A1164
    dd -1, 71
    db ` function AIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[226], VA 006A1164..006A11D5
    dd -1, 104
    db ` function AIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: boolean): Integer`
    db 0
opaque 0x1b8, 0x2a05d5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[227], VA 006A11D8..006A1236
    dd -1, 85
    db `procedure AIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: boolean)`
    db 0
opaque 0x219, 0x2a0636, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[228], VA 006A1238..006A1280
    dd -1, 63
    db `procedure AIRegionDoClearObjectsByHandle(const reghnd: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[229], VA 006A1280..006A12D4
    dd -1, 75
    db ` function GetAIRegionNotifyStateNameByHandle(const reghnd: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[230], VA 006A12D4..006A132F
    dd -1, 82
    db `procedure SetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: String)`
    db 0
opaque 0x312, 0x2a072f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[231], VA 006A1330..006A1397
    dd -1, 94
    db `procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Float)`
    db 0
opaque 0x37a, 0x2a0797, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[232], VA 006A1398..006A13FB
    dd -1, 90
    db `procedure SetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Float)`
    db 0
opaque 0x3de, 0x2a07fb, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[233], VA 006A13FC..006A143C
    dd -1, 55
    db `procedure DeleteAIRegionByHandle(const reghnd: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[234], VA 006A143C..006A147D
    dd -1, 56
    db `procedure DeleteAIRegionByIndex(const airegind: Integer)`
    db 0
opaque 0x460, 0x2a087d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[235], VA 006A1480..006A14C1
    dd -1, 56
    db `procedure AIRegionSaveToTextFile(const filename: String)`
    db 0
opaque 0x4a4, 0x2a08c1, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[236], VA 006A14C4..006A1507
    dd -1, 58
    db `procedure AIRegionLoadFromTextFile(const filename: String)`
    db 0
opaque 0x4ea, 0x2a0907, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[237], VA 006A1508..006A154A
    dd -1, 57
    db `procedure AIRegionFromParserStruct(const parser: Integer)`
    db 0
opaque 0x52d, 0x2a094a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[238], VA 006A154C..006A158C
    dd -1, 55
    db `procedure AIRegionToParserStruct(const parser: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[239], VA 006A158C..006A15DC
    dd -1, 71
    db ` function GetAIRegionStateMachineHandle(const reghnd: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[240], VA 006A15DC..006A1632
    dd -1, 77
    db ` function GetAIRegionStateMachineHandleByName(const regname: String): Integer`
    db 0
opaque 0x615, 0x2a0a32, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[241], VA 006A1634..006A1685
    dd -1, 72
    db ` function GetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean`
    db 0
opaque 0x668, 0x2a0a85, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[242], VA 006A1688..006A16E8
    dd -1, 87
    db `procedure SetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[243], VA 006A16E8..006A1737
    dd -1, 70
    db ` function GetAIRegionOnProgressByHandle(const reghnd: Integer): String`
    db 0
opaque 0x71a, 0x2a0b37, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[244], VA 006A1738..006A1799
    dd -1, 88
    db `procedure SetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: String)`
    db 0
opaque 0x77c, 0x2a0b99, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[245], VA 006A179C..006A17EA
    dd -1, 69
    db ` function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer`
    db 0
opaque 0x7cd, 0x2a0bea, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[246], VA 006A17EC..006A183B
    dd -1, 70
    db `procedure SetAIRegionIntervalByHandle(const reghnd, interval: Integer)`
    db 0
opaque 0x81e, 0x2a0c3b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[247], VA 006A183C..006A188C
    dd -1, 71
    db ` function GetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[248], VA 006A188C..006A18DA
    dd -1, 69
    db `procedure SetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer)`
    db 0
opaque 0x8bd, 0x2a0cda, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[249], VA 006A18DC..006A192A
    dd -1, 69
    db ` function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer`
    db 0
opaque 0x90d, 0x2a0d2a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[250], VA 006A192C..006A197B
    dd -1, 70
    db `procedure SetAIRegionScanModeByHandle(const reghnd, scanmode: Integer)`
    db 0
opaque 0x95e, 0x2a0d7b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[251], VA 006A197C..006A19CA
    dd -1, 69
    db ` function GetAIRegionOnIncludeByHandle(const reghnd: Integer): String`
    db 0
opaque 0x9ad, 0x2a0dca, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[252], VA 006A19CC..006A1A2B
    dd -1, 86
    db `procedure SetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: String)`
    db 0
opaque 0xa0e, 0x2a0e2b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[253], VA 006A1A2C..006A1A7A
    dd -1, 69
    db ` function GetAIRegionOnDecludeByHandle(const reghnd: Integer): String`
    db 0
opaque 0xa5d, 0x2a0e7a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[254], VA 006A1A7C..006A1ADB
    dd -1, 86
    db `procedure SetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: String)`
    db 0
opaque 0xabe, 0x2a0edb, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[255], VA 006A1ADC..006A1B29
    dd -1, 68
    db ` function GetAIRegionOnNotifyByHandle(const reghnd: Integer): String`
    db 0
opaque 0xb0c, 0x2a0f29, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[256], VA 006A1B2C..006A1B89
    dd -1, 84
    db `procedure SetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: String)`
    db 0
opaque 0xb6c, 0x2a0f89, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[257], VA 006A1B8C..006A1BDF
    dd -1, 74
    db ` function GetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean`
    db 0
opaque 0xbc2, 0x2a0fdf, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[258], VA 006A1BE0..006A1C45
    dd -1, 92
    db `procedure SetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean)`
    db 0
opaque 0xc28, 0x2a1045, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[259], VA 006A1C48..006A1C9A
    dd -1, 73
    db ` function GetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean`
    db 0
opaque 0xc7d, 0x2a109a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[260], VA 006A1C9C..006A1CF9
    dd -1, 84
    db `procedure SetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean)`
    db 0
opaque 0xcdc, 0x2a10f9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[261], VA 006A1CFC..006A1D4F
    dd -1, 74
    db ` function GetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean`
    db 0
opaque 0xd32, 0x2a114f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[262], VA 006A1D50..006A1DAE
    dd -1, 85
    db `procedure SetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean)`
    db 0
opaque 0xd91, 0x2a11ae, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[263], VA 006A1DB0..006A1E04
    dd -1, 75
    db ` function GetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[264], VA 006A1E04..006A1E63
    dd -1, 86
    db `procedure SetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean)`
    db 0
opaque 0xe46, 0x2a1263, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[265], VA 006A1E64..006A1EB8
    dd -1, 75
    db ` function GetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[266], VA 006A1EB8..006A1F17
    dd -1, 86
    db `procedure SetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean)`
    db 0
opaque 0xefa, 0x2a1317, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[267], VA 006A1F18..006A1F68
    dd -1, 71
    db ` function GetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[268], VA 006A1F68..006A1FC3
    dd -1, 82
    db `procedure SetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean)`
    db 0
opaque 0xfa6, 0x2a13c3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[269], VA 006A1FC4..006A1FF9
    dd -1, 44
    db `procedure SetTerrainBordersStep(step: Float)`
    db 0
opaque 0xfdc, 0x2a13f9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[270], VA 006A1FFC..006A202B
    dd -1, 38
    db ` function GetTerrainBordersStep: Float`
    db 0
opaque 0x100e, 0x2a142b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[271], VA 006A202C..006A2053
    dd -1, 30
    db `procedure TerrainBordersSmooth`
    db 0
opaque 0x1036, 0x2a1453, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[272], VA 006A2054..006A207E
    dd -1, 33
    db `procedure TerrainBordersNormalize`
    db 0
opaque 0x1061, 0x2a147e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[273], VA 006A2080..006A20BD
    dd -1, 52
    db `procedure SetTerrainBordersEnabled(enabled: Boolean)`
    db 0
opaque 0x10a0, 0x2a14bd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[274], VA 006A20C0..006A20F4
    dd -1, 43
    db ` function GetTerrainBordersEnabled: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[275], VA 006A20F4..006A212C
    dd -1, 47
    db `procedure SetCurrentHDRIndex(hdrindex: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[276], VA 006A212C..006A215A
    dd -1, 37
    db ` function GetCurrentHDRIndex: Integer`
    db 0
opaque 0x113d, 0x2a155a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[277], VA 006A215C..006A2196
    dd -1, 49
    db `procedure SetCurrentPHDRIndex(phdrindex: Integer)`
    db 0
opaque 0x1179, 0x2a1596, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[278], VA 006A2198..006A21C7
    dd -1, 38
    db ` function GetCurrentPHDRIndex: Integer`
    db 0
opaque 0x11aa, 0x2a15c7, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[279], VA 006A21C8..006A2206
    dd -1, 53
    db `procedure SetDateTimeManagerEnabled(enabled: Boolean)`
    db 0
opaque 0x11e9, 0x2a1606, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[280], VA 006A2208..006A223D
    dd -1, 44
    db ` function GetDateTimeManagerEnabled: Boolean`
    db 0
opaque 0x1220, 0x2a163d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[281], VA 006A2240..006A2288
    dd -1, 63
    db `procedure ImportCameras(const filename: String; clear: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[282], VA 006A2288..006A22C0
    dd -1, 47
    db `procedure ExportCameras(const filename: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[283], VA 006A22C0..006A230C
    dd -1, 67
    db `procedure ImportTextCameras(const filename: String; clear: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[284], VA 006A230C..006A2348
    dd -1, 51
    db `procedure ExportTextCameras(const filename: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[285], VA 006A2348..006A2372
    dd -1, 33
    db ` function GetDOFEnable(): Boolean`
    db 0
opaque 0x1355, 0x2a1772, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[286], VA 006A2374..006A23A7
    dd -1, 42
    db `procedure SetDOFEnable(const val: Boolean)`
    db 0
opaque 0x138a, 0x2a17a7, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[287], VA 006A23A8..006A23D3
    dd -1, 34
    db ` function GetSSAOEnable(): Boolean`
    db 0
opaque 0x13b6, 0x2a17d3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[288], VA 006A23D4..006A2408
    dd -1, 43
    db `procedure SetSSAOEnable(const val: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[289], VA 006A2408..006A2433
    dd -1, 34
    db ` function GetFXAAEnable(): Boolean`
    db 0
opaque 0x1416, 0x2a1833, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[290], VA 006A2434..006A2468
    dd -1, 43
    db `procedure SetFXAAEnable(const val: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[291], VA 006A2468..006A24A8
    dd -1, 55
    db `procedure SetTextureFilteringQuality(const val: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[292], VA 006A24A8..006A24DD
    dd -1, 44
    db `procedure SetAntiAliasing(const val: String)`
    db 0
opaque 0x14c0, 0x2a18dd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[293], VA 006A24E0..006A2515
    dd -1, 44
    db ` function GetTextureFilteringQuality: String`
    db 0
opaque 0x14f8, 0x2a1915, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[294], VA 006A2518..006A2542
    dd -1, 33
    db ` function GetAntiAliasing: String`
    db 0
opaque 0x1525, 0x2a1942, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[295], VA 006A2544..006A2576
    dd -1, 41
    db `procedure SetVSyncMode(const val: String)`
    db 0
opaque 0x1559, 0x2a1976, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[296], VA 006A2578..006A259F
    dd -1, 30
    db ` function GetVSyncMode: String`
    db 0
opaque 0x1582, 0x2a199f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[297], VA 006A25A0..006A25D4
    dd -1, 43
    db ` function RayCastHeight(x, y: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[298], VA 006A25D4..006A263A
    dd -1, 93
    db ` function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float): Boolean`
    db 0
opaque 0x161d, 0x2a1a3a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[299], VA 006A263C..006A267F
    dd -1, 58
    db ` function RayCastWater(x, y: Float; var h: Float): Boolean`
    db 0
opaque 0x1662, 0x2a1a7f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[300], VA 006A2680..006A26D8
    dd -1, 79
    db ` function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[301], VA 006A26D8..006A272C
    dd -1, 75
    db ` function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[302], VA 006A272C..006A277C
    dd -1, 71
    db ` function GetMapMinHeight(const x, y: Integer; const rad: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[303], VA 006A277C..006A27CC
    dd -1, 71
    db ` function GetMapMaxHeight(const x, y: Integer; const rad: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[304], VA 006A27CC..006A282F
    dd -1, 90
    db `procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh: Float)`
    db 0
opaque 0x1812, 0x2a1c2f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[305], VA 006A2830..006A2883
    dd -1, 74
    db ` function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float`
    db 0
opaque 0x1866, 0x2a1c83, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[306], VA 006A2884..006A28DC
    dd -1, 79
    db ` function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[307], VA 006A28DC..006A2930
    dd -1, 75
    db ` function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[308], VA 006A2930..006A2984
    dd -1, 75
    db ` function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[309], VA 006A2984..006A29EB
    dd -1, 94
    db `procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh, maxh: Float)`
    db 0
opaque 0x19ce, 0x2a1deb, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[310], VA 006A29EC..006A2A39
    dd -1, 68
    db ` function GetClimaticZoneIndexByParams(const tile: Integer): Integer`
    db 0
opaque 0x1a1c, 0x2a1e39, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[311], VA 006A2A3C..006A2A9E
    dd -1, 89
    db `procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername: String)`
    db 0
opaque 0x1a81, 0x2a1e9e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[312], VA 006A2AA0..006A2B05
    dd -1, 92
    db `procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername: String)`
    db 0
opaque 0x1ae8, 0x2a1f05, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[313], VA 006A2B08..006A2B5F
    dd -1, 78
    db `procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer)`
    db 0
opaque 0x1b42, 0x2a1f5f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[314], VA 006A2B60..006A2C4F
    dd -1, 230
    db `procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean)`
    db 0
opaque 0x1c32, 0x2a204f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[315], VA 006A2C50..006A2C94
    dd -1, 59
    db ` function GetGameObjectListByIndex(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[316], VA 006A2C94..006A2CC8
    dd -1, 43
    db ` function GetGameObjectListCount(): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[317], VA 006A2CC8..006A2D11
    dd -1, 64
    db `procedure GetDecalsInArea(const x, y: Integer; const rad: Float)`
    db 0
opaque 0x1cf4, 0x2a2111, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[318], VA 006A2D14..006A2D8A
    dd -1, 109
    db ` function IsChildInCircle(const centerx, centery, radius: Float; const playername, basename: String): Boolean`
    db 0
opaque 0x1d6d, 0x2a218a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[319], VA 006A2D8C..006A2DFA
    dd -1, 101
    db ` function IsDecalInCircle(const centerx, centery, radius: Float; const materialname: String): Boolean`
    db 0
opaque 0x1ddd, 0x2a21fa, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[320], VA 006A2DFC..006A2E6D
    dd -1, 104
    db ` function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Float): Integer`
    db 0
opaque 0x1e50, 0x2a226d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[321], VA 006A2E70..006A2EBE
    dd -1, 69
    db ` function GetDecalMaterialNameByHandle(const handle: Integer): String`
    db 0
opaque 0x1ea1, 0x2a22be, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[322], VA 006A2EC0..006A2EFD
    dd -1, 52
    db ` function GetTileIndex(const i, j: Integer): Integer`
    db 0
opaque 0x1ee0, 0x2a22fd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[323], VA 006A2F00..006A2F3A
    dd -1, 49
    db `procedure SetTileIndex(const i, j, tile: Integer)`
    db 0
opaque 0x1f1d, 0x2a233a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[324], VA 006A2F3C..006A2F77
    dd -1, 50
    db ` function GetTileName(const i, j: Integer): String`
    db 0
opaque 0x1f5a, 0x2a2377, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[325], VA 006A2F78..006A2FB1
    dd -1, 48
    db ` function GetWater(const i, j: Integer): Boolean`
    db 0
opaque 0x1f94, 0x2a23b1, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[326], VA 006A2FB4..006A3002
    dd -1, 69
    db ` function GetWaterExt(const x, y: Float; var woffset: Float): Boolean`
    db 0
opaque 0x1fe5, 0x2a2402, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[327], VA 006A3004..006A3045
    dd -1, 56
    db ` function GetRiverMapValue(const i, j: Integer): Boolean`
    db 0
opaque 0x2028, 0x2a2445, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[328], VA 006A3048..006A30A2
    dd -1, 81
    db ` function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float`
    db 0
opaque 0x2085, 0x2a24a2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[329], VA 006A30A4..006A30E3
    dd -1, 54
    db `procedure BreakWallByGOHandle(const gohandle: Integer)`
    db 0
opaque 0x20c6, 0x2a24e3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[330], VA 006A30E4..006A310B
    dd -1, 30
    db `procedure PrepareSpaceChildren`
    db 0
opaque 0x20ee, 0x2a250b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[331], VA 006A310C..006A3134
    dd -1, 31
    db ` function GetWallCount: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[332], VA 006A3134..006A31A2
    dd -1, 101
    db ` function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Float): Boolean`
    db 0
opaque 0x2185, 0x2a25a2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[333], VA 006A31A4..006A320B
    dd -1, 94
    db ` function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float): Boolean`
    db 0
opaque 0x21ee, 0x2a260b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[334], VA 006A320C..006A3262
    dd -1, 77
    db `procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float)`
    db 0
opaque 0x2245, 0x2a2662, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[335], VA 006A3264..006A32D6
    dd -1, 105
    db `procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float; var index: Integer)`
    db 0
opaque 0x22b9, 0x2a26d6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[336], VA 006A32D8..006A3320
    dd -1, 63
    db ` function IsPointInsideCastle(const posx, posy: Float): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[337], VA 006A3320..006A3360
    dd -1, 55
    db `procedure LoadPatterns(const binload, objload: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[338], VA 006A3360..006A33A6
    dd -1, 61
    db `procedure UnloadPatterns(const binunload, objunload: Boolean)`
    db 0
opaque 0x2389, 0x2a27a6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[339], VA 006A33A8..006A33D4
    dd -1, 35
    db `procedure MapGeneratorSmoothTiles()`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[340], VA 006A33D4..006A346B
    dd -1, 142
    db `procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float)`
    db 0
opaque 0x244e, 0x2a286b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[341], VA 006A346C..006A34E6
    dd -1, 113
    db `procedure StandPattern(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float)`
    db 0
opaque 0x24c9, 0x2a28e6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[342], VA 006A34E8..006A35B4
    dd -1, 195
    db ` function StandPatternAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[343], VA 006A35B4..006A369D
    dd -1, 224
    db ` function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer`
    db 0
opaque 0x2680, 0x2a2a9d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[344], VA 006A36A0..006A36EA
    dd -1, 65
    db ` function GetPatternMaskWidth(const patternname: String): Integer`
    db 0
opaque 0x26cd, 0x2a2aea, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[345], VA 006A36EC..006A3737
    dd -1, 66
    db ` function GetPatternMaskHeight(const patternname: String): Integer`
    db 0
opaque 0x271a, 0x2a2b37, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[346], VA 006A3738..006A3791
    dd -1, 80
    db ` function GetPatternMaskValue(const patternname: String; i, j: Integer): Boolean`
    db 0
opaque 0x2774, 0x2a2b91, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[347], VA 006A3794..006A37DA
    dd -1, 61
    db ` function GetPatternOffsetX(const patternname: String): Float`
    db 0
opaque 0x27bd, 0x2a2bda, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[348], VA 006A37DC..006A3822
    dd -1, 61
    db ` function GetPatternOffsetZ(const patternname: String): Float`
    db 0
opaque 0x2805, 0x2a2c22, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[349], VA 006A3824..006A386E
    dd -1, 65
    db ` function GetPatternMaskStand(const patternname: String): Boolean`
    db 0
opaque 0x2851, 0x2a2c6e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[350], VA 006A3870..006A38BD
    dd -1, 68
    db ` function GetPatternInvMaskStand(const patternname: String): Boolean`
    db 0
opaque 0x28a0, 0x2a2cbd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[351], VA 006A38C0..006A3903
    dd -1, 58
    db ` function GetPatternMapValue(const i, j: Integer): Boolean`
    db 0
opaque 0x28e6, 0x2a2d03, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[352], VA 006A3904..006A393A
    dd -1, 45
    db `procedure ResetPatternMap(const val: Boolean)`
    db 0
opaque 0x291d, 0x2a2d3a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[353], VA 006A393C..006A399A
    dd -1, 85
    db `procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)`
    db 0
opaque 0x297d, 0x2a2d9a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[354], VA 006A399C..006A3A0D
    dd -1, 104
    db `procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)`
    db 0
opaque 0x29f0, 0x2a2e0d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[355], VA 006A3A10..006A3A81
    dd -1, 104
    db `procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)`
    db 0
opaque 0x2a64, 0x2a2e81, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[356], VA 006A3A84..006A3AFD
    dd -1, 112
    db `procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean)`
    db 0
opaque 0x2ae0, 0x2a2efd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[357], VA 006A3B00..006A3B5E
    dd -1, 85
    db `procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)`
    db 0
opaque 0x2b41, 0x2a2f5e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[358], VA 006A3B60..006A3BD8
    dd -1, 111
    db `procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[359], VA 006A3BD8..006A3C9A
    dd -1, 185
    db `procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean)`
    db 0
opaque 0x2c7d, 0x2a309a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[360], VA 006A3C9C..006A3CD8
    dd -1, 51
    db ` function GetHeightData(const x, y: Integer): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[361], VA 006A3CD8..006A3D28
    dd -1, 71
    db `procedure SetHeightData(const x, y: Integer; const cheightvalue: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[362], VA 006A3D28..006A3D57
    dd -1, 38
    db ` function GetTerrainColorMode: Integer`
    db 0
opaque 0x2d3a, 0x2a3157, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[363], VA 006A3D58..006A3D93
    dd -1, 50
    db `procedure SetTerrainColorMode(const mode: Integer)`
    db 0
opaque 0x2d76, 0x2a3193, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[364], VA 006A3D94..006A3E07
    dd -1, 106
    db `procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b: Float; var a: Float)`
    db 0
opaque 0x2dea, 0x2a3207, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[365], VA 006A3E08..006A3E5C
    dd -1, 75
    db `procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[366], VA 006A3E5C..006A3EAA
    dd -1, 69
    db `procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean)`
    db 0
opaque 0x2e8d, 0x2a32aa, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[367], VA 006A3EAC..006A3EF4
    dd -1, 63
    db ` function FindUniqIdByGameObject(const gohnd: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[368], VA 006A3EF4..006A3F39
    dd -1, 60
    db ` function FindGameObjectByUniqId(const id: Integer): Integer`
    db 0
opaque 0x2f1c, 0x2a3339, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[369], VA 006A3F3C..006A3F92
    dd -1, 77
    db ` function PutDecalByName(const x, y: Float; const decalname: String): Integer`
    db 0
opaque 0x2f75, 0x2a3392, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[370], VA 006A3F94..006A3FD3
    dd -1, 54
    db `procedure DestroyDecalByHandle(const dhandle: Integer)`
    db 0
opaque 0x2fb6, 0x2a33d3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[371], VA 006A3FD4..006A400F
    dd -1, 50
    db `procedure SetVisibilityCulling(const val: Boolean)`
    db 0
opaque 0x2ff2, 0x2a340f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[372], VA 006A4010..006A4040
    dd -1, 39
    db ` function GetVisibilityCulling: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[373], VA 006A4040..006A4086
    dd -1, 61
    db `procedure SetObjectBasedVisibilityCulling(const val: Boolean)`
    db 0
opaque 0x3069, 0x2a3486, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[374], VA 006A4088..006A40C3
    dd -1, 50
    db ` function GetObjectBasedVisibilityCulling: Boolean`
    db 0
opaque 0x30a6, 0x2a34c3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[375], VA 006A40C4..006A4103
    dd -1, 54
    db `procedure SetTerrainBordersVisible(const val: Boolean)`
    db 0
opaque 0x30e6, 0x2a3503, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[376], VA 006A4104..006A4138
    dd -1, 43
    db ` function GetTerrainBordersVisible: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[377], VA 006A4138..006A4170
    dd -1, 47
    db `procedure SetTerrainVisible(const val: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[378], VA 006A4170..006A419D
    dd -1, 36
    db ` function GetTerrainVisible: Boolean`
    db 0
opaque 0x3180, 0x2a359d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[379], VA 006A41A0..006A41DE
    dd -1, 53
    db `procedure SetTerrainRayCastPrecison(const val: Float)`
    db 0
opaque 0x31c1, 0x2a35de, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[380], VA 006A41E0..006A4213
    dd -1, 42
    db ` function GetTerrainRayCastPrecison: Float`
    db 0
opaque 0x31f6, 0x2a3613, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[381], VA 006A4214..006A4239
    dd -1, 28
    db `procedure ViewerBufferRender`
    db 0
opaque 0x321c, 0x2a3639, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[382], VA 006A423C..006A4265
    dd -1, 32
    db `procedure ViewerBufferInvalidate`
    db 0
opaque 0x3248, 0x2a3665, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[383], VA 006A4268..006A428D
    dd -1, 28
    db `procedure ViewerBufferUpdate`
    db 0
opaque 0x3270, 0x2a368d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[384], VA 006A4290..006A42BC
    dd -1, 35
    db `procedure CadencerProgressDeltaTime`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[385], VA 006A42BC..006A42DC
    dd -1, 23
    db `procedure CadencerReset`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[386], VA 006A42DC..006A42FF
    dd -1, 26
    db `procedure CadencerProgress`
    db 0
opaque 0x32e2, 0x2a36ff, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[387], VA 006A4300..006A4332
    dd -1, 41
    db ` function GetCadencerSleepLength: Integer`
    db 0
opaque 0x3315, 0x2a3732, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[388], VA 006A4334..006A4369
    dd -1, 44
    db `procedure SetCadencerSleepLength(v: Integer)`
    db 0
opaque 0x334c, 0x2a3769, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[389], VA 006A436C..006A439F
    dd -1, 42
    db ` function GetCadencerTimeMultiplier: Float`
    db 0
opaque 0x3382, 0x2a379f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[390], VA 006A43A0..006A43D6
    dd -1, 45
    db `procedure SetCadencerTimeMultiplier(v: Float)`
    db 0
opaque 0x33b9, 0x2a37d6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[391], VA 006A43D8..006A4403
    dd -1, 34
    db ` function GetCadencerMode: Integer`
    db 0
opaque 0x33e6, 0x2a3803, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[392], VA 006A4404..006A4432
    dd -1, 37
    db `procedure SetCadencerMode(v: Integer)`
    db 0
opaque 0x3415, 0x2a3832, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[393], VA 006A4434..006A4456
    dd -1, 25
    db `procedure CadencerRestart`
    db 0
opaque 0x3439, 0x2a3856, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[394], VA 006A4458..006A4485
    dd -1, 36
    db ` function ASAPCadencerCount: Integer`
    db 0
opaque 0x3468, 0x2a3885, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[395], VA 006A4488..006A44A9
    dd -1, 24
    db `procedure UnlockUpdating`
    db 0
opaque 0x348c, 0x2a38a9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[396], VA 006A44AC..006A44D5
    dd -1, 32
    db ` function FramesPerSecond: Float`
    db 0
opaque 0x34b8, 0x2a38d5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[397], VA 006A44D8..006A4519
    dd -1, 56
    db ` function FramesPerSecondText(decimals: Integer): String`
    db 0
opaque 0x34fc, 0x2a3919, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[398], VA 006A451C..006A457E
    dd -1, 89
    db `procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean)`
    db 0
opaque 0x3561, 0x2a397e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[399], VA 006A4580..006A45DE
    dd -1, 85
    db `procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)`
    db 0
opaque 0x35c1, 0x2a39de, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[400], VA 006A45E0..006A4675
    dd -1, 140
    db `procedure DecalSetManagerBuildConnections(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer)`
    db 0
opaque 0x3658, 0x2a3a75, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[401], VA 006A4678..006A471A
    dd -1, 153
    db `procedure DecalSetManagerBuildConnections64(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer)`
    db 0
opaque 0x36fd, 0x2a3b1a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[402], VA 006A471C..006A47AE
    dd -1, 137
    db ` function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Float; const libdecalname, decalname: String): Integer`
    db 0
opaque 0x3791, 0x2a3bae, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[403], VA 006A47B0..006A4893
    dd -1, 218
    db `procedure GetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: String)`
    db 0
opaque 0x3876, 0x2a3c93, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[404], VA 006A4894..006A496B
    dd -1, 206
    db `procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: String)`
    db 0
opaque 0x394e, 0x2a3d6b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[405], VA 006A496C..006A49AC
    dd -1, 55
    db ` function GetDecalNameByHandle(dechnd: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[406], VA 006A49AC..006A49F5
    dd -1, 64
    db `procedure SetDecalNameByHandle(dechnd: Integer; decname: String)`
    db 0
opaque 0x39d8, 0x2a3df5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[407], VA 006A49F8..006A4A45
    dd -1, 68
    db `procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float)`
    db 0
opaque 0x3a28, 0x2a3e45, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[408], VA 006A4A48..006A4A91
    dd -1, 64
    db `procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float)`
    db 0
opaque 0x3a74, 0x2a3e91, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[409], VA 006A4A94..006A4ADB
    dd -1, 62
    db ` function GetDecalTexRollAngleByHandle(dechnd: Integer): Float`
    db 0
opaque 0x3abe, 0x2a3edb, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[410], VA 006A4ADC..006A4B31
    dd -1, 76
    db `procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float)`
    db 0
opaque 0x3b14, 0x2a3f31, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[411], VA 006A4B34..006A4B80
    dd -1, 67
    db ` function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[412], VA 006A4B80..006A4BDD
    dd -1, 84
    db `procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)`
    db 0
opaque 0x3bc0, 0x2a3fdd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[413], VA 006A4BE0..006A4C26
    dd -1, 61
    db ` function GetDecalParentHndByHandle(dechnd: Integer): Integer`
    db 0
opaque 0x3c09, 0x2a4026, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[414], VA 006A4C28..006A4C70
    dd -1, 63
    db `procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[415], VA 006A4C70..006A4CB2
    dd -1, 57
    db `procedure DoDecalPositionChangedByHandle(dechnd: Integer)`
    db 0
opaque 0x3c95, 0x2a40b2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[416], VA 006A4CB4..006A4CF4
    dd -1, 55
    db `procedure DoDecalSeasonChangedByHandle(dechnd: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[417], VA 006A4CF4..006A4D42
    dd -1, 69
    db ` function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer`
    db 0
opaque 0x3d25, 0x2a4142, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[418], VA 006A4D44..006A4D91
    dd -1, 68
    db ` function DecalManagerGetDecalHandleByName(decname: String): Integer`
    db 0
opaque 0x3d74, 0x2a4191, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[419], VA 006A4D94..006A4DF0
    dd -1, 83
    db ` function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[420], VA 006A4DF0..006A4E40
    dd -1, 71
    db ` function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[421], VA 006A4E40..006A4E75
    dd -1, 44
    db ` function DecalManagerGetDecalCount: Integer`
    db 0
opaque 0x3e58, 0x2a4275, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[422], VA 006A4E78..006A4E9C
    dd -1, 27
    db `procedure DecalManagerClear`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[423], VA 006A4E9C..006A4ED6
    dd -1, 49
    db `procedure AddObjectToDestroyList(handle: Integer)`
    db 0
opaque 0x3eb9, 0x2a42d6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[424], VA 006A4ED8..006A4EFC
    dd -1, 27
    db ` function IsEditor: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[425], VA 006A4EFC..006A4F20
    dd -1, 27
    db ` function IsEngine: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[426], VA 006A4F20..006A4F47
    dd -1, 30
    db ` function IsEditorAIX: Boolean`
    db 0
opaque 0x3f2a, 0x2a4347, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[427], VA 006A4F48..006A4F97
    dd -1, 70
    db ` function ApplicationInvalidate(const framespersecond: Float): Boolean`
    db 0
opaque 0x3f7a, 0x2a4397, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[428], VA 006A4F98..006A4FC5
    dd -1, 36
    db `procedure ApplicationProcessMessages`
    db 0
opaque 0x3fa8, 0x2a43c5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[429], VA 006A4FC8..006A4FEE
    dd -1, 29
    db ` function FrameCount: Integer`
    db 0
opaque 0x3fd1, 0x2a43ee, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[430], VA 006A4FF0..006A5017
    dd -1, 30
    db ` function LastFrameTime: Float`
    db 0
opaque 0x3ffa, 0x2a4417, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[431], VA 006A5018..006A5042
    dd -1, 33
    db `procedure ResetPerformanceMonitor`
    db 0
opaque 0x4025, 0x2a4442, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[432], VA 006A5044..006A5076
    dd -1, 41
    db ` function GetAppSaveDirectoryPath: String`
    db 0
opaque 0x4059, 0x2a4476, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[433], VA 006A5078..006A50A0
    dd -1, 31
    db ` function GetFogEnable: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[434], VA 006A50A0..006A50D3
    dd -1, 42
    db `procedure SetFogEnable(const val: Boolean)`
    db 0
opaque 0x40b6, 0x2a44d3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[435], VA 006A50D4..006A510E
    dd -1, 49
    db `procedure ResourceLODActorLibraryFullRequestPools`
    db 0
opaque 0x40f1, 0x2a450e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[436], VA 006A5110..006A5144
    dd -1, 43
    db `procedure ResourceLODActorLibraryFullReload`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[437], VA 006A5144..006A5184
    dd -1, 55
    db `procedure ResourceLODActorLibraryDestroyImposterHandles`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[438], VA 006A5184..006A51BF
    dd -1, 50
    db ` function GetResourceLODActorLibraryCount: Integer`
    db 0
opaque 0x41a2, 0x2a45bf, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[439], VA 006A51C0..006A5218
    dd -1, 79
    db ` function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[440], VA 006A5218..006A5273
    dd -1, 82
    db ` function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer`
    db 0
opaque 0x4256, 0x2a4673, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[441], VA 006A5274..006A529D
    dd -1, 32
    db `procedure ResourceTexturesReload`
    db 0
opaque 0x4280, 0x2a469d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[442], VA 006A52A0..006A5343
    dd -1, 154
    db `procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer)`
    db 0
opaque 0x4326, 0x2a4743, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[443], VA 006A5344..006A53DB
    dd -1, 142
    db `procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer)`
    db 0
opaque 0x43be, 0x2a47db, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[444], VA 006A53DC..006A540A
    dd -1, 37
    db ` function GetOGLTextureLODBias: Float`
    db 0
opaque 0x43ed, 0x2a480a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[445], VA 006A540C..006A5440
    dd -1, 43
    db `procedure SetOGLTextureLODBias(bias: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[446], VA 006A5440..006A5491
    dd -1, 72
    db ` function GetLibActorHandleByLibActorName(libactorname: String): Integer`
    db 0
opaque 0x4474, 0x2a4891, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[447], VA 006A5494..006A54D6
    dd -1, 57
    db `procedure LibActorReloadByHandle(libactorhandle: Integer)`
    db 0
opaque 0x44b9, 0x2a48d6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[448], VA 006A54D8..006A5520
    dd -1, 63
    db `procedure LibActorRequestPoolsByHandle(libactorhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[449], VA 006A5520..006A5572
    dd -1, 73
    db `procedure LibActorLoadByHandle(libactorhandle: Integer; filename: String)`
    db 0
opaque 0x4555, 0x2a4972, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[450], VA 006A5574..006A55C6
    dd -1, 73
    db `procedure LibActorSaveByHandle(libactorhandle: Integer; filename: String)`
    db 0
opaque 0x45a9, 0x2a49c6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[451], VA 006A55C8..006A5615
    dd -1, 68
    db `procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer)`
    db 0
opaque 0x45f8, 0x2a4a15, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[452], VA 006A5618..006A5666
    dd -1, 69
    db `procedure LibActorPrepareDistanceMaxByHandle(libactorhandle: Integer)`
    db 0
opaque 0x4649, 0x2a4a66, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[453], VA 006A5668..006A56BA
    dd -1, 73
    db `procedure LibActorDestroyImposterHandlesByHandle(libactorhandle: Integer)`
    db 0
opaque 0x469d, 0x2a4aba, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[454], VA 006A56BC..006A5732
    dd -1, 109
    db `procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Float)`
    db 0
opaque 0x4715, 0x2a4b32, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[455], VA 006A5734..006A5785
    dd -1, 72
    db ` function GetLibActorDistanceMaxByHandle(libactorhandle: Integer): Float`
    db 0
opaque 0x4768, 0x2a4b85, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[456], VA 006A5788..006A57E2
    dd -1, 81
    db `procedure SetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Float)`
    db 0
opaque 0x47c5, 0x2a4be2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[457], VA 006A57E4..006A58AB
    dd -1, 190
    db `procedure GetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled: Boolean; var childpooled: Integer; var poolmindist: Float; var poolmaxdist: Float; var childpoolmaxdist: Float)`
    db 0
opaque 0x488e, 0x2a4cab, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[458], VA 006A58AC..006A5951
    dd -1, 156
    db `procedure SetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean; childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Float)`
    db 0
opaque 0x4934, 0x2a4d51, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[459], VA 006A5954..006A59ED
    dd -1, 144
    db `procedure GetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled: Boolean; var childpooled: Integer; var childpoolmax: Float)`
    db 0
opaque 0x49d0, 0x2a4ded, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[460], VA 006A59F0..006A5A7D
    dd -1, 132
    db `procedure SetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled: Boolean; childpooled: Integer; childpoolmax: Float)`
    db 0
opaque 0x4a60, 0x2a4e7d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[461], VA 006A5A80..006A5ACE
    dd -1, 69
    db `procedure LibActorShaderLODListClearByHandle(libactorhandle: Integer)`
    db 0
opaque 0x4ab1, 0x2a4ece, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[462], VA 006A5AD0..006A5B25
    dd -1, 76
    db ` function LibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer`
    db 0
opaque 0x4b08, 0x2a4f25, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[463], VA 006A5B28..006A5B82
    dd -1, 81
    db ` function GetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer`
    db 0
opaque 0x4b65, 0x2a4f82, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[464], VA 006A5B84..006A5C80
    dd -1, 243
    db `procedure GetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[465], VA 006A5C80..006A5D7C
    dd -1, 243
    db `procedure SetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[466], VA 006A5D7C..006A5DCC
    dd -1, 71
    db `procedure LibActorDynamicUniformsClearByHandle(libactorhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[467], VA 006A5DCC..006A5E23
    dd -1, 78
    db ` function LibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer`
    db 0
opaque 0x4e06, 0x2a5223, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[468], VA 006A5E24..006A5E80
    dd -1, 83
    db ` function GetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[469], VA 006A5E80..006A5F60
    dd -1, 215
    db `procedure GetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[470], VA 006A5F60..006A6038
    dd -1, 207
    db `procedure SetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[471], VA 006A6038..006A6097
    dd -1, 86
    db ` function GetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer`
    db 0
opaque 0x507a, 0x2a5497, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[472], VA 006A6098..006A611C
    dd -1, 123
    db ` function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[473], VA 006A611C..006A61AC
    dd -1, 135
    db `procedure SetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; impostored: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[474], VA 006A61AC..006A62A6
    dd -1, 241
    db `procedure GetLibActorImpDataByHndByInd(hnd,ind: Integer; var fr,smpsz,light,ref,comp,magf,minf: Integer; var imblend,imalpha,impers,imrot: Boolean; var smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)`
    db 0
opaque 0x5289, 0x2a56a6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[475], VA 006A62A8..006A6396
    dd -1, 229
    db `procedure SetLibActorImpDataByHndByInd(hnd,ind: Integer; fr,smpsz,light,ref,comp,magf,minf: Integer; imblend,imalpha,impers,imrot: Boolean; smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)`
    db 0
opaque 0x5379, 0x2a5796, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[476], VA 006A6398..006A640D
    dd -1, 108
    db ` function GetLibActorImpCoronasAddByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer`
    db 0
opaque 0x53f0, 0x2a580d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[477], VA 006A6410..006A6487
    dd -1, 110
    db ` function GetLibActorImpCoronasCountByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer`
    db 0
opaque 0x546a, 0x2a5887, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[478], VA 006A6488..006A652F
    dd -1, 158
    db `procedure GetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; var elevation: Float; var samples: Integer)`
    db 0
opaque 0x5512, 0x2a592f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[479], VA 006A6530..006A65CF
    dd -1, 150
    db `procedure SetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; elevation: Float; samples: Integer)`
    db 0
opaque 0x55b2, 0x2a59cf, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[480], VA 006A65D0..006A6660
    dd -1, 135
    db ` function GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[481], VA 006A6660..006A6704
    dd -1, 155
    db `procedure GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[482], VA 006A6704..006A67AB
    dd -1, 158
    db `procedure GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)`
    db 0
opaque 0x578e, 0x2a5bab, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[483], VA 006A67AC..006A682E
    dd -1, 121
    db ` function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer`
    db 0
opaque 0x5811, 0x2a5c2e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[484], VA 006A6830..006A68BD
    dd -1, 132
    db ` function GetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float`
    db 0
opaque 0x58a0, 0x2a5cbd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[485], VA 006A68C0..006A694D
    dd -1, 132
    db ` function GetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float`
    db 0
opaque 0x5930, 0x2a5d4d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[486], VA 006A6950..006A69EA
    dd -1, 145
    db `procedure SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer; min, max: Float)`
    db 0
opaque 0x59cd, 0x2a5dea, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[487], VA 006A69EC..006A6A30
    dd -1, 59
    db ` function GetDecalVisibleByHandle(dechnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[488], VA 006A6A30..006A6A7D
    dd -1, 68
    db `procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean)`
    db 0
opaque 0x5a60, 0x2a5e7d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[489], VA 006A6A80..006A6AB5
    dd -1, 44
    db ` function DecalManagerGetDecalMaxDist: Float`
    db 0
opaque 0x5a98, 0x2a5eb5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[490], VA 006A6AB8..006A6AF6
    dd -1, 53
    db `procedure DecalManagerSetDecalMaxDist(maxdist: Float)`
    db 0
opaque 0x5ad9, 0x2a5ef6, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[491], VA 006A6AF8..006A6B1E
    dd -1, 29
    db ` function GetUseZLib: Boolean`
    db 0
opaque 0x5b01, 0x2a5f1e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[492], VA 006A6B20..006A6B4B
    dd -1, 34
    db `procedure SetUseZLib(val: Boolean)`
    db 0
opaque 0x5b2e, 0x2a5f4b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[493], VA 006A6B4C..006A6B74
    dd -1, 31
    db ` function GetFormatMap: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[494], VA 006A6B74..006A6BA1
    dd -1, 36
    db `procedure SetFormatMap(val: Integer)`
    db 0
opaque 0x5b84, 0x2a5fa1, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[495], VA 006A6BA4..006A6BC5
    dd -1, 24
    db `procedure TopologyCreate`
    db 0
opaque 0x5ba8, 0x2a5fc5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[496], VA 006A6BC8..006A6BF3
    dd -1, 34
    db ` function IsTopologyExist: Boolean`
    db 0
opaque 0x5bd6, 0x2a5ff3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[497], VA 006A6BF4..006A6C3B
    dd -1, 62
    db `procedure TopologyAddPathGameObjectByHandle(gohandle: Integer)`
    db 0
opaque 0x5c1e, 0x2a603b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[498], VA 006A6C3C..006A6C6B
    dd -1, 38
    db `procedure TopologyClearPathGameObjects`
    db 0
opaque 0x5c4e, 0x2a606b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[499], VA 006A6C6C..006A6CAE
    dd -1, 57
    db `procedure TopologyAddPathGroupByHandle(grhandle: Integer)`
    db 0
opaque 0x5c91, 0x2a60ae, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[500], VA 006A6CB0..006A6CDA
    dd -1, 33
    db `procedure TopologyClearPathGroups`
    db 0
opaque 0x5cbd, 0x2a60da, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[501], VA 006A6CDC..006A6CFE
    dd -1, 25
    db `procedure TopologyGetPath`
    db 0
opaque 0x5ce1, 0x2a60fe, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[502], VA 006A6D00..006A6D4C
    dd -1, 67
    db `procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[503], VA 006A6D4C..006A6D6C
    dd -1, 23
    db `procedure TopologyBuild`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[504], VA 006A6D6C..006A6D99
    dd -1, 36
    db `procedure TopologyRecalcAllQuadTrees`
    db 0
opaque 0x5d7c, 0x2a6199, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[505], VA 006A6D9C..006A6DDC
    dd -1, 55
    db `procedure TopologyUpdate(minx, miny, maxx, maxy: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[506], VA 006A6DDC..006A6E0B
    dd -1, 38
    db ` function TopologyGetZoneSize: Integer`
    db 0
opaque 0x5dee, 0x2a620b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[507], VA 006A6E0C..006A6E40
    dd -1, 43
    db `procedure TopologySetZoneSize(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[508], VA 006A6E40..006A6E72
    dd -1, 41
    db ` function TopologyGetMaxZoneSize: Integer`
    db 0
opaque 0x5e55, 0x2a6272, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[509], VA 006A6E74..006A6EAB
    dd -1, 46
    db `procedure TopologySetMaxZoneSize(val: Integer)`
    db 0
opaque 0x5e8e, 0x2a62ab, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[510], VA 006A6EAC..006A6EE3
    dd -1, 46
    db ` function TopologyGetTopologyQuadTree: Integer`
    db 0
opaque 0x5ec6, 0x2a62e3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[511], VA 006A6EE4..006A6F20
    dd -1, 51
    db `procedure TopologySetTopologyQuadTree(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[512], VA 006A6F20..006A6F53
    dd -1, 42
    db ` function TopologyGetPathQuadTree: Integer`
    db 0
opaque 0x5f36, 0x2a6353, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[513], VA 006A6F54..006A6F8C
    dd -1, 47
    db `procedure TopologySetPathQuadTree(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[514], VA 006A6F8C..006A6FC3
    dd -1, 46
    db ` function TopologyGetTopologyPriority: Integer`
    db 0
opaque 0x5fa6, 0x2a63c3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[515], VA 006A6FC4..006A7000
    dd -1, 51
    db `procedure TopologySetTopologyPriority(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[516], VA 006A7000..006A7033
    dd -1, 42
    db ` function TopologyGetPathPriority: Integer`
    db 0
opaque 0x6016, 0x2a6433, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[517], VA 006A7034..006A706C
    dd -1, 47
    db `procedure TopologySetPathPriority(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[518], VA 006A706C..006A70A2
    dd -1, 45
    db ` function TopologyGetPosSearchRadius: Integer`
    db 0
opaque 0x6085, 0x2a64a2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[519], VA 006A70A4..006A70DF
    dd -1, 50
    db `procedure TopologySetPosSearchRadius(val: Integer)`
    db 0
opaque 0x60c2, 0x2a64df, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[520], VA 006A70E0..006A712F
    dd -1, 70
    db `procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer)`
    db 0
opaque 0x6112, 0x2a652f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[521], VA 006A7130..006A7193
    dd -1, 90
    db ` function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean): Float`
    db 0
opaque 0x6176, 0x2a6593, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[522], VA 006A7194..006A71C5
    dd -1, 40
    db ` function TopologyGetBufferSize: Integer`
    db 0
opaque 0x61a8, 0x2a65c5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[523], VA 006A71C8..006A71FE
    dd -1, 45
    db `procedure TopologySetBufferSize(val: Integer)`
    db 0
opaque 0x61e1, 0x2a65fe, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[524], VA 006A7200..006A7237
    dd -1, 46
    db ` function TopologyGetConnectionRadius: Integer`
    db 0
opaque 0x621a, 0x2a6637, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[525], VA 006A7238..006A7274
    dd -1, 51
    db `procedure TopologySetConnectionRadius(val: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[526], VA 006A7274..006A72B1
    dd -1, 52
    db ` function TopologyGetZoneIndex(x, y: Float): Integer`
    db 0
opaque 0x6294, 0x2a66b1, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[527], VA 006A72B4..006A7301
    dd -1, 68
    db ` function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer`
    db 0
opaque 0x62e4, 0x2a6701, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[528], VA 006A7304..006A7335
    dd -1, 40
    db ` function TopologyGetZonesCount: Integer`
    db 0
opaque 0x6318, 0x2a6735, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[529], VA 006A7338..006A7386
    dd -1, 69
    db `procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float)`
    db 0
opaque 0x6369, 0x2a6786, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[530], VA 006A7388..006A73D8
    dd -1, 71
    db ` function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[531], VA 006A73D8..006A7439
    dd -1, 88
    db `procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Float)`
    db 0
opaque 0x641c, 0x2a6839, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[532], VA 006A743C..006A7480
    dd -1, 59
    db ` function TopologyGetZoneWeightByIndex(ind: Integer): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[533], VA 006A7480..006A74C9
    dd -1, 64
    db `procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float)`
    db 0
opaque 0x64ac, 0x2a68c9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[534], VA 006A74CC..006A7512
    dd -1, 61
    db ` function TopologyGetZoneBufferByIndex(ind: Integer): Pointer`
    db 0
opaque 0x64f5, 0x2a6912, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[535], VA 006A7514..006A7565
    dd -1, 72
    db ` function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer`
    db 0
opaque 0x6548, 0x2a6965, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[536], VA 006A7568..006A75B8
    dd -1, 71
    db ` function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[537], VA 006A75B8..006A760C
    dd -1, 75
    db ` function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[538], VA 006A760C..006A765C
    dd -1, 71
    db ` function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[539], VA 006A765C..006A76AB
    dd -1, 70
    db ` function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer`
    db 0
opaque 0x668e, 0x2a6aab, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[540], VA 006A76AC..006A76F5
    dd -1, 64
    db ` function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean`
    db 0
opaque 0x66d8, 0x2a6af5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[541], VA 006A76F8..006A774B
    dd -1, 74
    db `procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean)`
    db 0
opaque 0x672e, 0x2a6b4b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[542], VA 006A774C..006A77A9
    dd -1, 84
    db `procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)`
    db 0
opaque 0x678c, 0x2a6ba9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[543], VA 006A77AC..006A77F3
    dd -1, 62
    db ` function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean`
    db 0
opaque 0x67d6, 0x2a6bf3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[544], VA 006A77F4..006A7840
    dd -1, 67
    db `procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[545], VA 006A7840..006A7886
    dd -1, 61
    db ` function TopologyGetZoneRegionByIndex(ind: Integer): Integer`
    db 0
opaque 0x6869, 0x2a6c86, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[546], VA 006A7888..006A78D3
    dd -1, 66
    db `procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer)`
    db 0
opaque 0x68b6, 0x2a6cd3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[547], VA 006A78D4..006A7949
    dd -1, 108
    db ` function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX, resY : Float) : Boolean`
    db 0
opaque 0x692c, 0x2a6d49, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[548], VA 006A794C..006A7989
    dd -1, 52
    db ` function TopologyGetDistValue(x, y: Float): Integer`
    db 0
opaque 0x696c, 0x2a6d89, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[549], VA 006A798C..006A79D4
    dd -1, 63
    db ` function TopologyGetZonesPath(stind, endind: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[550], VA 006A79D4..006A7A0B
    dd -1, 46
    db `procedure TopologyGetPathToZone(zone: Integer)`
    db 0
opaque 0x69ee, 0x2a6e0b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[551], VA 006A7A0C..006A7A5A
    dd -1, 69
    db ` function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean`
    db 0
opaque 0x6a3d, 0x2a6e5a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[552], VA 006A7A5C..006A7ABA
    dd -1, 85
    db ` function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer`
    db 0
opaque 0x6a9d, 0x2a6eba, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[553], VA 006A7ABC..006A7B12
    dd -1, 77
    db ` function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer`
    db 0
opaque 0x6af5, 0x2a6f12, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[554], VA 006A7B14..006A7B68
    dd -1, 75
    db `procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[555], VA 006A7B68..006A7BA5
    dd -1, 52
    db `procedure TopologySaveToFile(const filename: String)`
    db 0
opaque 0x6b88, 0x2a6fa5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[556], VA 006A7BA8..006A7BE7
    dd -1, 54
    db `procedure TopologyLoadFromFile(const filename: String)`
    db 0
opaque 0x6bca, 0x2a6fe7, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[557], VA 006A7BE8..006A7C31
    dd -1, 64
    db `procedure WorldAddQuadTree(prior : Integer; testoption : String)`
    db 0
opaque 0x6c14, 0x2a7031, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[558], VA 006A7C34..006A7C72
    dd -1, 53
    db ` function GetCountEditManagerPickedObjects(): Integer`
    db 0
opaque 0x6c55, 0x2a7072, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[559], VA 006A7C74..006A7CC7
    dd -1, 74
    db ` function GetHandleEditManagerPickedObjects(const index: Integer): Integer`
    db 0
opaque 0x6caa, 0x2a70c7, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[560], VA 006A7CC8..006A7D06
    dd -1, 53
    db ` function GetCountGameManagerPickedObjects(): Integer`
    db 0
opaque 0x6ce9, 0x2a7106, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[561], VA 006A7D08..006A7D5B
    dd -1, 74
    db ` function GetHandleGameManagerPickedObjects(const index: Integer): Integer`
    db 0
opaque 0x6d3e, 0x2a715b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[562], VA 006A7D5C..006A7DE1
    dd -1, 124
    db `procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)`
    db 0
opaque 0x6dc4, 0x2a71e1, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[563], VA 006A7DE4..006A7E67
    dd -1, 122
    db `procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)`
    db 0
opaque 0x6e4a, 0x2a7267, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[564], VA 006A7E68..006A7EBC
    dd -1, 75
    db `procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[565], VA 006A7EBC..006A7F03
    dd -1, 62
    db ` function GetGameManagerSelectionRebuildGUICommands(): Boolean`
    db 0
opaque 0x6ee6, 0x2a7303, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[566], VA 006A7F04..006A7F39
    dd -1, 44
    db `procedure DoGameManagerSelectionRebuildGUI()`
    db 0
opaque 0x6f1c, 0x2a7339, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[567], VA 006A7F3C..006A7FA0
    dd -1, 91
    db ` function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[568], VA 006A7FA0..006A8038
    dd -1, 143
    db ` function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Float): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[569], VA 006A8038..006A8067
    dd -1, 38
    db ` function GetPatternPlayerName: String`
    db 0
opaque 0x704a, 0x2a7467, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[570], VA 006A8068..006A809D
    dd -1, 44
    db `procedure SetPatternPlayerName(name: String)`
    db 0
opaque 0x7080, 0x2a749d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[571], VA 006A80A0..006A80C8
    dd -1, 31
    db ` function GetFOWEnable: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[572], VA 006A80C8..006A80F5
    dd -1, 36
    db `procedure SetFOWEnable(val: Boolean)`
    db 0
opaque 0x70d8, 0x2a74f5, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[573], VA 006A80F8..006A8121
    dd -1, 32
    db ` function GetFOWElevation: Float`
    db 0
opaque 0x7104, 0x2a7521, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[574], VA 006A8124..006A8152
    dd -1, 37
    db `procedure SetFOWElevation(val: Float)`
    db 0
opaque 0x7135, 0x2a7552, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[575], VA 006A8154..006A817E
    dd -1, 33
    db ` function GetFOWLerpFactor: Float`
    db 0
opaque 0x7161, 0x2a757e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[576], VA 006A8180..006A81AF
    dd -1, 38
    db `procedure SetFOWLerpFactor(val: Float)`
    db 0
opaque 0x7192, 0x2a75af, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[577], VA 006A81B0..006A81DA
    dd -1, 33
    db ` function GetFOWTextured: Boolean`
    db 0
opaque 0x71bd, 0x2a75da, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[578], VA 006A81DC..006A820B
    dd -1, 38
    db `procedure SetFOWTextured(val: Boolean)`
    db 0
opaque 0x71ee, 0x2a760b, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[579], VA 006A820C..006A823A
    dd -1, 37
    db `procedure AddFOWPlayers(hnd: Integer)`
    db 0
opaque 0x721d, 0x2a763a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[580], VA 006A823C..006A825E
    dd -1, 25
    db `procedure ClearFOWPlayers`
    db 0
opaque 0x7241, 0x2a765e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[581], VA 006A8260..006A828E
    dd -1, 37
    db `procedure AddFOWObjects(hnd: Integer)`
    db 0
opaque 0x7271, 0x2a768e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[582], VA 006A8290..006A82BE
    dd -1, 37
    db `procedure DelFOWObjects(hnd: Integer)`
    db 0
opaque 0x72a1, 0x2a76be, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[583], VA 006A82C0..006A82E2
    dd -1, 25
    db `procedure ClearFOWObjects`
    db 0
opaque 0x72c5, 0x2a76e2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[584], VA 006A82E4..006A830C
    dd -1, 31
    db ` function GetFOWDovFunc: String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[585], VA 006A830C..006A8339
    dd -1, 36
    db `procedure SetFOWDovFunc(val: String)`
    db 0
opaque 0x731c, 0x2a7739, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[586], VA 006A833C..006A8364
    dd -1, 31
    db ` function GetFOWDefDov: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[587], VA 006A8364..006A8391
    dd -1, 36
    db `procedure SetFOWDefDov(val: Integer)`
    db 0
opaque 0x7374, 0x2a7791, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[588], VA 006A8394..006A83C9
    dd -1, 44
    db `procedure GetFOWColor(var r, g, b, a: Float)`
    db 0
opaque 0x73ac, 0x2a77c9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[589], VA 006A83CC..006A83FD
    dd -1, 40
    db `procedure SetFOWColor(r, g, b, a: Float)`
    db 0
opaque 0x73e0, 0x2a77fd, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[590], VA 006A8400..006A8436
    dd -1, 45
    db ` function GetFOWLOSData(x, z: Float): Integer`
    db 0
opaque 0x7419, 0x2a7836, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[591], VA 006A8438..006A8469
    dd -1, 40
    db `procedure SetFOWFillMaxNum(val: Integer)`
    db 0
opaque 0x744c, 0x2a7869, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[592], VA 006A846C..006A8498
    dd -1, 35
    db ` function GetFOWFillMaxNum: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[593], VA 006A8498..006A84C2
    dd -1, 33
    db ` function GetFOWDateTime: Boolean`
    db 0
opaque 0x74a5, 0x2a78c2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[594], VA 006A84C4..006A84F3
    dd -1, 38
    db `procedure SetFOWDateTime(val: Boolean)`
    db 0
opaque 0x74d6, 0x2a78f3, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[595], VA 006A84F4..006A8513
    dd -1, 22
    db `procedure FOWBuildFull`
    db 0
opaque 0x74f6, 0x2a7913, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[596], VA 006A8514..006A858D
    dd -1, 112
    db `procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth: boolean; var aafactor: float)`
    db 0
opaque 0x7570, 0x2a798d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[597], VA 006A8590..006A85F9
    dd -1, 96
    db `procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean; aafactor: float)`
    db 0
opaque 0x75dc, 0x2a79f9, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[598], VA 006A85FC..006A8633
    dd -1, 46
    db ` function GetResourceExtDDSBuffEnable: Boolean`
    db 0
opaque 0x7616, 0x2a7a33, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[599], VA 006A8634..006A8676
    dd -1, 57
    db `procedure SetResourceExtDDSBuffEnable(const val: Boolean)`
    db 0
opaque 0x7659, 0x2a7a76, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[600], VA 006A8678..006A86AF
    dd -1, 46
    db ` function GetResourceExtOSMFileEnable: Boolean`
    db 0
opaque 0x7692, 0x2a7aaf, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[601], VA 006A86B0..006A86F2
    dd -1, 57
    db `procedure SetResourceExtOSMFileEnable(const val: Boolean)`
    db 0
opaque 0x76d5, 0x2a7af2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[602], VA 006A86F4..006A8720
    dd -1, 35
    db ` function GetAppParamExist: Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[603], VA 006A8720..006A8767
    dd -1, 62
    db ` function GetAppParamCom(cmd: String; first: Integer): Integer`
    db 0
opaque 0x774a, 0x2a7b67, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[604], VA 006A8768..006A87B0
    dd -1, 63
    db ` function GetAppParamVal(ind: Integer; offset: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[605], VA 006A87B0..006A87EB
    dd -1, 50
    db ` function GetAppParamDef(cmd, def: String): String`
    db 0
opaque 0x77ce, 0x2a7beb, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[606], VA 006A87EC..006A8820
    dd -1, 43
    db `procedure SetClipCursor(const val: boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[607], VA 006A8820..006A8849
    dd -1, 32
    db ` function GetClipCursor: boolean`
    db 0
opaque 0x782c, 0x2a7c49, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[608], VA 006A884C..006A8879
    dd -1, 36
    db `procedure OpenURL(const url: string)`
    db 0
opaque 0x785c, 0x2a7c79, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[609], VA 006A887C..006A88BE
    dd -1, 57
    db `procedure SetUseProgressPlayersThread(const val: boolean)`
    db 0
opaque 0x78a1, 0x2a7cbe, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[610], VA 006A88C0..006A88F7
    dd -1, 46
    db ` function GetUseProgressPlayersThread: boolean`
    db 0
opaque 0x78da, 0x2a7cf7, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[611], VA 006A88F8..006A893A
    dd -1, 57
    db `procedure SetUseProgressControlThread(const val: boolean)`
    db 0
opaque 0x791d, 0x2a7d3a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[612], VA 006A893C..006A8973
    dd -1, 46
    db ` function GetUseProgressControlThread: boolean`
    db 0
opaque 0x7956, 0x2a7d73, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[613], VA 006A8974..006A89B2
    dd -1, 53
    db `procedure SetUseMultithreadedMode(const val: boolean)`
    db 0
opaque 0x7995, 0x2a7db2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[614], VA 006A89B4..006A89E7
    dd -1, 42
    db ` function GetUseMultithreadedMode: boolean`
    db 0
opaque 0x79ca, 0x2a7de7, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[615], VA 006A89E8..006A8A1E
    dd -1, 45
    db ` function GetPerfTotal(index: integer): Float`
    db 0
opaque 0x7a01, 0x2a7e1e, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[616], VA 006A8A20..006A8A57
    dd -1, 46
    db ` function GetPerfRender(index: integer): Float`
    db 0
opaque 0x7a3a, 0x2a7e57, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[617], VA 006A8A58..006A8A91
    dd -1, 48
    db ` function GetPerfProgress(index: integer): Float`
    db 0
opaque 0x7a74, 0x2a7e91, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[618], VA 006A8A94..006A8ACC
    dd -1, 47
    db ` function GetPerfLanSend(index: integer): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[619], VA 006A8ACC..006A8B04
    dd -1, 47
    db ` function GetPerfLanRecv(index: integer): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[620], VA 006A8B04..006A8B50
    dd -1, 67
    db `procedure ModLibraryGetParser(const parser: integer; full: boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[621], VA 006A8B50..006A8B7F
    dd -1, 38
    db ` function ModLibraryGetIniFile: string`
    db 0
opaque 0x7b62, 0x2a7f7f, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[622], VA 006A8B80..006A8BAF
    dd -1, 38
    db ` function ModLibraryGetRootDir: string`
    db 0
opaque 0x7b92, 0x2a7faf, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[623], VA 006A8BB0..006A8BDF
    dd -1, 38
    db ` function ModLibraryGetDatFile: string`
    db 0
opaque 0x7bc2, 0x2a7fdf, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[624], VA 006A8BE0..006A8C15
    dd -1, 44
    db ` function ModLibraryGetCountOfFiles: integer`
    db 0
opaque 0x7bf8, 0x2a8015, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[625], VA 006A8C18..006A8C5C
    dd -1, 59
    db ` function ModLibraryGetFileExists(const f: string): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[626], VA 006A8C5C..006A8C8A
    dd -1, 37
    db ` function ModLibraryGetCount: integer`
    db 0
opaque 0x7c6d, 0x2a808a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[627], VA 006A8C8C..006A8D3A
    dd -1, 165
    db `procedure ModLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)`
    db 0
opaque 0x7d1d, 0x2a813a, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[628], VA 006A8D3C..006A8D8C
    dd -1, 71
    db ` function ModLibGetFileExist(libind: integer; const f: string): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[629], VA 006A8D8C..006A8DD8
    dd -1, 67
    db `procedure DlcLibraryGetParser(const parser: integer; full: boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[630], VA 006A8DD8..006A8E07
    dd -1, 38
    db ` function DlcLibraryGetIniFile: string`
    db 0
opaque 0x7dea, 0x2a8207, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[631], VA 006A8E08..006A8E37
    dd -1, 38
    db ` function DlcLibraryGetRootDir: string`
    db 0
opaque 0x7e1a, 0x2a8237, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[632], VA 006A8E38..006A8E67
    dd -1, 38
    db ` function DlcLibraryGetDatFile: string`
    db 0
opaque 0x7e4a, 0x2a8267, 0x1
; Script API declaration C3ScriptWorld.RegisterCalendar[633], VA 006A8E68..006A8E9D
    dd -1, 44
    db ` function DlcLibraryGetCountOfFiles: integer`
    db 0
opaque 0x7e80, 0x2a829d, 0x3
; Script API declaration C3ScriptWorld.RegisterCalendar[634], VA 006A8EA0..006A8EE4
    dd -1, 59
    db ` function DlcLibraryGetFileExists(const f: string): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[635], VA 006A8EE4..006A8F12
    dd -1, 37
    db ` function DlcLibraryGetCount: integer`
    db 0
opaque 0x7ef5, 0x2a8312, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[636], VA 006A8F14..006A8FC2
    dd -1, 165
    db `procedure DlcLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)`
    db 0
opaque 0x7fa5, 0x2a83c2, 0x2
; Script API declaration C3ScriptWorld.RegisterCalendar[637], VA 006A8FC4..006A9014
    dd -1, 71
    db ` function DlcLibGetFileExist(libind: integer; const f: string): boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterCalendar[638], VA 006A9014..006A903C
    dd -1, 31
    db `procedure ReloadProjectNeeded()`
    db 0
c3_at 0x801f, 5, call near 0x705944 ; VA=006A903C
c3_at 0x8024, 5, call near 0x705db4 ; VA=006A9041
c3_at 0x8029, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9046
c3_at 0x802b, 2, je short 0x6a905d ; VA=006A9048
c3_at 0x802d, 5, call near 0x705944 ; VA=006A904A
c3_at 0x8032, 5, call near 0x705db4 ; VA=006A904F
c3_at 0x8037, 5, call near 0x872ebc ; VA=006A9054
c3_at 0x803c, 3, movzx eax, ax ; VA=006A9059
c3_at 0x803f, 1, ret ; VA=006A905C
c3_at 0x8040, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A905D
c3_at 0x8042, 1, ret ; VA=006A905F
c3_at 0x8043, 1, push ebp ; VA=006A9060
c3_at 0x8044, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9061
c3_at 0x8046, 5, call near 0x705944 ; VA=006A9063
c3_at 0x804b, 5, call near 0x705db4 ; VA=006A9068
c3_at 0x8050, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A906D
c3_at 0x8052, 2, je short 0x6a9084 ; VA=006A906F
c3_at 0x8054, 5, call near 0x705944 ; VA=006A9071
c3_at 0x8059, 5, call near 0x705db4 ; VA=006A9076
c3_at 0x805e, 4, mov dx, word [byte ebp + 8] ; VA=006A907B
c3_at 0x8062, 5, call near 0x872f04 ; VA=006A907F
c3_at 0x8067, 1, pop ebp ; VA=006A9084
c3_at 0x8068, 3, ret 4 ; VA=006A9085
c3_at 0x806b, 5, call near 0x705944 ; VA=006A9088
c3_at 0x8070, 5, call near 0x705db4 ; VA=006A908D
c3_at 0x8075, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9092
c3_at 0x8077, 2, je short 0x6a90a9 ; VA=006A9094
c3_at 0x8079, 5, call near 0x705944 ; VA=006A9096
c3_at 0x807e, 5, call near 0x705db4 ; VA=006A909B
c3_at 0x8083, 5, call near 0x872ec8 ; VA=006A90A0
c3_at 0x8088, 3, movzx eax, ax ; VA=006A90A5
c3_at 0x808b, 1, ret ; VA=006A90A8
c3_at 0x808c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A90A9
c3_at 0x808e, 1, ret ; VA=006A90AB
c3_at 0x808f, 1, push ebp ; VA=006A90AC
c3_at 0x8090, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A90AD
c3_at 0x8092, 5, call near 0x705944 ; VA=006A90AF
c3_at 0x8097, 5, call near 0x705db4 ; VA=006A90B4
c3_at 0x809c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A90B9
c3_at 0x809e, 2, je short 0x6a90d0 ; VA=006A90BB
c3_at 0x80a0, 5, call near 0x705944 ; VA=006A90BD
c3_at 0x80a5, 5, call near 0x705db4 ; VA=006A90C2
c3_at 0x80aa, 4, mov dx, word [byte ebp + 8] ; VA=006A90C7
c3_at 0x80ae, 5, call near 0x872f98 ; VA=006A90CB
c3_at 0x80b3, 1, pop ebp ; VA=006A90D0
c3_at 0x80b4, 3, ret 4 ; VA=006A90D1
c3_at 0x80b7, 5, call near 0x705944 ; VA=006A90D4
c3_at 0x80bc, 5, call near 0x705db4 ; VA=006A90D9
c3_at 0x80c1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A90DE
c3_at 0x80c3, 2, je short 0x6a90f5 ; VA=006A90E0
c3_at 0x80c5, 5, call near 0x705944 ; VA=006A90E2
c3_at 0x80ca, 5, call near 0x705db4 ; VA=006A90E7
c3_at 0x80cf, 5, call near 0x872ed4 ; VA=006A90EC
c3_at 0x80d4, 3, movzx eax, ax ; VA=006A90F1
c3_at 0x80d7, 1, ret ; VA=006A90F4
c3_at 0x80d8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A90F5
c3_at 0x80da, 1, ret ; VA=006A90F7
c3_at 0x80db, 1, push ebp ; VA=006A90F8
c3_at 0x80dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A90F9
c3_at 0x80de, 5, call near 0x705944 ; VA=006A90FB
c3_at 0x80e3, 5, call near 0x705db4 ; VA=006A9100
c3_at 0x80e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9105
c3_at 0x80ea, 2, je short 0x6a911c ; VA=006A9107
c3_at 0x80ec, 5, call near 0x705944 ; VA=006A9109
c3_at 0x80f1, 5, call near 0x705db4 ; VA=006A910E
c3_at 0x80f6, 4, mov dx, word [byte ebp + 8] ; VA=006A9113
c3_at 0x80fa, 5, call near 0x87302c ; VA=006A9117
c3_at 0x80ff, 1, pop ebp ; VA=006A911C
c3_at 0x8100, 3, ret 4 ; VA=006A911D
c3_at 0x8103, 5, call near 0x705944 ; VA=006A9120
c3_at 0x8108, 5, call near 0x705db4 ; VA=006A9125
c3_at 0x810d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A912A
c3_at 0x810f, 2, je short 0x6a9141 ; VA=006A912C
c3_at 0x8111, 5, call near 0x705944 ; VA=006A912E
c3_at 0x8116, 5, call near 0x705db4 ; VA=006A9133
c3_at 0x811b, 5, call near 0x872ee0 ; VA=006A9138
c3_at 0x8120, 3, movzx eax, ax ; VA=006A913D
c3_at 0x8123, 1, ret ; VA=006A9140
c3_at 0x8124, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9141
c3_at 0x8126, 1, ret ; VA=006A9143
c3_at 0x8127, 1, push ebp ; VA=006A9144
c3_at 0x8128, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9145
c3_at 0x812a, 5, call near 0x705944 ; VA=006A9147
c3_at 0x812f, 5, call near 0x705db4 ; VA=006A914C
c3_at 0x8134, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9151
c3_at 0x8136, 2, je short 0x6a9168 ; VA=006A9153
c3_at 0x8138, 5, call near 0x705944 ; VA=006A9155
c3_at 0x813d, 5, call near 0x705db4 ; VA=006A915A
c3_at 0x8142, 4, mov dx, word [byte ebp + 8] ; VA=006A915F
c3_at 0x8146, 5, call near 0x8730c0 ; VA=006A9163
c3_at 0x814b, 1, pop ebp ; VA=006A9168
c3_at 0x814c, 3, ret 4 ; VA=006A9169
c3_at 0x814f, 5, call near 0x705944 ; VA=006A916C
c3_at 0x8154, 5, call near 0x705db4 ; VA=006A9171
c3_at 0x8159, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9176
c3_at 0x815b, 2, je short 0x6a918d ; VA=006A9178
c3_at 0x815d, 5, call near 0x705944 ; VA=006A917A
c3_at 0x8162, 5, call near 0x705db4 ; VA=006A917F
c3_at 0x8167, 5, call near 0x872eec ; VA=006A9184
c3_at 0x816c, 3, movzx eax, ax ; VA=006A9189
c3_at 0x816f, 1, ret ; VA=006A918C
c3_at 0x8170, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A918D
c3_at 0x8172, 1, ret ; VA=006A918F
c3_at 0x8173, 1, push ebp ; VA=006A9190
c3_at 0x8174, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9191
c3_at 0x8176, 5, call near 0x705944 ; VA=006A9193
c3_at 0x817b, 5, call near 0x705db4 ; VA=006A9198
c3_at 0x8180, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A919D
c3_at 0x8182, 2, je short 0x6a91b4 ; VA=006A919F
c3_at 0x8184, 5, call near 0x705944 ; VA=006A91A1
c3_at 0x8189, 5, call near 0x705db4 ; VA=006A91A6
c3_at 0x818e, 4, mov dx, word [byte ebp + 8] ; VA=006A91AB
c3_at 0x8192, 5, call near 0x873150 ; VA=006A91AF
c3_at 0x8197, 1, pop ebp ; VA=006A91B4
c3_at 0x8198, 3, ret 4 ; VA=006A91B5
c3_at 0x819b, 5, call near 0x705944 ; VA=006A91B8
c3_at 0x81a0, 5, call near 0x705db4 ; VA=006A91BD
c3_at 0x81a5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A91C2
c3_at 0x81a7, 2, je short 0x6a91d9 ; VA=006A91C4
c3_at 0x81a9, 5, call near 0x705944 ; VA=006A91C6
c3_at 0x81ae, 5, call near 0x705db4 ; VA=006A91CB
c3_at 0x81b3, 5, call near 0x872ef8 ; VA=006A91D0
c3_at 0x81b8, 3, movzx eax, ax ; VA=006A91D5
c3_at 0x81bb, 1, ret ; VA=006A91D8
c3_at 0x81bc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A91D9
c3_at 0x81be, 1, ret ; VA=006A91DB
c3_at 0x81bf, 1, push ebp ; VA=006A91DC
c3_at 0x81c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A91DD
c3_at 0x81c2, 5, call near 0x705944 ; VA=006A91DF
c3_at 0x81c7, 5, call near 0x705db4 ; VA=006A91E4
c3_at 0x81cc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A91E9
c3_at 0x81ce, 2, je short 0x6a9200 ; VA=006A91EB
c3_at 0x81d0, 5, call near 0x705944 ; VA=006A91ED
c3_at 0x81d5, 5, call near 0x705db4 ; VA=006A91F2
c3_at 0x81da, 4, mov dx, word [byte ebp + 8] ; VA=006A91F7
c3_at 0x81de, 5, call near 0x8731e0 ; VA=006A91FB
c3_at 0x81e3, 1, pop ebp ; VA=006A9200
c3_at 0x81e4, 3, ret 4 ; VA=006A9201
c3_at 0x81e7, 5, call near 0x705944 ; VA=006A9204
c3_at 0x81ec, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006A9209
c3_at 0x81f0, 2, je short 0x6a9225 ; VA=006A920D
c3_at 0x81f2, 5, call near 0x705944 ; VA=006A920F
c3_at 0x81f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006A9214
c3_at 0x81fa, 3, mov eax, dword [byte eax + 0x64] ; VA=006A9217
c3_at 0x81fd, 6, mov eax, dword [dword eax + 0x164] ; VA=006A921A
c3_at 0x8203, 2, mov edx, dword [eax] ; VA=006A9220
c3_at 0x8205, 3, call dword [byte edx + 0xc] ; VA=006A9222
c3_at 0x8208, 1, ret ; VA=006A9225
opaque 0x8209, 0x2a8626, 0x2
c3_at 0x820b, 5, call near 0x705944 ; VA=006A9228
c3_at 0x8210, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006A922D
c3_at 0x8214, 2, je short 0x6a9242 ; VA=006A9231
c3_at 0x8216, 5, call near 0x705944 ; VA=006A9233
c3_at 0x821b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006A9238
c3_at 0x821e, 3, mov eax, dword [byte eax + 0x5c] ; VA=006A923B
c3_at 0x8221, 3, mov eax, dword [byte eax + 8] ; VA=006A923E
c3_at 0x8224, 1, ret ; VA=006A9241
c3_at 0x8225, 5, mov eax, strict dword 1 ; VA=006A9242
c3_at 0x822a, 1, ret ; VA=006A9247
c3_at 0x822b, 5, call near 0x705944 ; VA=006A9248
c3_at 0x8230, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006A924D
c3_at 0x8234, 2, je short 0x6a9262 ; VA=006A9251
c3_at 0x8236, 5, call near 0x705944 ; VA=006A9253
c3_at 0x823b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006A9258
c3_at 0x823e, 3, mov eax, dword [byte eax + 0x5c] ; VA=006A925B
c3_at 0x8241, 3, mov eax, dword [byte eax + 0xc] ; VA=006A925E
c3_at 0x8244, 1, ret ; VA=006A9261
c3_at 0x8245, 5, mov eax, strict dword 1 ; VA=006A9262
c3_at 0x824a, 1, ret ; VA=006A9267
c3_at 0x824b, 5, call near 0x705944 ; VA=006A9268
c3_at 0x8250, 5, call near 0x705de0 ; VA=006A926D
c3_at 0x8255, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9272
c3_at 0x8257, 2, je short 0x6a9284 ; VA=006A9274
c3_at 0x8259, 5, call near 0x705944 ; VA=006A9276
c3_at 0x825e, 5, call near 0x705de0 ; VA=006A927B
c3_at 0x8263, 3, mov al, byte [byte eax + 0x30] ; VA=006A9280
c3_at 0x8266, 1, ret ; VA=006A9283
c3_at 0x8267, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9284
c3_at 0x8269, 1, ret ; VA=006A9286
opaque 0x826a, 0x2a8687, 0x1
c3_at 0x826b, 1, push ebp ; VA=006A9288
c3_at 0x826c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9289
c3_at 0x826e, 5, call near 0x705944 ; VA=006A928B
c3_at 0x8273, 5, call near 0x705de0 ; VA=006A9290
c3_at 0x8278, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9295
c3_at 0x827a, 2, je short 0x6a92a9 ; VA=006A9297
c3_at 0x827c, 5, call near 0x705944 ; VA=006A9299
c3_at 0x8281, 5, call near 0x705de0 ; VA=006A929E
c3_at 0x8286, 3, mov dl, byte [byte ebp + 8] ; VA=006A92A3
c3_at 0x8289, 3, mov byte [byte eax + 0x30], dl ; VA=006A92A6
c3_at 0x828c, 1, pop ebp ; VA=006A92A9
c3_at 0x828d, 3, ret 4 ; VA=006A92AA
opaque 0x8290, 0x2a86ad, 0x3
c3_at 0x8293, 1, push ebp ; VA=006A92B0
c3_at 0x8294, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A92B1
c3_at 0x8296, 1, push ebx ; VA=006A92B3
c3_at 0x8297, 3, mov ebx, dword [byte ebp + 8] ; VA=006A92B4
c3_at 0x829a, 5, call near 0x705944 ; VA=006A92B7
c3_at 0x829f, 5, call near 0x705de0 ; VA=006A92BC
c3_at 0x82a4, 4, cmp dword [byte eax + 0x44], strict byte 0 ; VA=006A92C1
c3_at 0x82a8, 2, je short 0x6a92e0 ; VA=006A92C5
c3_at 0x82aa, 5, call near 0x705944 ; VA=006A92C7
c3_at 0x82af, 5, call near 0x705de0 ; VA=006A92CC
c3_at 0x82b4, 3, mov eax, dword [byte eax + 0x44] ; VA=006A92D1
c3_at 0x82b7, 3, mov edx, dword [byte eax + 0xc] ; VA=006A92D4
c3_at 0x82ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A92D7
c3_at 0x82bc, 5, call near 0x405454 ; VA=006A92D9
c3_at 0x82c1, 2, jmp short 0x6a92e7 ; VA=006A92DE
c3_at 0x82c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A92E0
c3_at 0x82c5, 5, call near 0x405400 ; VA=006A92E2
c3_at 0x82ca, 1, pop ebx ; VA=006A92E7
c3_at 0x82cb, 1, pop ebp ; VA=006A92E8
c3_at 0x82cc, 3, ret 4 ; VA=006A92E9
c3_at 0x82cf, 5, call near 0x705944 ; VA=006A92EC
c3_at 0x82d4, 5, call near 0x705de0 ; VA=006A92F1
c3_at 0x82d9, 4, cmp dword [byte eax + 0x44], strict byte 0 ; VA=006A92F6
c3_at 0x82dd, 2, je short 0x6a930a ; VA=006A92FA
c3_at 0x82df, 5, call near 0x705944 ; VA=006A92FC
c3_at 0x82e4, 5, call near 0x705de0 ; VA=006A9301
c3_at 0x82e9, 3, mov al, byte [byte eax + 0x48] ; VA=006A9306
c3_at 0x82ec, 1, ret ; VA=006A9309
c3_at 0x82ed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A930A
c3_at 0x82ef, 1, ret ; VA=006A930C
opaque 0x82f0, 0x2a870d, 0x3
    dd 0x6a9310+4 ; tkDynArray..2@006a9310.self
    db 17 ; tkDynArray..2@006a9310.kind
    db 2, ".2" ; tkDynArray..2@006a9310.name
    dd 1 ; tkDynArray..2@006a9310.element_size
    dd 0 ; tkDynArray..2@006a9310.element_type
    dd 17 ; tkDynArray..2@006a9310.variant_type
    dd 0x40109c ; tkDynArray..2@006a9310.element_type2
    db 15, "XDScriptProject" ; tkDynArray..2@006a9310.unit
    dd 0x6a9338+4 ; tkDynArray..3@006a9338.self
    db 17 ; tkDynArray..3@006a9338.kind
    db 2, ".3" ; tkDynArray..3@006a9338.name
    dd 4 ; tkDynArray..3@006a9338.element_size
    dd 0x6a9310 ; tkDynArray..3@006a9338.element_type
    dd 17 ; tkDynArray..3@006a9338.variant_type
    dd 0x40109c ; tkDynArray..3@006a9338.element_type2
    db 15, "XDScriptProject" ; tkDynArray..3@006a9338.unit
c3_at 0x8343, 1, push ebp ; VA=006A9360
c3_at 0x8344, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9361
c3_at 0x8346, 3, add esp, strict byte -0x18 ; VA=006A9363
c3_at 0x8349, 1, push ebx ; VA=006A9366
c3_at 0x834a, 1, push esi ; VA=006A9367
c3_at 0x834b, 1, push edi ; VA=006A9368
c3_at 0x834c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006A9369
c3_at 0x834e, 3, lea edi, [byte ebp - 0xc] ; VA=006A936B
c3_at 0x8351, 1, db 0xa5 ; VA=006A936E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8352, 1, db 0xa5 ; VA=006A936F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8353, 1, db 0xa5 ; VA=006A9370 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8354, 5, call near 0x705944 ; VA=006A9371
c3_at 0x8359, 5, call near 0x705de0 ; VA=006A9376
c3_at 0x835e, 3, mov eax, dword [byte eax + 0x34] ; VA=006A937B
c3_at 0x8361, 5, call near 0x425ddc ; VA=006A937E
c3_at 0x8366, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006A9383
c3_at 0x8368, 1, dec esi ; VA=006A9385
c3_at 0x8369, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006A9386
c3_at 0x836b, 6, jl near 0x6a945d ; VA=006A9388
c3_at 0x8371, 1, inc esi ; VA=006A938E
c3_at 0x8372, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=006A938F
c3_at 0x8374, 5, call near 0x705944 ; VA=006A9391
c3_at 0x8379, 5, call near 0x705de0 ; VA=006A9396
c3_at 0x837e, 3, mov eax, dword [byte eax + 0x34] ; VA=006A939B
c3_at 0x8381, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006A939E
c3_at 0x8383, 5, call near 0x768d30 ; VA=006A93A0
c3_at 0x8388, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A93A5
c3_at 0x838a, 3, mov eax, dword [byte ebp + 8] ; VA=006A93A7
c3_at 0x838d, 3, mov edx, dword [byte eax + 8] ; VA=006A93AA
c3_at 0x8390, 3, mov eax, dword [byte ebx + 0x60] ; VA=006A93AD
c3_at 0x8393, 5, call near 0x40be30 ; VA=006A93B0
c3_at 0x8398, 2, c3rr 0x84, al, al ; test al, al ; VA=006A93B5
c3_at 0x839a, 6, je near 0x6a9455 ; VA=006A93B7
c3_at 0x83a0, 3, push dword [byte ebx + 0x14] ; VA=006A93BD
c3_at 0x83a3, 2, push strict byte 0 ; VA=006A93C0
c3_at 0x83a5, 3, push dword [byte ebx + 0x18] ; VA=006A93C2
c3_at 0x83a8, 3, lea eax, [byte ebp - 0x18] ; VA=006A93C5
c3_at 0x83ab, 5, call near 0x4a2144 ; VA=006A93C8
c3_at 0x83b0, 3, lea edx, [byte ebp - 0x18] ; VA=006A93CD
c3_at 0x83b3, 3, lea eax, [byte ebp - 0xc] ; VA=006A93D0
c3_at 0x83b6, 5, call near 0x5103e0 ; VA=006A93D3
c3_at 0x83bb, 6, fcomp dword [dword 0x6a9468] ; VA=006A93D8
c3_at 0x83c1, 2, fnstsw ax ; VA=006A93DE
c3_at 0x83c3, 1, sahf ; VA=006A93E0
c3_at 0x83c4, 2, jb short 0x6a945f ; VA=006A93E1
c3_at 0x83c6, 3, push dword [byte ebx + 0x14] ; VA=006A93E3
c3_at 0x83c9, 2, push strict byte 0 ; VA=006A93E6
c3_at 0x83cb, 3, push dword [byte ebx + 0x20] ; VA=006A93E8
c3_at 0x83ce, 3, lea eax, [byte ebp - 0x18] ; VA=006A93EB
c3_at 0x83d1, 5, call near 0x4a2144 ; VA=006A93EE
c3_at 0x83d6, 3, lea edx, [byte ebp - 0x18] ; VA=006A93F3
c3_at 0x83d9, 3, lea eax, [byte ebp - 0xc] ; VA=006A93F6
c3_at 0x83dc, 5, call near 0x5103e0 ; VA=006A93F9
c3_at 0x83e1, 6, fcomp dword [dword 0x6a9468] ; VA=006A93FE
c3_at 0x83e7, 2, fnstsw ax ; VA=006A9404
c3_at 0x83e9, 1, sahf ; VA=006A9406
c3_at 0x83ea, 2, jb short 0x6a945f ; VA=006A9407
c3_at 0x83ec, 3, push dword [byte ebx + 0x1c] ; VA=006A9409
c3_at 0x83ef, 2, push strict byte 0 ; VA=006A940C
c3_at 0x83f1, 3, push dword [byte ebx + 0x18] ; VA=006A940E
c3_at 0x83f4, 3, lea eax, [byte ebp - 0x18] ; VA=006A9411
c3_at 0x83f7, 5, call near 0x4a2144 ; VA=006A9414
c3_at 0x83fc, 3, lea edx, [byte ebp - 0x18] ; VA=006A9419
c3_at 0x83ff, 3, lea eax, [byte ebp - 0xc] ; VA=006A941C
c3_at 0x8402, 5, call near 0x5103e0 ; VA=006A941F
c3_at 0x8407, 6, fcomp dword [dword 0x6a9468] ; VA=006A9424
c3_at 0x840d, 2, fnstsw ax ; VA=006A942A
c3_at 0x840f, 1, sahf ; VA=006A942C
c3_at 0x8410, 2, jb short 0x6a945f ; VA=006A942D
c3_at 0x8412, 3, push dword [byte ebx + 0x1c] ; VA=006A942F
c3_at 0x8415, 2, push strict byte 0 ; VA=006A9432
c3_at 0x8417, 3, push dword [byte ebx + 0x20] ; VA=006A9434
c3_at 0x841a, 3, lea eax, [byte ebp - 0x18] ; VA=006A9437
c3_at 0x841d, 5, call near 0x4a2144 ; VA=006A943A
c3_at 0x8422, 3, lea edx, [byte ebp - 0x18] ; VA=006A943F
c3_at 0x8425, 3, lea eax, [byte ebp - 0xc] ; VA=006A9442
c3_at 0x8428, 5, call near 0x5103e0 ; VA=006A9445
c3_at 0x842d, 6, fcomp dword [dword 0x6a9468] ; VA=006A944A
c3_at 0x8433, 2, fnstsw ax ; VA=006A9450
c3_at 0x8435, 1, sahf ; VA=006A9452
c3_at 0x8436, 2, jb short 0x6a945f ; VA=006A9453
c3_at 0x8438, 1, inc edi ; VA=006A9455
c3_at 0x8439, 1, dec esi ; VA=006A9456
c3_at 0x843a, 6, jne near 0x6a9391 ; VA=006A9457
c3_at 0x8440, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A945D
c3_at 0x8442, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A945F
c3_at 0x8444, 1, pop edi ; VA=006A9461
c3_at 0x8445, 1, pop esi ; VA=006A9462
c3_at 0x8446, 1, pop ebx ; VA=006A9463
c3_at 0x8447, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006A9464
c3_at 0x8449, 1, pop ebp ; VA=006A9466
c3_at 0x844a, 1, ret ; VA=006A9467
opaque 0x844b, 0x2a8868, 0x4
c3_at 0x844f, 1, push ebp ; VA=006A946C
c3_at 0x8450, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A946D
c3_at 0x8452, 1, push ebx ; VA=006A946F
c3_at 0x8453, 1, push esi ; VA=006A9470
c3_at 0x8454, 1, push edi ; VA=006A9471
c3_at 0x8455, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006A9472
c3_at 0x8457, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9474
c3_at 0x8459, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006A9476
c3_at 0x845b, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A9478
c3_at 0x845d, 2, c3rr 0x8b, edi, esi ; mov edi, esi ; VA=006A947A
c3_at 0x845f, 2, c3rr 0x03, edi, edi ; add edi, edi ; VA=006A947C
c3_at 0x8461, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006A947E
c3_at 0x8463, 3, mov eax, dword [byte ebp + 8] ; VA=006A9480
c3_at 0x8466, 3, mov eax, dword [byte eax - 4] ; VA=006A9483
c3_at 0x8469, 5, call near 0x84a958 ; VA=006A9486
c3_at 0x846e, 2, c3rr 0x84, al, al ; test al, al ; VA=006A948B
c3_at 0x8470, 2, je short 0x6a94d4 ; VA=006A948D
c3_at 0x8472, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006A948F
c3_at 0x8474, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A9491
c3_at 0x8476, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006A9493
c3_at 0x8478, 1, inc edx ; VA=006A9495
c3_at 0x8479, 3, mov eax, dword [byte ebp + 8] ; VA=006A9496
c3_at 0x847c, 3, mov eax, dword [byte eax - 4] ; VA=006A9499
c3_at 0x847f, 5, call near 0x84a958 ; VA=006A949C
c3_at 0x8484, 2, c3rr 0x84, al, al ; test al, al ; VA=006A94A1
c3_at 0x8486, 2, je short 0x6a94d4 ; VA=006A94A3
c3_at 0x8488, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006A94A5
c3_at 0x848a, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A94A7
c3_at 0x848c, 1, inc ecx ; VA=006A94A9
c3_at 0x848d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A94AA
c3_at 0x848f, 2, c3rr 0x03, edx, edx ; add edx, edx ; VA=006A94AC
c3_at 0x8491, 3, mov eax, dword [byte ebp + 8] ; VA=006A94AE
c3_at 0x8494, 3, mov eax, dword [byte eax - 4] ; VA=006A94B1
c3_at 0x8497, 5, call near 0x84a958 ; VA=006A94B4
c3_at 0x849c, 2, c3rr 0x84, al, al ; test al, al ; VA=006A94B9
c3_at 0x849e, 2, je short 0x6a94d4 ; VA=006A94BB
c3_at 0x84a0, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006A94BD
c3_at 0x84a2, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A94BF
c3_at 0x84a4, 1, inc ecx ; VA=006A94C1
c3_at 0x84a5, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006A94C2
c3_at 0x84a7, 1, inc edx ; VA=006A94C4
c3_at 0x84a8, 3, mov eax, dword [byte ebp + 8] ; VA=006A94C5
c3_at 0x84ab, 3, mov eax, dword [byte eax - 4] ; VA=006A94C8
c3_at 0x84ae, 5, call near 0x84a958 ; VA=006A94CB
c3_at 0x84b3, 2, c3rr 0x84, al, al ; test al, al ; VA=006A94D0
c3_at 0x84b5, 2, jne short 0x6a94d8 ; VA=006A94D2
c3_at 0x84b7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A94D4
c3_at 0x84b9, 2, jmp short 0x6a94da ; VA=006A94D6
c3_at 0x84bb, 2, mov al, strict byte 1 ; VA=006A94D8
c3_at 0x84bd, 1, pop edi ; VA=006A94DA
c3_at 0x84be, 1, pop esi ; VA=006A94DB
c3_at 0x84bf, 1, pop ebx ; VA=006A94DC
c3_at 0x84c0, 1, pop ebp ; VA=006A94DD
c3_at 0x84c1, 1, ret ; VA=006A94DE
opaque 0x84c2, 0x2a88df, 0x1
c3_at 0x84c3, 1, push ebp ; VA=006A94E0
c3_at 0x84c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A94E1
c3_at 0x84c6, 1, push ebx ; VA=006A94E3
c3_at 0x84c7, 1, push esi ; VA=006A94E4
c3_at 0x84c8, 3, mov eax, dword [byte ebp + 8] ; VA=006A94E5
c3_at 0x84cb, 3, mov ebx, dword [byte eax - 8] ; VA=006A94E8
c3_at 0x84ce, 1, dec ebx ; VA=006A94EB
c3_at 0x84cf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006A94EC
c3_at 0x84d1, 2, jl short 0x6a9516 ; VA=006A94EE
c3_at 0x84d3, 1, inc ebx ; VA=006A94F0
c3_at 0x84d4, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006A94F1
c3_at 0x84d6, 3, mov eax, dword [byte ebp + 8] ; VA=006A94F3
c3_at 0x84d9, 3, mov eax, dword [byte eax - 0xc] ; VA=006A94F6
c3_at 0x84dc, 1, dec eax ; VA=006A94F9
c3_at 0x84dd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A94FA
c3_at 0x84df, 2, jl short 0x6a9512 ; VA=006A94FC
c3_at 0x84e1, 1, inc eax ; VA=006A94FE
c3_at 0x84e2, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A94FF
c3_at 0x84e4, 3, mov esi, dword [byte ebp + 8] ; VA=006A9501
c3_at 0x84e7, 3, mov esi, dword [byte esi - 0x10] ; VA=006A9504
c3_at 0x84ea, 3, mov esi, dword [esi + ecx*4] ; VA=006A9507
c3_at 0x84ed, 4, mov byte [esi + edx], strict byte 0 ; VA=006A950A
c3_at 0x84f1, 1, inc edx ; VA=006A950E
c3_at 0x84f2, 1, dec eax ; VA=006A950F
c3_at 0x84f3, 2, jne short 0x6a9501 ; VA=006A9510
c3_at 0x84f5, 1, inc ecx ; VA=006A9512
c3_at 0x84f6, 1, dec ebx ; VA=006A9513
c3_at 0x84f7, 2, jne short 0x6a94f3 ; VA=006A9514
c3_at 0x84f9, 1, pop esi ; VA=006A9516
c3_at 0x84fa, 1, pop ebx ; VA=006A9517
c3_at 0x84fb, 1, pop ebp ; VA=006A9518
c3_at 0x84fc, 1, ret ; VA=006A9519
opaque 0x84fd, 0x2a891a, 0x2
c3_at 0x84ff, 1, push ebp ; VA=006A951C
c3_at 0x8500, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A951D
c3_at 0x8502, 3, add esp, strict byte -0xc ; VA=006A951F
c3_at 0x8505, 1, push ebx ; VA=006A9522
c3_at 0x8506, 1, push esi ; VA=006A9523
c3_at 0x8507, 1, push edi ; VA=006A9524
c3_at 0x8508, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=006A9525
c3_at 0x850a, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006A9527
c3_at 0x850c, 3, mov dword [byte ebp - 4], eax ; VA=006A9529
c3_at 0x850f, 3, mov eax, dword [byte ebp + 8] ; VA=006A952C
c3_at 0x8512, 3, mov eax, dword [byte eax - 0x10] ; VA=006A952F
c3_at 0x8515, 3, mov edx, dword [byte ebp - 4] ; VA=006A9532
c3_at 0x8518, 3, mov eax, dword [eax + edx*4] ; VA=006A9535
c3_at 0x851b, 3, mov byte [eax + esi], bl ; VA=006A9538
c3_at 0x851e, 3, mov edi, dword [byte ebp - 4] ; VA=006A953B
c3_at 0x8521, 1, dec edi ; VA=006A953E
c3_at 0x8522, 2, jmp short 0x6a954e ; VA=006A953F
c3_at 0x8524, 3, mov eax, dword [byte ebp + 8] ; VA=006A9541
c3_at 0x8527, 3, mov eax, dword [byte eax - 0x10] ; VA=006A9544
c3_at 0x852a, 3, mov eax, dword [eax + edi*4] ; VA=006A9547
c3_at 0x852d, 3, mov byte [eax + esi], bl ; VA=006A954A
c3_at 0x8530, 1, dec edi ; VA=006A954D
c3_at 0x8531, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006A954E
c3_at 0x8533, 2, jl short 0x6a9573 ; VA=006A9550
c3_at 0x8535, 3, mov eax, dword [byte ebp + 8] ; VA=006A9552
c3_at 0x8538, 3, mov eax, dword [byte eax - 0x10] ; VA=006A9555
c3_at 0x853b, 3, mov eax, dword [eax + edi*4] ; VA=006A9558
c3_at 0x853e, 4, cmp byte [eax + esi], strict byte 0 ; VA=006A955B
c3_at 0x8542, 2, jne short 0x6a9573 ; VA=006A955F
c3_at 0x8544, 3, mov eax, dword [byte ebp + 8] ; VA=006A9561
c3_at 0x8547, 1, push eax ; VA=006A9564
c3_at 0x8548, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A9565
c3_at 0x854a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006A9567
c3_at 0x854c, 5, call near 0x6a946c ; VA=006A9569
c3_at 0x8551, 1, pop ecx ; VA=006A956E
c3_at 0x8552, 2, c3rr 0x84, al, al ; test al, al ; VA=006A956F
c3_at 0x8554, 2, jne short 0x6a9541 ; VA=006A9571
c3_at 0x8556, 1, inc edi ; VA=006A9573
c3_at 0x8557, 3, mov dword [byte ebp - 8], edi ; VA=006A9574
c3_at 0x855a, 3, mov edi, dword [byte ebp - 4] ; VA=006A9577
c3_at 0x855d, 1, inc edi ; VA=006A957A
c3_at 0x855e, 2, jmp short 0x6a958a ; VA=006A957B
c3_at 0x8560, 3, mov eax, dword [byte ebp + 8] ; VA=006A957D
c3_at 0x8563, 3, mov eax, dword [byte eax - 0x10] ; VA=006A9580
c3_at 0x8566, 3, mov eax, dword [eax + edi*4] ; VA=006A9583
c3_at 0x8569, 3, mov byte [eax + esi], bl ; VA=006A9586
c3_at 0x856c, 1, inc edi ; VA=006A9589
c3_at 0x856d, 3, mov eax, dword [byte ebp + 8] ; VA=006A958A
c3_at 0x8570, 3, cmp edi, dword [byte eax - 8] ; VA=006A958D
c3_at 0x8573, 2, jge short 0x6a95b3 ; VA=006A9590
c3_at 0x8575, 3, mov eax, dword [byte ebp + 8] ; VA=006A9592
c3_at 0x8578, 3, mov eax, dword [byte eax - 0x10] ; VA=006A9595
c3_at 0x857b, 3, mov eax, dword [eax + edi*4] ; VA=006A9598
c3_at 0x857e, 4, cmp byte [eax + esi], strict byte 0 ; VA=006A959B
c3_at 0x8582, 2, jne short 0x6a95b3 ; VA=006A959F
c3_at 0x8584, 3, mov eax, dword [byte ebp + 8] ; VA=006A95A1
c3_at 0x8587, 1, push eax ; VA=006A95A4
c3_at 0x8588, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A95A5
c3_at 0x858a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006A95A7
c3_at 0x858c, 5, call near 0x6a946c ; VA=006A95A9
c3_at 0x8591, 1, pop ecx ; VA=006A95AE
c3_at 0x8592, 2, c3rr 0x84, al, al ; test al, al ; VA=006A95AF
c3_at 0x8594, 2, jne short 0x6a957d ; VA=006A95B1
c3_at 0x8596, 1, dec edi ; VA=006A95B3
c3_at 0x8597, 3, mov dword [byte ebp - 0xc], edi ; VA=006A95B4
c3_at 0x859a, 3, mov edi, dword [byte ebp - 8] ; VA=006A95B7
c3_at 0x859d, 3, cmp edi, dword [byte ebp - 0xc] ; VA=006A95BA
c3_at 0x85a0, 2, jg short 0x6a963c ; VA=006A95BD
c3_at 0x85a2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006A95BF
c3_at 0x85a4, 2, jle short 0x6a95f7 ; VA=006A95C1
c3_at 0x85a6, 3, mov eax, dword [byte ebp + 8] ; VA=006A95C3
c3_at 0x85a9, 3, mov eax, dword [byte eax - 0x10] ; VA=006A95C6
c3_at 0x85ac, 3, mov eax, dword [eax + edi*4] ; VA=006A95C9
c3_at 0x85af, 5, cmp byte [byte eax + esi - 1], strict byte 0 ; VA=006A95CC
c3_at 0x85b4, 2, jne short 0x6a95f7 ; VA=006A95D1
c3_at 0x85b6, 3, mov eax, dword [byte ebp + 8] ; VA=006A95D3
c3_at 0x85b9, 1, push eax ; VA=006A95D6
c3_at 0x85ba, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A95D7
c3_at 0x85bc, 1, dec edx ; VA=006A95D9
c3_at 0x85bd, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006A95DA
c3_at 0x85bf, 5, call near 0x6a946c ; VA=006A95DC
c3_at 0x85c4, 1, pop ecx ; VA=006A95E1
c3_at 0x85c5, 2, c3rr 0x84, al, al ; test al, al ; VA=006A95E2
c3_at 0x85c7, 2, je short 0x6a95f7 ; VA=006A95E4
c3_at 0x85c9, 3, mov eax, dword [byte ebp + 8] ; VA=006A95E6
c3_at 0x85cc, 1, push eax ; VA=006A95E9
c3_at 0x85cd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A95EA
c3_at 0x85cf, 1, dec edx ; VA=006A95EC
c3_at 0x85d0, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006A95ED
c3_at 0x85d2, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006A95EF
c3_at 0x85d4, 5, call near 0x6a951c ; VA=006A95F1
c3_at 0x85d9, 1, pop ecx ; VA=006A95F6
c3_at 0x85da, 3, mov eax, dword [byte ebp + 8] ; VA=006A95F7
c3_at 0x85dd, 3, mov eax, dword [byte eax - 0xc] ; VA=006A95FA
c3_at 0x85e0, 1, dec eax ; VA=006A95FD
c3_at 0x85e1, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006A95FE
c3_at 0x85e3, 2, jge short 0x6a9636 ; VA=006A9600
c3_at 0x85e5, 3, mov eax, dword [byte ebp + 8] ; VA=006A9602
c3_at 0x85e8, 3, mov eax, dword [byte eax - 0x10] ; VA=006A9605
c3_at 0x85eb, 3, mov eax, dword [eax + edi*4] ; VA=006A9608
c3_at 0x85ee, 5, cmp byte [byte eax + esi + 1], strict byte 0 ; VA=006A960B
c3_at 0x85f3, 2, jne short 0x6a9636 ; VA=006A9610
c3_at 0x85f5, 3, mov eax, dword [byte ebp + 8] ; VA=006A9612
c3_at 0x85f8, 1, push eax ; VA=006A9615
c3_at 0x85f9, 3, lea edx, [byte esi + 1] ; VA=006A9616
c3_at 0x85fc, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006A9619
c3_at 0x85fe, 5, call near 0x6a946c ; VA=006A961B
c3_at 0x8603, 1, pop ecx ; VA=006A9620
c3_at 0x8604, 2, c3rr 0x84, al, al ; test al, al ; VA=006A9621
c3_at 0x8606, 2, je short 0x6a9636 ; VA=006A9623
c3_at 0x8608, 3, mov eax, dword [byte ebp + 8] ; VA=006A9625
c3_at 0x860b, 1, push eax ; VA=006A9628
c3_at 0x860c, 3, lea edx, [byte esi + 1] ; VA=006A9629
c3_at 0x860f, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006A962C
c3_at 0x8611, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006A962E
c3_at 0x8613, 5, call near 0x6a951c ; VA=006A9630
c3_at 0x8618, 1, pop ecx ; VA=006A9635
c3_at 0x8619, 1, inc edi ; VA=006A9636
c3_at 0x861a, 3, cmp edi, dword [byte ebp - 0xc] ; VA=006A9637
c3_at 0x861d, 2, jle short 0x6a95bf ; VA=006A963A
c3_at 0x861f, 1, pop edi ; VA=006A963C
c3_at 0x8620, 1, pop esi ; VA=006A963D
c3_at 0x8621, 1, pop ebx ; VA=006A963E
c3_at 0x8622, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006A963F
c3_at 0x8624, 1, pop ebp ; VA=006A9641
c3_at 0x8625, 1, ret ; VA=006A9642
opaque 0x8626, 0x2a8a43, 0x1
c3_at 0x8627, 1, push ebp ; VA=006A9644
c3_at 0x8628, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9645
c3_at 0x862a, 3, add esp, strict byte -8 ; VA=006A9647
c3_at 0x862d, 1, push ebx ; VA=006A964A
c3_at 0x862e, 1, push esi ; VA=006A964B
c3_at 0x862f, 1, push edi ; VA=006A964C
c3_at 0x8630, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006A964D
c3_at 0x8634, 3, mov eax, dword [byte ebp + 8] ; VA=006A9651
c3_at 0x8637, 3, mov eax, dword [byte eax - 8] ; VA=006A9654
c3_at 0x863a, 1, dec eax ; VA=006A9657
c3_at 0x863b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9658
c3_at 0x863d, 2, jl short 0x6a96af ; VA=006A965A
c3_at 0x863f, 1, inc eax ; VA=006A965C
c3_at 0x8640, 3, mov dword [byte ebp - 8], eax ; VA=006A965D
c3_at 0x8643, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006A9660
c3_at 0x8645, 3, mov eax, dword [byte ebp + 8] ; VA=006A9662
c3_at 0x8648, 3, mov edi, dword [byte eax - 0xc] ; VA=006A9665
c3_at 0x864b, 1, dec edi ; VA=006A9668
c3_at 0x864c, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006A9669
c3_at 0x864e, 2, jl short 0x6a96a9 ; VA=006A966B
c3_at 0x8650, 1, inc edi ; VA=006A966D
c3_at 0x8651, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A966E
c3_at 0x8653, 3, mov eax, dword [byte ebp + 8] ; VA=006A9670
c3_at 0x8656, 3, mov eax, dword [byte eax - 0x10] ; VA=006A9673
c3_at 0x8659, 3, mov eax, dword [eax + esi*4] ; VA=006A9676
c3_at 0x865c, 4, cmp byte [eax + ebx], strict byte 0 ; VA=006A9679
c3_at 0x8660, 2, jne short 0x6a96a5 ; VA=006A967D
c3_at 0x8662, 3, mov eax, dword [byte ebp + 8] ; VA=006A967F
c3_at 0x8665, 1, push eax ; VA=006A9682
c3_at 0x8666, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006A9683
c3_at 0x8668, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A9685
c3_at 0x866a, 5, call near 0x6a946c ; VA=006A9687
c3_at 0x866f, 1, pop ecx ; VA=006A968C
c3_at 0x8670, 2, c3rr 0x84, al, al ; test al, al ; VA=006A968D
c3_at 0x8672, 2, je short 0x6a96a5 ; VA=006A968F
c3_at 0x8674, 3, inc byte [byte ebp - 1] ; VA=006A9691
c3_at 0x8677, 3, mov eax, dword [byte ebp + 8] ; VA=006A9694
c3_at 0x867a, 1, push eax ; VA=006A9697
c3_at 0x867b, 3, mov cl, byte [byte ebp - 1] ; VA=006A9698
c3_at 0x867e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006A969B
c3_at 0x8680, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A969D
c3_at 0x8682, 5, call near 0x6a951c ; VA=006A969F
c3_at 0x8687, 1, pop ecx ; VA=006A96A4
c3_at 0x8688, 1, inc ebx ; VA=006A96A5
c3_at 0x8689, 1, dec edi ; VA=006A96A6
c3_at 0x868a, 2, jne short 0x6a9670 ; VA=006A96A7
c3_at 0x868c, 1, inc esi ; VA=006A96A9
c3_at 0x868d, 3, dec dword [byte ebp - 8] ; VA=006A96AA
c3_at 0x8690, 2, jne short 0x6a9662 ; VA=006A96AD
c3_at 0x8692, 3, mov al, byte [byte ebp - 1] ; VA=006A96AF
c3_at 0x8695, 1, pop edi ; VA=006A96B2
c3_at 0x8696, 1, pop esi ; VA=006A96B3
c3_at 0x8697, 1, pop ebx ; VA=006A96B4
c3_at 0x8698, 1, pop ecx ; VA=006A96B5
c3_at 0x8699, 1, pop ecx ; VA=006A96B6
c3_at 0x869a, 1, pop ebp ; VA=006A96B7
c3_at 0x869b, 1, ret ; VA=006A96B8
opaque 0x869c, 0x2a8ab9, 0x3
c3_at 0x869f, 1, push ebp ; VA=006A96BC
c3_at 0x86a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A96BD
c3_at 0x86a2, 3, add esp, strict byte -0x14 ; VA=006A96BF
c3_at 0x86a5, 1, push ebx ; VA=006A96C2
c3_at 0x86a6, 1, push esi ; VA=006A96C3
c3_at 0x86a7, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006A96C4
c3_at 0x86ab, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A96C8
c3_at 0x86ad, 3, mov dword [byte ebp - 0xc], edx ; VA=006A96CA
c3_at 0x86b0, 5, and eax, strict dword 0xff ; VA=006A96CD
c3_at 0x86b5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A96D2
c3_at 0x86b7, 2, jle short 0x6a9739 ; VA=006A96D4
c3_at 0x86b9, 3, mov dword [byte ebp - 0x10], eax ; VA=006A96D6
c3_at 0x86bc, 5, mov esi, strict dword 1 ; VA=006A96D9
c3_at 0x86c1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A96DE
c3_at 0x86c3, 3, mov dword [byte ebp - 8], eax ; VA=006A96E0
c3_at 0x86c6, 3, mov eax, dword [byte ebp + 8] ; VA=006A96E3
c3_at 0x86c9, 3, mov eax, dword [byte eax - 8] ; VA=006A96E6
c3_at 0x86cc, 1, dec eax ; VA=006A96E9
c3_at 0x86cd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A96EA
c3_at 0x86cf, 2, jl short 0x6a9720 ; VA=006A96EC
c3_at 0x86d1, 1, inc eax ; VA=006A96EE
c3_at 0x86d2, 3, mov dword [byte ebp - 0x14], eax ; VA=006A96EF
c3_at 0x86d5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006A96F2
c3_at 0x86d7, 3, mov eax, dword [byte ebp + 8] ; VA=006A96F4
c3_at 0x86da, 3, mov eax, dword [byte eax - 0xc] ; VA=006A96F7
c3_at 0x86dd, 1, dec eax ; VA=006A96FA
c3_at 0x86de, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A96FB
c3_at 0x86e0, 2, jl short 0x6a971a ; VA=006A96FD
c3_at 0x86e2, 1, inc eax ; VA=006A96FF
c3_at 0x86e3, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A9700
c3_at 0x86e5, 3, mov ebx, dword [byte ebp + 8] ; VA=006A9702
c3_at 0x86e8, 3, mov ebx, dword [byte ebx - 0x10] ; VA=006A9705
c3_at 0x86eb, 3, mov ebx, dword [ebx + ecx*4] ; VA=006A9708
c3_at 0x86ee, 4, movzx ebx, byte [ebx + edx] ; VA=006A970B
c3_at 0x86f2, 2, c3rr 0x3b, esi, ebx ; cmp esi, ebx ; VA=006A970F
c3_at 0x86f4, 2, jne short 0x6a9716 ; VA=006A9711
c3_at 0x86f6, 3, inc dword [byte ebp - 8] ; VA=006A9713
c3_at 0x86f9, 1, inc edx ; VA=006A9716
c3_at 0x86fa, 1, dec eax ; VA=006A9717
c3_at 0x86fb, 2, jne short 0x6a9702 ; VA=006A9718
c3_at 0x86fd, 1, inc ecx ; VA=006A971A
c3_at 0x86fe, 3, dec dword [byte ebp - 0x14] ; VA=006A971B
c3_at 0x8701, 2, jne short 0x6a96f4 ; VA=006A971E
c3_at 0x8703, 3, mov eax, dword [byte ebp - 8] ; VA=006A9720
c3_at 0x8706, 3, cmp eax, dword [byte ebp - 0xc] ; VA=006A9723
c3_at 0x8709, 2, jl short 0x6a9733 ; VA=006A9726
c3_at 0x870b, 3, mov eax, dword [byte ebp - 8] ; VA=006A9728
c3_at 0x870e, 3, mov dword [byte ebp - 0xc], eax ; VA=006A972B
c3_at 0x8711, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A972E
c3_at 0x8713, 3, mov byte [byte ebp - 1], al ; VA=006A9730
c3_at 0x8716, 1, inc esi ; VA=006A9733
c3_at 0x8717, 3, dec dword [byte ebp - 0x10] ; VA=006A9734
c3_at 0x871a, 2, jne short 0x6a96de ; VA=006A9737
c3_at 0x871c, 3, mov al, byte [byte ebp - 1] ; VA=006A9739
c3_at 0x871f, 1, pop esi ; VA=006A973C
c3_at 0x8720, 1, pop ebx ; VA=006A973D
c3_at 0x8721, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006A973E
c3_at 0x8723, 1, pop ebp ; VA=006A9740
c3_at 0x8724, 1, ret ; VA=006A9741
opaque 0x8725, 0x2a8b42, 0x2
c3_at 0x8727, 1, push ebp ; VA=006A9744
c3_at 0x8728, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9745
c3_at 0x872a, 3, add esp, strict byte -0x34 ; VA=006A9747
c3_at 0x872d, 1, push ebx ; VA=006A974A
c3_at 0x872e, 1, push esi ; VA=006A974B
c3_at 0x872f, 1, push edi ; VA=006A974C
c3_at 0x8730, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A974D
c3_at 0x8732, 3, mov dword [byte ebp - 0x10], eax ; VA=006A974F
c3_at 0x8735, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9752
c3_at 0x8737, 1, push ebp ; VA=006A9754
c3_at 0x8738, 5, push strict dword 0x6a9cc1 ; VA=006A9755
c3_at 0x873d, 3, push dword fs:[eax] ; VA=006A975A
c3_at 0x8740, 3, mov dword fs:[eax], esp ; VA=006A975D
c3_at 0x8743, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9760
c3_at 0x8745, 3, mov dword [byte ebp - 0x14], eax ; VA=006A9762
c3_at 0x8748, 4, cmp dword [byte ebp + 8], strict byte 0 ; VA=006A9765
c3_at 0x874c, 6, je near 0x6a9ca5 ; VA=006A9769
c3_at 0x8752, 5, call near 0x705944 ; VA=006A976F
c3_at 0x8757, 3, mov eax, dword [byte eax + 0x4c] ; VA=006A9774
c3_at 0x875a, 3, mov eax, dword [byte eax + 0x5c] ; VA=006A9777
c3_at 0x875d, 3, mov eax, dword [byte eax + 4] ; VA=006A977A
c3_at 0x8760, 3, mov dword [byte ebp - 0x18], eax ; VA=006A977D
c3_at 0x8763, 5, call near 0x705944 ; VA=006A9780
c3_at 0x8768, 3, mov eax, dword [byte eax + 0x4c] ; VA=006A9785
c3_at 0x876b, 3, mov eax, dword [byte eax + 0x5c] ; VA=006A9788
c3_at 0x876e, 3, mov eax, dword [byte eax + 4] ; VA=006A978B
c3_at 0x8771, 3, mov eax, dword [byte eax + 0x54] ; VA=006A978E
c3_at 0x8774, 3, mov dword [byte ebp - 4], eax ; VA=006A9791
c3_at 0x8777, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A9794
c3_at 0x877a, 3, mov eax, dword [byte eax + 8] ; VA=006A9797
c3_at 0x877d, 2, sar eax, 1 ; VA=006A979A
c3_at 0x877f, 2, jns short 0x6a97a1 ; VA=006A979C
c3_at 0x8781, 3, adc eax, strict byte 0 ; VA=006A979E
c3_at 0x8784, 3, mov dword [byte ebp - 0xc], eax ; VA=006A97A1
c3_at 0x8787, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A97A4
c3_at 0x878a, 3, mov eax, dword [byte eax + 4] ; VA=006A97A7
c3_at 0x878d, 2, sar eax, 1 ; VA=006A97AA
c3_at 0x878f, 2, jns short 0x6a97b1 ; VA=006A97AC
c3_at 0x8791, 3, adc eax, strict byte 0 ; VA=006A97AE
c3_at 0x8794, 3, mov dword [byte ebp - 8], eax ; VA=006A97B1
c3_at 0x8797, 3, mov eax, dword [byte ebp - 0xc] ; VA=006A97B4
c3_at 0x879a, 1, push eax ; VA=006A97B7
c3_at 0x879b, 3, mov eax, dword [byte ebp - 8] ; VA=006A97B8
c3_at 0x879e, 1, push eax ; VA=006A97BB
c3_at 0x879f, 3, lea eax, [byte ebp - 0x10] ; VA=006A97BC
c3_at 0x87a2, 5, mov ecx, strict dword 2 ; VA=006A97BF
c3_at 0x87a7, 6, mov edx, dword [dword 0x6a9338] ; VA=006A97C4
c3_at 0x87ad, 5, call near 0x406d50 ; VA=006A97CA
c3_at 0x87b2, 3, add esp, strict byte 8 ; VA=006A97CF
c3_at 0x87b5, 1, push ebp ; VA=006A97D2
c3_at 0x87b6, 5, call near 0x6a94e0 ; VA=006A97D3
c3_at 0x87bb, 1, pop ecx ; VA=006A97D8
c3_at 0x87bc, 1, push ebp ; VA=006A97D9
c3_at 0x87bd, 1, push ebp ; VA=006A97DA
c3_at 0x87be, 5, call near 0x6a9644 ; VA=006A97DB
c3_at 0x87c3, 1, pop ecx ; VA=006A97E0
c3_at 0x87c4, 5, call near 0x6a96bc ; VA=006A97E1
c3_at 0x87c9, 1, pop ecx ; VA=006A97E6
c3_at 0x87ca, 5, and eax, strict dword 0xff ; VA=006A97E7
c3_at 0x87cf, 3, mov dword [byte ebp - 0x1c], eax ; VA=006A97EC
c3_at 0x87d2, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=006A97EF
c3_at 0x87d6, 6, jle near 0x6a9c97 ; VA=006A97F3
c3_at 0x87dc, 3, mov edx, dword [byte ebp - 0x18] ; VA=006A97F9
c3_at 0x87df, 3, mov edx, dword [byte edx + 4] ; VA=006A97FC
c3_at 0x87e2, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A97FF
c3_at 0x87e5, 3, mov eax, dword [byte eax + 8] ; VA=006A9802
c3_at 0x87e8, 2, c3rr 0x3b, edx, eax ; cmp edx, eax ; VA=006A9805
c3_at 0x87ea, 2, jl short 0x6a9818 ; VA=006A9807
c3_at 0x87ec, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9809
c3_at 0x87ee, 2, jns short 0x6a9810 ; VA=006A980B
c3_at 0x87f0, 3, add eax, strict byte 3 ; VA=006A980D
c3_at 0x87f3, 3, sar eax, strict byte 2 ; VA=006A9810
c3_at 0x87f6, 3, mov dword [byte ebp - 0x20], eax ; VA=006A9813
c3_at 0x87f9, 2, jmp short 0x6a9825 ; VA=006A9816
c3_at 0x87fb, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=006A9818
c3_at 0x87fd, 2, jns short 0x6a981f ; VA=006A981A
c3_at 0x87ff, 3, add edx, strict byte 3 ; VA=006A981C
c3_at 0x8802, 3, sar edx, strict byte 2 ; VA=006A981F
c3_at 0x8805, 3, mov dword [byte ebp - 0x20], edx ; VA=006A9822
c3_at 0x8808, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9825
c3_at 0x880a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A9827
c3_at 0x880c, 2, jmp short 0x6a986a ; VA=006A9829
c3_at 0x880e, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=006A982B
c3_at 0x8810, 2, jmp short 0x6a9860 ; VA=006A982D
c3_at 0x8812, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A982F
c3_at 0x8815, 3, mov ecx, dword [ecx + edx*4] ; VA=006A9832
c3_at 0x8818, 4, movzx ecx, byte [ecx + eax] ; VA=006A9835
c3_at 0x881c, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A9839
c3_at 0x881f, 2, jne short 0x6a9848 ; VA=006A983C
c3_at 0x8821, 2, mov bl, strict byte 1 ; VA=006A983E
c3_at 0x8823, 3, mov dword [byte ebp - 0x24], edx ; VA=006A9840
c3_at 0x8826, 3, mov dword [byte ebp - 0x28], eax ; VA=006A9843
c3_at 0x8829, 2, jmp short 0x6a985f ; VA=006A9846
c3_at 0x882b, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A9848
c3_at 0x882e, 3, mov ecx, dword [ecx + eax*4] ; VA=006A984B
c3_at 0x8831, 4, movzx ecx, byte [ecx + edx] ; VA=006A984E
c3_at 0x8835, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A9852
c3_at 0x8838, 2, jne short 0x6a985f ; VA=006A9855
c3_at 0x883a, 2, mov bl, strict byte 1 ; VA=006A9857
c3_at 0x883c, 3, mov dword [byte ebp - 0x24], eax ; VA=006A9859
c3_at 0x883f, 3, mov dword [byte ebp - 0x28], edx ; VA=006A985C
c3_at 0x8842, 1, inc eax ; VA=006A985F
c3_at 0x8843, 3, cmp eax, dword [byte ebp - 0x20] ; VA=006A9860
c3_at 0x8846, 2, jge short 0x6a9869 ; VA=006A9863
c3_at 0x8848, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9865
c3_at 0x884a, 2, je short 0x6a982f ; VA=006A9867
c3_at 0x884c, 1, inc edx ; VA=006A9869
c3_at 0x884d, 3, cmp edx, dword [byte ebp - 0x20] ; VA=006A986A
c3_at 0x8850, 2, jge short 0x6a9873 ; VA=006A986D
c3_at 0x8852, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A986F
c3_at 0x8854, 2, je short 0x6a982b ; VA=006A9871
c3_at 0x8856, 3, lea eax, [byte ebp - 0x34] ; VA=006A9873
c3_at 0x8859, 1, push eax ; VA=006A9876
c3_at 0x885a, 3, mov ecx, dword [byte ebp - 0x28] ; VA=006A9877
c3_at 0x885d, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A987A
c3_at 0x885f, 3, mov edx, dword [byte ebp - 0x24] ; VA=006A987C
c3_at 0x8862, 2, c3rr 0x03, edx, edx ; add edx, edx ; VA=006A987F
c3_at 0x8864, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A9881
c3_at 0x8867, 5, call near 0x7d93cc ; VA=006A9884
c3_at 0x886c, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9889
c3_at 0x886e, 6, je near 0x6a9925 ; VA=006A988B
c3_at 0x8874, 1, push ebp ; VA=006A9891
c3_at 0x8875, 3, lea eax, [byte ebp - 0x34] ; VA=006A9892
c3_at 0x8878, 5, call near 0x6a9360 ; VA=006A9895
c3_at 0x887d, 1, pop ecx ; VA=006A989A
c3_at 0x887e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A989B
c3_at 0x8880, 6, jne near 0x6a9925 ; VA=006A989D
c3_at 0x8886, 3, inc dword [byte ebp - 0x14] ; VA=006A98A3
c3_at 0x8889, 5, call near 0x705944 ; VA=006A98A6
c3_at 0x888e, 5, call near 0x705de0 ; VA=006A98AB
c3_at 0x8893, 3, mov eax, dword [byte eax + 0x34] ; VA=006A98B0
c3_at 0x8896, 5, call near 0x768dec ; VA=006A98B3
c3_at 0x889b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A98B8
c3_at 0x889d, 3, lea eax, [byte ebx + 0xc] ; VA=006A98BA
c3_at 0x88a0, 5, mov edx, strict dword 0x6a9cdc ; VA=006A98BD
c3_at 0x88a5, 5, call near 0x405454 ; VA=006A98C2
c3_at 0x88aa, 3, lea eax, [byte ebx + 0x60] ; VA=006A98C7
c3_at 0x88ad, 3, mov edx, dword [byte ebp + 8] ; VA=006A98CA
c3_at 0x88b0, 5, call near 0x405454 ; VA=006A98CD
c3_at 0x88b5, 3, fld dword [byte ebp - 0x34] ; VA=006A98D2
c3_at 0x88b8, 6, fsub dword [dword 0x6a9cf4] ; VA=006A98D5
c3_at 0x88be, 3, add esp, strict byte -4 ; VA=006A98DB
c3_at 0x88c1, 3, fstp dword [esp] ; VA=006A98DE
c3_at 0x88c4, 1, wait ; VA=006A98E1
c3_at 0x88c5, 3, fld dword [byte ebp - 0x2c] ; VA=006A98E2
c3_at 0x88c8, 6, fsub dword [dword 0x6a9cf4] ; VA=006A98E5
c3_at 0x88ce, 3, add esp, strict byte -4 ; VA=006A98EB
c3_at 0x88d1, 3, fstp dword [esp] ; VA=006A98EE
c3_at 0x88d4, 1, wait ; VA=006A98F1
c3_at 0x88d5, 3, fld dword [byte ebp - 0x34] ; VA=006A98F2
c3_at 0x88d8, 6, fadd dword [dword 0x6a9cf4] ; VA=006A98F5
c3_at 0x88de, 3, add esp, strict byte -4 ; VA=006A98FB
c3_at 0x88e1, 3, fstp dword [esp] ; VA=006A98FE
c3_at 0x88e4, 1, wait ; VA=006A9901
c3_at 0x88e5, 3, fld dword [byte ebp - 0x2c] ; VA=006A9902
c3_at 0x88e8, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9905
c3_at 0x88ee, 3, add esp, strict byte -4 ; VA=006A990B
c3_at 0x88f1, 3, fstp dword [esp] ; VA=006A990E
c3_at 0x88f4, 1, wait ; VA=006A9911
c3_at 0x88f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9912
c3_at 0x88f7, 5, call near 0x767ea4 ; VA=006A9914
c3_at 0x88fc, 4, mov byte [byte ebx + 0x44], strict byte 0 ; VA=006A9919
c3_at 0x8900, 4, mov byte [byte ebx + 0x6d], strict byte 1 ; VA=006A991D
c3_at 0x8904, 4, mov byte [byte ebx + 0x10], strict byte 1 ; VA=006A9921
c3_at 0x8908, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9925
c3_at 0x890a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A9927
c3_at 0x890c, 2, jmp short 0x6a9976 ; VA=006A9929
c3_at 0x890e, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=006A992B
c3_at 0x8910, 2, jmp short 0x6a996c ; VA=006A992D
c3_at 0x8912, 3, mov esi, dword [byte ebp - 0xc] ; VA=006A992F
c3_at 0x8915, 1, dec esi ; VA=006A9932
c3_at 0x8916, 2, c3rr 0x2b, esi, eax ; sub esi, eax ; VA=006A9933
c3_at 0x8918, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A9935
c3_at 0x891b, 3, mov ecx, dword [ecx + edx*4] ; VA=006A9938
c3_at 0x891e, 4, movzx ecx, byte [ecx + esi] ; VA=006A993B
c3_at 0x8922, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A993F
c3_at 0x8925, 2, jne short 0x6a994e ; VA=006A9942
c3_at 0x8927, 2, mov bl, strict byte 1 ; VA=006A9944
c3_at 0x8929, 3, mov dword [byte ebp - 0x24], edx ; VA=006A9946
c3_at 0x892c, 3, mov dword [byte ebp - 0x28], esi ; VA=006A9949
c3_at 0x892f, 2, jmp short 0x6a996b ; VA=006A994C
c3_at 0x8931, 3, mov esi, dword [byte ebp - 0xc] ; VA=006A994E
c3_at 0x8934, 1, dec esi ; VA=006A9951
c3_at 0x8935, 2, c3rr 0x2b, esi, edx ; sub esi, edx ; VA=006A9952
c3_at 0x8937, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A9954
c3_at 0x893a, 3, mov ecx, dword [ecx + eax*4] ; VA=006A9957
c3_at 0x893d, 4, movzx ecx, byte [ecx + esi] ; VA=006A995A
c3_at 0x8941, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A995E
c3_at 0x8944, 2, jne short 0x6a996b ; VA=006A9961
c3_at 0x8946, 2, mov bl, strict byte 1 ; VA=006A9963
c3_at 0x8948, 3, mov dword [byte ebp - 0x24], eax ; VA=006A9965
c3_at 0x894b, 3, mov dword [byte ebp - 0x28], esi ; VA=006A9968
c3_at 0x894e, 1, inc eax ; VA=006A996B
c3_at 0x894f, 3, cmp eax, dword [byte ebp - 0x20] ; VA=006A996C
c3_at 0x8952, 2, jge short 0x6a9975 ; VA=006A996F
c3_at 0x8954, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9971
c3_at 0x8956, 2, je short 0x6a992f ; VA=006A9973
c3_at 0x8958, 1, inc edx ; VA=006A9975
c3_at 0x8959, 3, cmp edx, dword [byte ebp - 0x20] ; VA=006A9976
c3_at 0x895c, 2, jge short 0x6a997f ; VA=006A9979
c3_at 0x895e, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A997B
c3_at 0x8960, 2, je short 0x6a992b ; VA=006A997D
c3_at 0x8962, 3, lea eax, [byte ebp - 0x34] ; VA=006A997F
c3_at 0x8965, 1, push eax ; VA=006A9982
c3_at 0x8966, 3, mov ecx, dword [byte ebp - 0x28] ; VA=006A9983
c3_at 0x8969, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A9986
c3_at 0x896b, 3, mov edx, dword [byte ebp - 0x24] ; VA=006A9988
c3_at 0x896e, 2, c3rr 0x03, edx, edx ; add edx, edx ; VA=006A998B
c3_at 0x8970, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A998D
c3_at 0x8973, 5, call near 0x7d93cc ; VA=006A9990
c3_at 0x8978, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9995
c3_at 0x897a, 6, je near 0x6a9a31 ; VA=006A9997
c3_at 0x8980, 1, push ebp ; VA=006A999D
c3_at 0x8981, 3, lea eax, [byte ebp - 0x34] ; VA=006A999E
c3_at 0x8984, 5, call near 0x6a9360 ; VA=006A99A1
c3_at 0x8989, 1, pop ecx ; VA=006A99A6
c3_at 0x898a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A99A7
c3_at 0x898c, 6, jne near 0x6a9a31 ; VA=006A99A9
c3_at 0x8992, 3, inc dword [byte ebp - 0x14] ; VA=006A99AF
c3_at 0x8995, 5, call near 0x705944 ; VA=006A99B2
c3_at 0x899a, 5, call near 0x705de0 ; VA=006A99B7
c3_at 0x899f, 3, mov eax, dword [byte eax + 0x34] ; VA=006A99BC
c3_at 0x89a2, 5, call near 0x768dec ; VA=006A99BF
c3_at 0x89a7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A99C4
c3_at 0x89a9, 3, lea eax, [byte ebx + 0xc] ; VA=006A99C6
c3_at 0x89ac, 5, mov edx, strict dword 0x6a9d00 ; VA=006A99C9
c3_at 0x89b1, 5, call near 0x405454 ; VA=006A99CE
c3_at 0x89b6, 3, lea eax, [byte ebx + 0x60] ; VA=006A99D3
c3_at 0x89b9, 3, mov edx, dword [byte ebp + 8] ; VA=006A99D6
c3_at 0x89bc, 5, call near 0x405454 ; VA=006A99D9
c3_at 0x89c1, 3, fld dword [byte ebp - 0x34] ; VA=006A99DE
c3_at 0x89c4, 6, fsub dword [dword 0x6a9cf4] ; VA=006A99E1
c3_at 0x89ca, 3, add esp, strict byte -4 ; VA=006A99E7
c3_at 0x89cd, 3, fstp dword [esp] ; VA=006A99EA
c3_at 0x89d0, 1, wait ; VA=006A99ED
c3_at 0x89d1, 3, fld dword [byte ebp - 0x2c] ; VA=006A99EE
c3_at 0x89d4, 6, fsub dword [dword 0x6a9cf4] ; VA=006A99F1
c3_at 0x89da, 3, add esp, strict byte -4 ; VA=006A99F7
c3_at 0x89dd, 3, fstp dword [esp] ; VA=006A99FA
c3_at 0x89e0, 1, wait ; VA=006A99FD
c3_at 0x89e1, 3, fld dword [byte ebp - 0x34] ; VA=006A99FE
c3_at 0x89e4, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9A01
c3_at 0x89ea, 3, add esp, strict byte -4 ; VA=006A9A07
c3_at 0x89ed, 3, fstp dword [esp] ; VA=006A9A0A
c3_at 0x89f0, 1, wait ; VA=006A9A0D
c3_at 0x89f1, 3, fld dword [byte ebp - 0x2c] ; VA=006A9A0E
c3_at 0x89f4, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9A11
c3_at 0x89fa, 3, add esp, strict byte -4 ; VA=006A9A17
c3_at 0x89fd, 3, fstp dword [esp] ; VA=006A9A1A
c3_at 0x8a00, 1, wait ; VA=006A9A1D
c3_at 0x8a01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9A1E
c3_at 0x8a03, 5, call near 0x767ea4 ; VA=006A9A20
c3_at 0x8a08, 4, mov byte [byte ebx + 0x44], strict byte 0 ; VA=006A9A25
c3_at 0x8a0c, 4, mov byte [byte ebx + 0x6d], strict byte 1 ; VA=006A9A29
c3_at 0x8a10, 4, mov byte [byte ebx + 0x10], strict byte 1 ; VA=006A9A2D
c3_at 0x8a14, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9A31
c3_at 0x8a16, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A9A33
c3_at 0x8a18, 2, jmp short 0x6a9a82 ; VA=006A9A35
c3_at 0x8a1a, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=006A9A37
c3_at 0x8a1c, 2, jmp short 0x6a9a78 ; VA=006A9A39
c3_at 0x8a1e, 3, mov esi, dword [byte ebp - 8] ; VA=006A9A3B
c3_at 0x8a21, 1, dec esi ; VA=006A9A3E
c3_at 0x8a22, 2, c3rr 0x2b, esi, edx ; sub esi, edx ; VA=006A9A3F
c3_at 0x8a24, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A9A41
c3_at 0x8a27, 3, mov ecx, dword [ecx + esi*4] ; VA=006A9A44
c3_at 0x8a2a, 4, movzx ecx, byte [ecx + eax] ; VA=006A9A47
c3_at 0x8a2e, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A9A4B
c3_at 0x8a31, 2, jne short 0x6a9a5a ; VA=006A9A4E
c3_at 0x8a33, 2, mov bl, strict byte 1 ; VA=006A9A50
c3_at 0x8a35, 3, mov dword [byte ebp - 0x24], esi ; VA=006A9A52
c3_at 0x8a38, 3, mov dword [byte ebp - 0x28], eax ; VA=006A9A55
c3_at 0x8a3b, 2, jmp short 0x6a9a77 ; VA=006A9A58
c3_at 0x8a3d, 3, mov esi, dword [byte ebp - 8] ; VA=006A9A5A
c3_at 0x8a40, 1, dec esi ; VA=006A9A5D
c3_at 0x8a41, 2, c3rr 0x2b, esi, eax ; sub esi, eax ; VA=006A9A5E
c3_at 0x8a43, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A9A60
c3_at 0x8a46, 3, mov ecx, dword [ecx + esi*4] ; VA=006A9A63
c3_at 0x8a49, 4, movzx ecx, byte [ecx + edx] ; VA=006A9A66
c3_at 0x8a4d, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A9A6A
c3_at 0x8a50, 2, jne short 0x6a9a77 ; VA=006A9A6D
c3_at 0x8a52, 2, mov bl, strict byte 1 ; VA=006A9A6F
c3_at 0x8a54, 3, mov dword [byte ebp - 0x24], esi ; VA=006A9A71
c3_at 0x8a57, 3, mov dword [byte ebp - 0x28], edx ; VA=006A9A74
c3_at 0x8a5a, 1, inc eax ; VA=006A9A77
c3_at 0x8a5b, 3, cmp eax, dword [byte ebp - 0x20] ; VA=006A9A78
c3_at 0x8a5e, 2, jge short 0x6a9a81 ; VA=006A9A7B
c3_at 0x8a60, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9A7D
c3_at 0x8a62, 2, je short 0x6a9a3b ; VA=006A9A7F
c3_at 0x8a64, 1, inc edx ; VA=006A9A81
c3_at 0x8a65, 3, cmp edx, dword [byte ebp - 0x20] ; VA=006A9A82
c3_at 0x8a68, 2, jge short 0x6a9a8b ; VA=006A9A85
c3_at 0x8a6a, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9A87
c3_at 0x8a6c, 2, je short 0x6a9a37 ; VA=006A9A89
c3_at 0x8a6e, 3, lea eax, [byte ebp - 0x34] ; VA=006A9A8B
c3_at 0x8a71, 1, push eax ; VA=006A9A8E
c3_at 0x8a72, 3, mov ecx, dword [byte ebp - 0x28] ; VA=006A9A8F
c3_at 0x8a75, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A9A92
c3_at 0x8a77, 3, mov edx, dword [byte ebp - 0x24] ; VA=006A9A94
c3_at 0x8a7a, 2, c3rr 0x03, edx, edx ; add edx, edx ; VA=006A9A97
c3_at 0x8a7c, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A9A99
c3_at 0x8a7f, 5, call near 0x7d93cc ; VA=006A9A9C
c3_at 0x8a84, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9AA1
c3_at 0x8a86, 6, je near 0x6a9b3d ; VA=006A9AA3
c3_at 0x8a8c, 1, push ebp ; VA=006A9AA9
c3_at 0x8a8d, 3, lea eax, [byte ebp - 0x34] ; VA=006A9AAA
c3_at 0x8a90, 5, call near 0x6a9360 ; VA=006A9AAD
c3_at 0x8a95, 1, pop ecx ; VA=006A9AB2
c3_at 0x8a96, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9AB3
c3_at 0x8a98, 6, jne near 0x6a9b3d ; VA=006A9AB5
c3_at 0x8a9e, 3, inc dword [byte ebp - 0x14] ; VA=006A9ABB
c3_at 0x8aa1, 5, call near 0x705944 ; VA=006A9ABE
c3_at 0x8aa6, 5, call near 0x705de0 ; VA=006A9AC3
c3_at 0x8aab, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9AC8
c3_at 0x8aae, 5, call near 0x768dec ; VA=006A9ACB
c3_at 0x8ab3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9AD0
c3_at 0x8ab5, 3, lea eax, [byte ebx + 0xc] ; VA=006A9AD2
c3_at 0x8ab8, 5, mov edx, strict dword 0x6a9d20 ; VA=006A9AD5
c3_at 0x8abd, 5, call near 0x405454 ; VA=006A9ADA
c3_at 0x8ac2, 3, lea eax, [byte ebx + 0x60] ; VA=006A9ADF
c3_at 0x8ac5, 3, mov edx, dword [byte ebp + 8] ; VA=006A9AE2
c3_at 0x8ac8, 5, call near 0x405454 ; VA=006A9AE5
c3_at 0x8acd, 3, fld dword [byte ebp - 0x34] ; VA=006A9AEA
c3_at 0x8ad0, 6, fsub dword [dword 0x6a9cf4] ; VA=006A9AED
c3_at 0x8ad6, 3, add esp, strict byte -4 ; VA=006A9AF3
c3_at 0x8ad9, 3, fstp dword [esp] ; VA=006A9AF6
c3_at 0x8adc, 1, wait ; VA=006A9AF9
c3_at 0x8add, 3, fld dword [byte ebp - 0x2c] ; VA=006A9AFA
c3_at 0x8ae0, 6, fsub dword [dword 0x6a9cf4] ; VA=006A9AFD
c3_at 0x8ae6, 3, add esp, strict byte -4 ; VA=006A9B03
c3_at 0x8ae9, 3, fstp dword [esp] ; VA=006A9B06
c3_at 0x8aec, 1, wait ; VA=006A9B09
c3_at 0x8aed, 3, fld dword [byte ebp - 0x34] ; VA=006A9B0A
c3_at 0x8af0, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9B0D
c3_at 0x8af6, 3, add esp, strict byte -4 ; VA=006A9B13
c3_at 0x8af9, 3, fstp dword [esp] ; VA=006A9B16
c3_at 0x8afc, 1, wait ; VA=006A9B19
c3_at 0x8afd, 3, fld dword [byte ebp - 0x2c] ; VA=006A9B1A
c3_at 0x8b00, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9B1D
c3_at 0x8b06, 3, add esp, strict byte -4 ; VA=006A9B23
c3_at 0x8b09, 3, fstp dword [esp] ; VA=006A9B26
c3_at 0x8b0c, 1, wait ; VA=006A9B29
c3_at 0x8b0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9B2A
c3_at 0x8b0f, 5, call near 0x767ea4 ; VA=006A9B2C
c3_at 0x8b14, 4, mov byte [byte ebx + 0x44], strict byte 0 ; VA=006A9B31
c3_at 0x8b18, 4, mov byte [byte ebx + 0x6d], strict byte 1 ; VA=006A9B35
c3_at 0x8b1c, 4, mov byte [byte ebx + 0x10], strict byte 1 ; VA=006A9B39
c3_at 0x8b20, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9B3D
c3_at 0x8b22, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006A9B3F
c3_at 0x8b24, 2, jmp short 0x6a9bc2 ; VA=006A9B41
c3_at 0x8b26, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=006A9B43
c3_at 0x8b28, 2, jmp short 0x6a9bb8 ; VA=006A9B45
c3_at 0x8b2a, 3, mov esi, dword [byte ebp - 8] ; VA=006A9B47
c3_at 0x8b2d, 1, dec esi ; VA=006A9B4A
c3_at 0x8b2e, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006A9B4B
c3_at 0x8b30, 2, c3rr 0x2b, ecx, edx ; sub ecx, edx ; VA=006A9B4D
c3_at 0x8b32, 3, mov edi, dword [byte ebp - 0x10] ; VA=006A9B4F
c3_at 0x8b35, 3, mov ecx, dword [edi + ecx*4] ; VA=006A9B52
c3_at 0x8b38, 3, mov edi, dword [byte ebp - 0xc] ; VA=006A9B55
c3_at 0x8b3b, 1, dec edi ; VA=006A9B58
c3_at 0x8b3c, 2, c3rr 0x2b, edi, eax ; sub edi, eax ; VA=006A9B59
c3_at 0x8b3e, 4, movzx ecx, byte [ecx + edi] ; VA=006A9B5B
c3_at 0x8b42, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A9B5F
c3_at 0x8b45, 2, jne short 0x6a9b8c ; VA=006A9B62
c3_at 0x8b47, 2, mov bl, strict byte 1 ; VA=006A9B64
c3_at 0x8b49, 3, mov ecx, dword [byte ebp - 0x18] ; VA=006A9B66
c3_at 0x8b4c, 3, mov ecx, dword [byte ecx + 8] ; VA=006A9B69
c3_at 0x8b4f, 2, sar ecx, 1 ; VA=006A9B6C
c3_at 0x8b51, 2, jns short 0x6a9b73 ; VA=006A9B6E
c3_at 0x8b53, 3, adc ecx, strict byte 0 ; VA=006A9B70
c3_at 0x8b56, 2, c3rr 0x2b, ecx, edx ; sub ecx, edx ; VA=006A9B73
c3_at 0x8b58, 3, mov dword [byte ebp - 0x24], ecx ; VA=006A9B75
c3_at 0x8b5b, 3, mov ecx, dword [byte ebp - 0x18] ; VA=006A9B78
c3_at 0x8b5e, 3, mov ecx, dword [byte ecx + 4] ; VA=006A9B7B
c3_at 0x8b61, 2, sar ecx, 1 ; VA=006A9B7E
c3_at 0x8b63, 2, jns short 0x6a9b85 ; VA=006A9B80
c3_at 0x8b65, 3, adc ecx, strict byte 0 ; VA=006A9B82
c3_at 0x8b68, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=006A9B85
c3_at 0x8b6a, 3, mov dword [byte ebp - 0x28], ecx ; VA=006A9B87
c3_at 0x8b6d, 2, jmp short 0x6a9bb7 ; VA=006A9B8A
c3_at 0x8b6f, 2, c3rr 0x2b, esi, eax ; sub esi, eax ; VA=006A9B8C
c3_at 0x8b71, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006A9B8E
c3_at 0x8b74, 3, mov ecx, dword [ecx + esi*4] ; VA=006A9B91
c3_at 0x8b77, 3, mov esi, dword [byte ebp - 0xc] ; VA=006A9B94
c3_at 0x8b7a, 1, dec esi ; VA=006A9B97
c3_at 0x8b7b, 2, c3rr 0x2b, esi, edx ; sub esi, edx ; VA=006A9B98
c3_at 0x8b7d, 4, movzx ecx, byte [ecx + esi] ; VA=006A9B9A
c3_at 0x8b81, 3, cmp ecx, dword [byte ebp - 0x1c] ; VA=006A9B9E
c3_at 0x8b84, 2, jne short 0x6a9bb7 ; VA=006A9BA1
c3_at 0x8b86, 2, mov bl, strict byte 1 ; VA=006A9BA3
c3_at 0x8b88, 3, mov ecx, dword [byte ebp - 8] ; VA=006A9BA5
c3_at 0x8b8b, 1, dec ecx ; VA=006A9BA8
c3_at 0x8b8c, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=006A9BA9
c3_at 0x8b8e, 3, mov dword [byte ebp - 0x24], ecx ; VA=006A9BAB
c3_at 0x8b91, 3, mov ecx, dword [byte ebp - 0xc] ; VA=006A9BAE
c3_at 0x8b94, 1, dec ecx ; VA=006A9BB1
c3_at 0x8b95, 2, c3rr 0x2b, ecx, edx ; sub ecx, edx ; VA=006A9BB2
c3_at 0x8b97, 3, mov dword [byte ebp - 0x28], ecx ; VA=006A9BB4
c3_at 0x8b9a, 1, inc eax ; VA=006A9BB7
c3_at 0x8b9b, 3, cmp eax, dword [byte ebp - 0x20] ; VA=006A9BB8
c3_at 0x8b9e, 2, jge short 0x6a9bc1 ; VA=006A9BBB
c3_at 0x8ba0, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9BBD
c3_at 0x8ba2, 2, je short 0x6a9b47 ; VA=006A9BBF
c3_at 0x8ba4, 1, inc edx ; VA=006A9BC1
c3_at 0x8ba5, 3, cmp edx, dword [byte ebp - 0x20] ; VA=006A9BC2
c3_at 0x8ba8, 2, jge short 0x6a9bcf ; VA=006A9BC5
c3_at 0x8baa, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9BC7
c3_at 0x8bac, 6, je near 0x6a9b43 ; VA=006A9BC9
c3_at 0x8bb2, 3, lea eax, [byte ebp - 0x34] ; VA=006A9BCF
c3_at 0x8bb5, 1, push eax ; VA=006A9BD2
c3_at 0x8bb6, 3, mov ecx, dword [byte ebp - 0x28] ; VA=006A9BD3
c3_at 0x8bb9, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A9BD6
c3_at 0x8bbb, 3, mov edx, dword [byte ebp - 0x24] ; VA=006A9BD8
c3_at 0x8bbe, 2, c3rr 0x03, edx, edx ; add edx, edx ; VA=006A9BDB
c3_at 0x8bc0, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A9BDD
c3_at 0x8bc3, 5, call near 0x7d93cc ; VA=006A9BE0
c3_at 0x8bc8, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006A9BE5
c3_at 0x8bca, 6, je near 0x6a9c97 ; VA=006A9BE7
c3_at 0x8bd0, 1, push ebp ; VA=006A9BED
c3_at 0x8bd1, 3, lea eax, [byte ebp - 0x34] ; VA=006A9BEE
c3_at 0x8bd4, 5, call near 0x6a9360 ; VA=006A9BF1
c3_at 0x8bd9, 1, pop ecx ; VA=006A9BF6
c3_at 0x8bda, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9BF7
c3_at 0x8bdc, 6, jne near 0x6a9c97 ; VA=006A9BF9
c3_at 0x8be2, 3, inc dword [byte ebp - 0x14] ; VA=006A9BFF
c3_at 0x8be5, 3, lea eax, [byte ebp - 0x34] ; VA=006A9C02
c3_at 0x8be8, 1, push eax ; VA=006A9C05
c3_at 0x8be9, 3, mov ecx, dword [byte ebp - 0x28] ; VA=006A9C06
c3_at 0x8bec, 2, c3rr 0x03, ecx, ecx ; add ecx, ecx ; VA=006A9C09
c3_at 0x8bee, 3, mov edx, dword [byte ebp - 0x24] ; VA=006A9C0B
c3_at 0x8bf1, 2, c3rr 0x03, edx, edx ; add edx, edx ; VA=006A9C0E
c3_at 0x8bf3, 3, mov eax, dword [byte ebp - 0x18] ; VA=006A9C10
c3_at 0x8bf6, 5, call near 0x7d93cc ; VA=006A9C13
c3_at 0x8bfb, 5, call near 0x705944 ; VA=006A9C18
c3_at 0x8c00, 5, call near 0x705de0 ; VA=006A9C1D
c3_at 0x8c05, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9C22
c3_at 0x8c08, 5, call near 0x768dec ; VA=006A9C25
c3_at 0x8c0d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9C2A
c3_at 0x8c0f, 3, lea eax, [byte ebx + 0xc] ; VA=006A9C2C
c3_at 0x8c12, 5, mov edx, strict dword 0x6a9d44 ; VA=006A9C2F
c3_at 0x8c17, 5, call near 0x405454 ; VA=006A9C34
c3_at 0x8c1c, 3, lea eax, [byte ebx + 0x60] ; VA=006A9C39
c3_at 0x8c1f, 3, mov edx, dword [byte ebp + 8] ; VA=006A9C3C
c3_at 0x8c22, 5, call near 0x405454 ; VA=006A9C3F
c3_at 0x8c27, 3, fld dword [byte ebp - 0x34] ; VA=006A9C44
c3_at 0x8c2a, 6, fsub dword [dword 0x6a9cf4] ; VA=006A9C47
c3_at 0x8c30, 3, add esp, strict byte -4 ; VA=006A9C4D
c3_at 0x8c33, 3, fstp dword [esp] ; VA=006A9C50
c3_at 0x8c36, 1, wait ; VA=006A9C53
c3_at 0x8c37, 3, fld dword [byte ebp - 0x2c] ; VA=006A9C54
c3_at 0x8c3a, 6, fsub dword [dword 0x6a9cf4] ; VA=006A9C57
c3_at 0x8c40, 3, add esp, strict byte -4 ; VA=006A9C5D
c3_at 0x8c43, 3, fstp dword [esp] ; VA=006A9C60
c3_at 0x8c46, 1, wait ; VA=006A9C63
c3_at 0x8c47, 3, fld dword [byte ebp - 0x34] ; VA=006A9C64
c3_at 0x8c4a, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9C67
c3_at 0x8c50, 3, add esp, strict byte -4 ; VA=006A9C6D
c3_at 0x8c53, 3, fstp dword [esp] ; VA=006A9C70
c3_at 0x8c56, 1, wait ; VA=006A9C73
c3_at 0x8c57, 3, fld dword [byte ebp - 0x2c] ; VA=006A9C74
c3_at 0x8c5a, 6, fadd dword [dword 0x6a9cf4] ; VA=006A9C77
c3_at 0x8c60, 3, add esp, strict byte -4 ; VA=006A9C7D
c3_at 0x8c63, 3, fstp dword [esp] ; VA=006A9C80
c3_at 0x8c66, 1, wait ; VA=006A9C83
c3_at 0x8c67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9C84
c3_at 0x8c69, 5, call near 0x767ea4 ; VA=006A9C86
c3_at 0x8c6e, 4, mov byte [byte ebx + 0x44], strict byte 0 ; VA=006A9C8B
c3_at 0x8c72, 4, mov byte [byte ebx + 0x6d], strict byte 1 ; VA=006A9C8F
c3_at 0x8c76, 4, mov byte [byte ebx + 0x10], strict byte 1 ; VA=006A9C93
c3_at 0x8c7a, 3, lea eax, [byte ebp - 0x10] ; VA=006A9C97
c3_at 0x8c7d, 6, mov edx, dword [dword 0x6a9338] ; VA=006A9C9A
c3_at 0x8c83, 5, call near 0x406e7c ; VA=006A9CA0
c3_at 0x8c88, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9CA5
c3_at 0x8c8a, 1, pop edx ; VA=006A9CA7
c3_at 0x8c8b, 1, pop ecx ; VA=006A9CA8
c3_at 0x8c8c, 1, pop ecx ; VA=006A9CA9
c3_at 0x8c8d, 3, mov dword fs:[eax], edx ; VA=006A9CAA
c3_at 0x8c90, 5, push strict dword 0x6a9cc8 ; VA=006A9CAD
c3_at 0x8c95, 3, lea eax, [byte ebp - 0x10] ; VA=006A9CB2
c3_at 0x8c98, 6, mov edx, dword [dword 0x6a9338] ; VA=006A9CB5
c3_at 0x8c9e, 5, call near 0x406e7c ; VA=006A9CBB
c3_at 0x8ca3, 1, ret ; VA=006A9CC0
opaque 0x8ca4, 0x2a90c1, 0x13
    dd -1 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a98c2
    dd 0x6a9cf1 - 0x6a9cdc ; payload extent ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a98c2
    db 0x40, 0x45, 0x76, 0x61, 0x64, 0x65, 0x50, 0x6f, 0x72, 0x74, 0x61, 0x6c, 0x2e, 0x4c, 0x65, 0x66, 0x74, 0x2e, 0x54, 0x6f, 0x70 ; DirectLiterals[330].payload
    db 0 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a98c2
    dw C3AlignZero30 ; zero alignment before literal Single 6.0 read by Pascal 0x6a9744+403 (game-template-bodies-117-20261123)
opaque 0x8cd7, 0x2a90f4, 0x4
    dd -1 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a99ce
    dd 0x6a9d16 - 0x6a9d00 ; payload extent ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a99ce
    db 0x40, 0x45, 0x76, 0x61, 0x64, 0x65, 0x50, 0x6f, 0x72, 0x74, 0x61, 0x6c, 0x2e, 0x52, 0x69, 0x67, 0x68, 0x74, 0x2e, 0x54, 0x6f, 0x70 ; DirectLiterals[331].payload
    db 0 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a99ce
    db C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9ada (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9ada
    dd 0x6a9d38 - 0x6a9d20 ; payload extent ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9ada
    db 0x40, 0x45, 0x76, 0x61, 0x64, 0x65, 0x50, 0x6f, 0x72, 0x74, 0x61, 0x6c, 0x2e, 0x4c, 0x65, 0x66, 0x74, 0x2e, 0x42, 0x6f, 0x74, 0x74, 0x6f, 0x6d ; DirectLiterals[332].payload
    db 0 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9ada
    dw C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9c34 (typed-static-string-layout-20261126)
    db C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9c34 (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9c34
    dd 0x6a9d5d - 0x6a9d44 ; payload extent ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9c34
    db 0x40, 0x45, 0x76, 0x61, 0x64, 0x65, 0x50, 0x6f, 0x72, 0x74, 0x61, 0x6c, 0x2e, 0x52, 0x69, 0x67, 0x68, 0x74, 0x2e, 0x42, 0x6f, 0x74, 0x74, 0x6f, 0x6d ; DirectLiterals[333].payload
    db 0 ; AnsiString passed to system.@LStrAsg by 0x6a9744 at 0x6a9c34
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006A9744 before CountOfAIRegions
c3_at 0x8d43, 5, call near 0x705944 ; VA=006A9D60
c3_at 0x8d48, 5, call near 0x705de0 ; VA=006A9D65
c3_at 0x8d4d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9D6A
c3_at 0x8d4f, 2, je short 0x6a9d81 ; VA=006A9D6C
c3_at 0x8d51, 5, call near 0x705944 ; VA=006A9D6E
c3_at 0x8d56, 5, call near 0x705de0 ; VA=006A9D73
c3_at 0x8d5b, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9D78
c3_at 0x8d5e, 5, call near 0x425ddc ; VA=006A9D7B
c3_at 0x8d63, 1, ret ; VA=006A9D80
c3_at 0x8d64, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9D81
c3_at 0x8d66, 1, ret ; VA=006A9D83
c3_at 0x8d67, 1, push ebp ; VA=006A9D84
c3_at 0x8d68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9D85
c3_at 0x8d6a, 1, push ebx ; VA=006A9D87
c3_at 0x8d6b, 1, push esi ; VA=006A9D88
c3_at 0x8d6c, 3, mov esi, dword [byte ebp + 8] ; VA=006A9D89
c3_at 0x8d6f, 5, call near 0x705944 ; VA=006A9D8C
c3_at 0x8d74, 5, call near 0x705de0 ; VA=006A9D91
c3_at 0x8d79, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9D96
c3_at 0x8d7b, 2, je short 0x6a9db3 ; VA=006A9D98
c3_at 0x8d7d, 5, call near 0x705944 ; VA=006A9D9A
c3_at 0x8d82, 5, call near 0x705de0 ; VA=006A9D9F
c3_at 0x8d87, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9DA4
c3_at 0x8d8a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006A9DA7
c3_at 0x8d8d, 5, call near 0x768d30 ; VA=006A9DAA
c3_at 0x8d92, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9DAF
c3_at 0x8d94, 2, jmp short 0x6a9db5 ; VA=006A9DB1
c3_at 0x8d96, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9DB3
c3_at 0x8d98, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006A9DB5
c3_at 0x8d9a, 2, je short 0x6a9dc5 ; VA=006A9DB7
c3_at 0x8d9c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A9DB9
c3_at 0x8d9e, 3, mov edx, dword [byte ebx + 0xc] ; VA=006A9DBB
c3_at 0x8da1, 5, call near 0x405454 ; VA=006A9DBE
c3_at 0x8da6, 2, jmp short 0x6a9dcc ; VA=006A9DC3
c3_at 0x8da8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A9DC5
c3_at 0x8daa, 5, call near 0x405400 ; VA=006A9DC7
c3_at 0x8daf, 1, pop esi ; VA=006A9DCC
c3_at 0x8db0, 1, pop ebx ; VA=006A9DCD
c3_at 0x8db1, 1, pop ebp ; VA=006A9DCE
c3_at 0x8db2, 3, ret 8 ; VA=006A9DCF
opaque 0x8db5, 0x2a91d2, 0x2
c3_at 0x8db7, 1, push ebp ; VA=006A9DD4
c3_at 0x8db8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9DD5
c3_at 0x8dba, 5, call near 0x705944 ; VA=006A9DD7
c3_at 0x8dbf, 5, call near 0x705de0 ; VA=006A9DDC
c3_at 0x8dc4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9DE1
c3_at 0x8dc6, 2, je short 0x6a9dfc ; VA=006A9DE3
c3_at 0x8dc8, 5, call near 0x705944 ; VA=006A9DE5
c3_at 0x8dcd, 5, call near 0x705de0 ; VA=006A9DEA
c3_at 0x8dd2, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9DEF
c3_at 0x8dd5, 3, mov edx, dword [byte ebp + 8] ; VA=006A9DF2
c3_at 0x8dd8, 5, call near 0x768e04 ; VA=006A9DF5
c3_at 0x8ddd, 2, jmp short 0x6a9dfe ; VA=006A9DFA
c3_at 0x8ddf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9DFC
c3_at 0x8de1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9DFE
c3_at 0x8de3, 2, je short 0x6a9e07 ; VA=006A9E00
c3_at 0x8de5, 3, mov al, byte [byte eax + 0x10] ; VA=006A9E02
c3_at 0x8de8, 2, jmp short 0x6a9e09 ; VA=006A9E05
c3_at 0x8dea, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9E07
c3_at 0x8dec, 1, pop ebp ; VA=006A9E09
c3_at 0x8ded, 3, ret 4 ; VA=006A9E0A
opaque 0x8df0, 0x2a920d, 0x3
c3_at 0x8df3, 1, push ebp ; VA=006A9E10
c3_at 0x8df4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9E11
c3_at 0x8df6, 5, call near 0x705944 ; VA=006A9E13
c3_at 0x8dfb, 5, call near 0x705de0 ; VA=006A9E18
c3_at 0x8e00, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9E1D
c3_at 0x8e02, 2, je short 0x6a9e38 ; VA=006A9E1F
c3_at 0x8e04, 5, call near 0x705944 ; VA=006A9E21
c3_at 0x8e09, 5, call near 0x705de0 ; VA=006A9E26
c3_at 0x8e0e, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9E2B
c3_at 0x8e11, 3, mov edx, dword [byte ebp + 8] ; VA=006A9E2E
c3_at 0x8e14, 5, call near 0x768e04 ; VA=006A9E31
c3_at 0x8e19, 2, jmp short 0x6a9e3a ; VA=006A9E36
c3_at 0x8e1b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9E38
c3_at 0x8e1d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9E3A
c3_at 0x8e1f, 2, je short 0x6a9e44 ; VA=006A9E3C
c3_at 0x8e21, 3, mov dl, byte [byte ebp + 0xc] ; VA=006A9E3E
c3_at 0x8e24, 3, mov byte [byte eax + 0x10], dl ; VA=006A9E41
c3_at 0x8e27, 1, pop ebp ; VA=006A9E44
c3_at 0x8e28, 3, ret 8 ; VA=006A9E45
c3_at 0x8e2b, 1, push ebp ; VA=006A9E48
c3_at 0x8e2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9E49
c3_at 0x8e2e, 5, call near 0x705944 ; VA=006A9E4B
c3_at 0x8e33, 5, call near 0x705de0 ; VA=006A9E50
c3_at 0x8e38, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9E55
c3_at 0x8e3a, 2, je short 0x6a9e70 ; VA=006A9E57
c3_at 0x8e3c, 5, call near 0x705944 ; VA=006A9E59
c3_at 0x8e41, 5, call near 0x705de0 ; VA=006A9E5E
c3_at 0x8e46, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9E63
c3_at 0x8e49, 3, mov edx, dword [byte ebp + 8] ; VA=006A9E66
c3_at 0x8e4c, 5, call near 0x768e04 ; VA=006A9E69
c3_at 0x8e51, 2, jmp short 0x6a9e72 ; VA=006A9E6E
c3_at 0x8e53, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9E70
c3_at 0x8e55, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9E72
c3_at 0x8e57, 2, je short 0x6a9e7d ; VA=006A9E74
c3_at 0x8e59, 5, call near 0x767ff0 ; VA=006A9E76
c3_at 0x8e5e, 2, jmp short 0x6a9e7f ; VA=006A9E7B
c3_at 0x8e60, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9E7D
c3_at 0x8e62, 1, pop ebp ; VA=006A9E7F
c3_at 0x8e63, 3, ret 4 ; VA=006A9E80
opaque 0x8e66, 0x2a9283, 0x1
c3_at 0x8e67, 1, push ebp ; VA=006A9E84
c3_at 0x8e68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9E85
c3_at 0x8e6a, 1, push ebx ; VA=006A9E87
c3_at 0x8e6b, 1, push esi ; VA=006A9E88
c3_at 0x8e6c, 3, mov esi, dword [byte ebp + 8] ; VA=006A9E89
c3_at 0x8e6f, 5, call near 0x705944 ; VA=006A9E8C
c3_at 0x8e74, 5, call near 0x705de0 ; VA=006A9E91
c3_at 0x8e79, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9E96
c3_at 0x8e7b, 2, je short 0x6a9eb1 ; VA=006A9E98
c3_at 0x8e7d, 5, call near 0x705944 ; VA=006A9E9A
c3_at 0x8e82, 5, call near 0x705de0 ; VA=006A9E9F
c3_at 0x8e87, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9EA4
c3_at 0x8e8a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006A9EA7
c3_at 0x8e8d, 5, call near 0x768e04 ; VA=006A9EAA
c3_at 0x8e92, 2, jmp short 0x6a9eb3 ; VA=006A9EAF
c3_at 0x8e94, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9EB1
c3_at 0x8e96, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9EB3
c3_at 0x8e98, 2, je short 0x6a9ec3 ; VA=006A9EB5
c3_at 0x8e9a, 3, mov edx, dword [byte ebp + 0x10] ; VA=006A9EB7
c3_at 0x8e9d, 5, call near 0x766ce0 ; VA=006A9EBA
c3_at 0x8ea2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9EBF
c3_at 0x8ea4, 2, jmp short 0x6a9ec5 ; VA=006A9EC1
c3_at 0x8ea6, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9EC3
c3_at 0x8ea8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006A9EC5
c3_at 0x8eaa, 2, je short 0x6a9ed4 ; VA=006A9EC7
c3_at 0x8eac, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A9EC9
c3_at 0x8eae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9ECB
c3_at 0x8eb0, 5, call near 0x7c7e58 ; VA=006A9ECD
c3_at 0x8eb5, 2, jmp short 0x6a9edb ; VA=006A9ED2
c3_at 0x8eb7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A9ED4
c3_at 0x8eb9, 5, call near 0x405400 ; VA=006A9ED6
c3_at 0x8ebe, 1, pop esi ; VA=006A9EDB
c3_at 0x8ebf, 1, pop ebx ; VA=006A9EDC
c3_at 0x8ec0, 1, pop ebp ; VA=006A9EDD
c3_at 0x8ec1, 3, ret 0xc ; VA=006A9EDE
opaque 0x8ec4, 0x2a92e1, 0x3
c3_at 0x8ec7, 1, push ebp ; VA=006A9EE4
c3_at 0x8ec8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9EE5
c3_at 0x8eca, 1, push ebx ; VA=006A9EE7
c3_at 0x8ecb, 1, push esi ; VA=006A9EE8
c3_at 0x8ecc, 3, mov esi, dword [byte ebp + 8] ; VA=006A9EE9
c3_at 0x8ecf, 5, call near 0x705944 ; VA=006A9EEC
c3_at 0x8ed4, 5, call near 0x705de0 ; VA=006A9EF1
c3_at 0x8ed9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9EF6
c3_at 0x8edb, 2, je short 0x6a9f11 ; VA=006A9EF8
c3_at 0x8edd, 5, call near 0x705944 ; VA=006A9EFA
c3_at 0x8ee2, 5, call near 0x705de0 ; VA=006A9EFF
c3_at 0x8ee7, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9F04
c3_at 0x8eea, 3, mov edx, dword [byte ebp + 0xc] ; VA=006A9F07
c3_at 0x8eed, 5, call near 0x768e04 ; VA=006A9F0A
c3_at 0x8ef2, 2, jmp short 0x6a9f13 ; VA=006A9F0F
c3_at 0x8ef4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9F11
c3_at 0x8ef6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9F13
c3_at 0x8ef8, 2, je short 0x6a9f23 ; VA=006A9F15
c3_at 0x8efa, 3, mov edx, dword [byte ebp + 0x10] ; VA=006A9F17
c3_at 0x8efd, 5, call near 0x766ce0 ; VA=006A9F1A
c3_at 0x8f02, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9F1F
c3_at 0x8f04, 2, jmp short 0x6a9f25 ; VA=006A9F21
c3_at 0x8f06, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9F23
c3_at 0x8f08, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006A9F25
c3_at 0x8f0a, 2, je short 0x6a9f34 ; VA=006A9F27
c3_at 0x8f0c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006A9F29
c3_at 0x8f0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9F2B
c3_at 0x8f10, 5, call near 0x7c7d48 ; VA=006A9F2D
c3_at 0x8f15, 2, jmp short 0x6a9f3b ; VA=006A9F32
c3_at 0x8f17, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006A9F34
c3_at 0x8f19, 5, call near 0x405400 ; VA=006A9F36
c3_at 0x8f1e, 1, pop esi ; VA=006A9F3B
c3_at 0x8f1f, 1, pop ebx ; VA=006A9F3C
c3_at 0x8f20, 1, pop ebp ; VA=006A9F3D
c3_at 0x8f21, 3, ret 0xc ; VA=006A9F3E
opaque 0x8f24, 0x2a9341, 0x3
c3_at 0x8f27, 1, push ebp ; VA=006A9F44
c3_at 0x8f28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9F45
c3_at 0x8f2a, 1, push ebx ; VA=006A9F47
c3_at 0x8f2b, 5, call near 0x705944 ; VA=006A9F48
c3_at 0x8f30, 5, call near 0x705de0 ; VA=006A9F4D
c3_at 0x8f35, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9F52
c3_at 0x8f37, 2, je short 0x6a9f6f ; VA=006A9F54
c3_at 0x8f39, 5, call near 0x705944 ; VA=006A9F56
c3_at 0x8f3e, 5, call near 0x705de0 ; VA=006A9F5B
c3_at 0x8f43, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9F60
c3_at 0x8f46, 3, mov edx, dword [byte ebp + 8] ; VA=006A9F63
c3_at 0x8f49, 5, call near 0x768e04 ; VA=006A9F66
c3_at 0x8f4e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006A9F6B
c3_at 0x8f50, 2, jmp short 0x6a9f71 ; VA=006A9F6D
c3_at 0x8f52, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006A9F6F
c3_at 0x8f54, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006A9F71
c3_at 0x8f56, 2, je short 0x6a9f89 ; VA=006A9F73
c3_at 0x8f58, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006A9F75
c3_at 0x8f5a, 2, mov dl, strict byte 1 ; VA=006A9F77
c3_at 0x8f5c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9F79
c3_at 0x8f5e, 5, call near 0x768824 ; VA=006A9F7B
c3_at 0x8f63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006A9F80
c3_at 0x8f65, 5, call near 0x767ff0 ; VA=006A9F82
c3_at 0x8f6a, 2, jmp short 0x6a9f8b ; VA=006A9F87
c3_at 0x8f6c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9F89
c3_at 0x8f6e, 1, pop ebx ; VA=006A9F8B
c3_at 0x8f6f, 1, pop ebp ; VA=006A9F8C
c3_at 0x8f70, 3, ret 4 ; VA=006A9F8D
c3_at 0x8f73, 1, push ebp ; VA=006A9F90
c3_at 0x8f74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9F91
c3_at 0x8f76, 5, call near 0x705944 ; VA=006A9F93
c3_at 0x8f7b, 5, call near 0x705de0 ; VA=006A9F98
c3_at 0x8f80, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9F9D
c3_at 0x8f82, 2, je short 0x6a9fb8 ; VA=006A9F9F
c3_at 0x8f84, 5, call near 0x705944 ; VA=006A9FA1
c3_at 0x8f89, 5, call near 0x705de0 ; VA=006A9FA6
c3_at 0x8f8e, 3, mov eax, dword [byte eax + 0x34] ; VA=006A9FAB
c3_at 0x8f91, 3, mov edx, dword [byte ebp + 8] ; VA=006A9FAE
c3_at 0x8f94, 5, call near 0x768e04 ; VA=006A9FB1
c3_at 0x8f99, 2, jmp short 0x6a9fba ; VA=006A9FB6
c3_at 0x8f9b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006A9FB8
c3_at 0x8f9d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006A9FBA
c3_at 0x8f9f, 2, je short 0x6a9fc3 ; VA=006A9FBC
c3_at 0x8fa1, 5, call near 0x767fdc ; VA=006A9FBE
c3_at 0x8fa6, 1, pop ebp ; VA=006A9FC3
c3_at 0x8fa7, 3, ret 4 ; VA=006A9FC4
opaque 0x8faa, 0x2a93c7, 0x1
c3_at 0x8fab, 1, push ebp ; VA=006A9FC8
c3_at 0x8fac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006A9FC9
c3_at 0x8fae, 3, add esp, strict byte -0x20 ; VA=006A9FCB
c3_at 0x8fb1, 3, mov eax, dword [byte ebp + 8] ; VA=006A9FCE
c3_at 0x8fb4, 3, mov dword [byte ebp - 0x14], eax ; VA=006A9FD1
c3_at 0x8fb7, 3, mov eax, dword [byte ebp + 0xc] ; VA=006A9FD4
c3_at 0x8fba, 3, mov dword [byte ebp - 0x10], eax ; VA=006A9FD7
c3_at 0x8fbd, 3, mov eax, dword [byte ebp + 0x10] ; VA=006A9FDA
c3_at 0x8fc0, 3, mov dword [byte ebp - 0xc], eax ; VA=006A9FDD
c3_at 0x8fc3, 3, mov eax, dword [byte ebp + 0x14] ; VA=006A9FE0
c3_at 0x8fc6, 3, mov dword [byte ebp - 0x20], eax ; VA=006A9FE3
c3_at 0x8fc9, 3, mov eax, dword [byte ebp + 0x18] ; VA=006A9FE6
c3_at 0x8fcc, 3, mov dword [byte ebp - 0x1c], eax ; VA=006A9FE9
c3_at 0x8fcf, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006A9FEC
c3_at 0x8fd2, 3, mov dword [byte ebp - 0x18], eax ; VA=006A9FEF
c3_at 0x8fd5, 3, push dword [byte ebp + 0x20] ; VA=006A9FF2
c3_at 0x8fd8, 3, lea edx, [byte ebp - 0x20] ; VA=006A9FF5
c3_at 0x8fdb, 3, lea eax, [byte ebp - 0x14] ; VA=006A9FF8
c3_at 0x8fde, 5, call near 0x847314 ; VA=006A9FFB
c3_at 0x8fe3, 3, fstp dword [byte ebp - 8] ; VA=006AA000
c3_at 0x8fe6, 1, wait ; VA=006AA003
c3_at 0x8fe7, 3, mov eax, dword [byte ebp - 8] ; VA=006AA004
c3_at 0x8fea, 3, mov dword [byte ebp - 4], eax ; VA=006AA007
c3_at 0x8fed, 3, fld dword [byte ebp - 4] ; VA=006AA00A
c3_at 0x8ff0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AA00D
c3_at 0x8ff2, 1, pop ebp ; VA=006AA00F
c3_at 0x8ff3, 3, ret 0x1c ; VA=006AA010
opaque 0x8ff6, 0x2a9413, 0x1
c3_at 0x8ff7, 1, push ebp ; VA=006AA014
c3_at 0x8ff8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA015
c3_at 0x8ffa, 5, call near 0x705944 ; VA=006AA017
c3_at 0x8fff, 5, call near 0x705de0 ; VA=006AA01C
c3_at 0x9004, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA021
c3_at 0x9006, 2, je short 0x6aa03c ; VA=006AA023
c3_at 0x9008, 5, call near 0x705944 ; VA=006AA025
c3_at 0x900d, 5, call near 0x705de0 ; VA=006AA02A
c3_at 0x9012, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA02F
c3_at 0x9015, 3, mov edx, dword [byte ebp + 8] ; VA=006AA032
c3_at 0x9018, 5, call near 0x768e04 ; VA=006AA035
c3_at 0x901d, 2, jmp short 0x6aa03e ; VA=006AA03A
c3_at 0x901f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA03C
c3_at 0x9021, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA03E
c3_at 0x9023, 2, je short 0x6aa049 ; VA=006AA040
c3_at 0x9025, 5, call near 0x7680cc ; VA=006AA042
c3_at 0x902a, 2, jmp short 0x6aa04b ; VA=006AA047
c3_at 0x902c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA049
c3_at 0x902e, 1, pop ebp ; VA=006AA04B
c3_at 0x902f, 3, ret 4 ; VA=006AA04C
opaque 0x9032, 0x2a944f, 0x1
c3_at 0x9033, 1, push ebp ; VA=006AA050
c3_at 0x9034, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA051
c3_at 0x9036, 1, push ebx ; VA=006AA053
c3_at 0x9037, 1, push esi ; VA=006AA054
c3_at 0x9038, 3, mov esi, dword [byte ebp + 8] ; VA=006AA055
c3_at 0x903b, 5, call near 0x705944 ; VA=006AA058
c3_at 0x9040, 5, call near 0x705de0 ; VA=006AA05D
c3_at 0x9045, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA062
c3_at 0x9047, 2, je short 0x6aa07d ; VA=006AA064
c3_at 0x9049, 5, call near 0x705944 ; VA=006AA066
c3_at 0x904e, 5, call near 0x705de0 ; VA=006AA06B
c3_at 0x9053, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA070
c3_at 0x9056, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA073
c3_at 0x9059, 5, call near 0x768e04 ; VA=006AA076
c3_at 0x905e, 2, jmp short 0x6aa07f ; VA=006AA07B
c3_at 0x9060, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA07D
c3_at 0x9062, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA07F
c3_at 0x9064, 2, je short 0x6aa08f ; VA=006AA081
c3_at 0x9066, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AA083
c3_at 0x9069, 5, call near 0x766cfc ; VA=006AA086
c3_at 0x906e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA08B
c3_at 0x9070, 2, jmp short 0x6aa091 ; VA=006AA08D
c3_at 0x9072, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA08F
c3_at 0x9074, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA091
c3_at 0x9076, 2, je short 0x6aa0a0 ; VA=006AA093
c3_at 0x9078, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AA095
c3_at 0x907a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA097
c3_at 0x907c, 5, call near 0x7b04a4 ; VA=006AA099
c3_at 0x9081, 2, jmp short 0x6aa0a7 ; VA=006AA09E
c3_at 0x9083, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA0A0
c3_at 0x9085, 5, call near 0x405400 ; VA=006AA0A2
c3_at 0x908a, 1, pop esi ; VA=006AA0A7
c3_at 0x908b, 1, pop ebx ; VA=006AA0A8
c3_at 0x908c, 1, pop ebp ; VA=006AA0A9
c3_at 0x908d, 3, ret 0xc ; VA=006AA0AA
opaque 0x9090, 0x2a94ad, 0x3
c3_at 0x9093, 1, push ebp ; VA=006AA0B0
c3_at 0x9094, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA0B1
c3_at 0x9096, 1, push ebx ; VA=006AA0B3
c3_at 0x9097, 1, push esi ; VA=006AA0B4
c3_at 0x9098, 3, mov esi, dword [byte ebp + 8] ; VA=006AA0B5
c3_at 0x909b, 5, call near 0x705944 ; VA=006AA0B8
c3_at 0x90a0, 5, call near 0x705de0 ; VA=006AA0BD
c3_at 0x90a5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA0C2
c3_at 0x90a7, 2, je short 0x6aa0dd ; VA=006AA0C4
c3_at 0x90a9, 5, call near 0x705944 ; VA=006AA0C6
c3_at 0x90ae, 5, call near 0x705de0 ; VA=006AA0CB
c3_at 0x90b3, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA0D0
c3_at 0x90b6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA0D3
c3_at 0x90b9, 5, call near 0x768e04 ; VA=006AA0D6
c3_at 0x90be, 2, jmp short 0x6aa0df ; VA=006AA0DB
c3_at 0x90c0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA0DD
c3_at 0x90c2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA0DF
c3_at 0x90c4, 2, je short 0x6aa0ef ; VA=006AA0E1
c3_at 0x90c6, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AA0E3
c3_at 0x90c9, 5, call near 0x766cfc ; VA=006AA0E6
c3_at 0x90ce, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA0EB
c3_at 0x90d0, 2, jmp short 0x6aa0f1 ; VA=006AA0ED
c3_at 0x90d2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA0EF
c3_at 0x90d4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA0F1
c3_at 0x90d6, 2, je short 0x6aa101 ; VA=006AA0F3
c3_at 0x90d8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA0F5
c3_at 0x90da, 3, mov edx, dword [byte ebx + 0xc] ; VA=006AA0F7
c3_at 0x90dd, 5, call near 0x405454 ; VA=006AA0FA
c3_at 0x90e2, 2, jmp short 0x6aa108 ; VA=006AA0FF
c3_at 0x90e4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA101
c3_at 0x90e6, 5, call near 0x405400 ; VA=006AA103
c3_at 0x90eb, 1, pop esi ; VA=006AA108
c3_at 0x90ec, 1, pop ebx ; VA=006AA109
c3_at 0x90ed, 1, pop ebp ; VA=006AA10A
c3_at 0x90ee, 3, ret 0xc ; VA=006AA10B
opaque 0x90f1, 0x2a950e, 0x2
c3_at 0x90f3, 1, push ebp ; VA=006AA110
c3_at 0x90f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA111
c3_at 0x90f6, 5, call near 0x705944 ; VA=006AA113
c3_at 0x90fb, 5, call near 0x705de0 ; VA=006AA118
c3_at 0x9100, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA11D
c3_at 0x9102, 2, je short 0x6aa138 ; VA=006AA11F
c3_at 0x9104, 5, call near 0x705944 ; VA=006AA121
c3_at 0x9109, 5, call near 0x705de0 ; VA=006AA126
c3_at 0x910e, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA12B
c3_at 0x9111, 3, mov edx, dword [byte ebp + 8] ; VA=006AA12E
c3_at 0x9114, 5, call near 0x768e04 ; VA=006AA131
c3_at 0x9119, 2, jmp short 0x6aa13a ; VA=006AA136
c3_at 0x911b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA138
c3_at 0x911d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA13A
c3_at 0x911f, 2, je short 0x6aa148 ; VA=006AA13C
c3_at 0x9121, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA13E
c3_at 0x9124, 5, call near 0x766cfc ; VA=006AA141
c3_at 0x9129, 2, jmp short 0x6aa14a ; VA=006AA146
c3_at 0x912b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA148
c3_at 0x912d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA14A
c3_at 0x912f, 2, je short 0x6aa155 ; VA=006AA14C
c3_at 0x9131, 5, call near 0x7b03c0 ; VA=006AA14E
c3_at 0x9136, 2, jmp short 0x6aa157 ; VA=006AA153
c3_at 0x9138, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA155
c3_at 0x913a, 1, pop ebp ; VA=006AA157
c3_at 0x913b, 3, ret 8 ; VA=006AA158
opaque 0x913e, 0x2a955b, 0x1
c3_at 0x913f, 1, push ebp ; VA=006AA15C
c3_at 0x9140, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA15D
c3_at 0x9142, 5, call near 0x705944 ; VA=006AA15F
c3_at 0x9147, 5, call near 0x705de0 ; VA=006AA164
c3_at 0x914c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA169
c3_at 0x914e, 2, je short 0x6aa184 ; VA=006AA16B
c3_at 0x9150, 5, call near 0x705944 ; VA=006AA16D
c3_at 0x9155, 5, call near 0x705de0 ; VA=006AA172
c3_at 0x915a, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA177
c3_at 0x915d, 3, mov edx, dword [byte ebp + 8] ; VA=006AA17A
c3_at 0x9160, 5, call near 0x768e04 ; VA=006AA17D
c3_at 0x9165, 2, jmp short 0x6aa186 ; VA=006AA182
c3_at 0x9167, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA184
c3_at 0x9169, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA186
c3_at 0x916b, 2, je short 0x6aa194 ; VA=006AA188
c3_at 0x916d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA18A
c3_at 0x9170, 5, call near 0x768ab4 ; VA=006AA18D
c3_at 0x9175, 2, jmp short 0x6aa196 ; VA=006AA192
c3_at 0x9177, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA194
c3_at 0x9179, 1, pop ebp ; VA=006AA196
c3_at 0x917a, 3, ret 8 ; VA=006AA197
opaque 0x917d, 0x2a959a, 0x2
c3_at 0x917f, 1, push ebp ; VA=006AA19C
c3_at 0x9180, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA19D
c3_at 0x9182, 5, call near 0x705944 ; VA=006AA19F
c3_at 0x9187, 5, call near 0x705de0 ; VA=006AA1A4
c3_at 0x918c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA1A9
c3_at 0x918e, 2, je short 0x6aa1c4 ; VA=006AA1AB
c3_at 0x9190, 5, call near 0x705944 ; VA=006AA1AD
c3_at 0x9195, 5, call near 0x705de0 ; VA=006AA1B2
c3_at 0x919a, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA1B7
c3_at 0x919d, 3, mov edx, dword [byte ebp + 8] ; VA=006AA1BA
c3_at 0x91a0, 5, call near 0x768e04 ; VA=006AA1BD
c3_at 0x91a5, 2, jmp short 0x6aa1c6 ; VA=006AA1C2
c3_at 0x91a7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA1C4
c3_at 0x91a9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA1C6
c3_at 0x91ab, 2, je short 0x6aa1d7 ; VA=006AA1C8
c3_at 0x91ad, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006AA1CA
c3_at 0x91b0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA1CD
c3_at 0x91b3, 5, call near 0x768acc ; VA=006AA1D0
c3_at 0x91b8, 2, jmp short 0x6aa1d9 ; VA=006AA1D5
c3_at 0x91ba, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA1D7
c3_at 0x91bc, 1, pop ebp ; VA=006AA1D9
c3_at 0x91bd, 3, ret 0xc ; VA=006AA1DA
opaque 0x91c0, 0x2a95dd, 0x3
c3_at 0x91c3, 1, push ebp ; VA=006AA1E0
c3_at 0x91c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA1E1
c3_at 0x91c6, 5, call near 0x705944 ; VA=006AA1E3
c3_at 0x91cb, 5, call near 0x705de0 ; VA=006AA1E8
c3_at 0x91d0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA1ED
c3_at 0x91d2, 2, je short 0x6aa208 ; VA=006AA1EF
c3_at 0x91d4, 5, call near 0x705944 ; VA=006AA1F1
c3_at 0x91d9, 5, call near 0x705de0 ; VA=006AA1F6
c3_at 0x91de, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA1FB
c3_at 0x91e1, 3, mov edx, dword [byte ebp + 8] ; VA=006AA1FE
c3_at 0x91e4, 5, call near 0x768e04 ; VA=006AA201
c3_at 0x91e9, 2, jmp short 0x6aa20a ; VA=006AA206
c3_at 0x91eb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA208
c3_at 0x91ed, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA20A
c3_at 0x91ef, 2, je short 0x6aa21b ; VA=006AA20C
c3_at 0x91f1, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006AA20E
c3_at 0x91f4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA211
c3_at 0x91f7, 5, call near 0x768b18 ; VA=006AA214
c3_at 0x91fc, 2, jmp short 0x6aa21e ; VA=006AA219
c3_at 0x91fe, 3, or eax, strict byte 0xffffffff ; VA=006AA21B
c3_at 0x9201, 1, pop ebp ; VA=006AA21E
c3_at 0x9202, 3, ret 0xc ; VA=006AA21F
opaque 0x9205, 0x2a9622, 0x2
c3_at 0x9207, 1, push ebp ; VA=006AA224
c3_at 0x9208, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA225
c3_at 0x920a, 5, call near 0x705944 ; VA=006AA227
c3_at 0x920f, 5, call near 0x705de0 ; VA=006AA22C
c3_at 0x9214, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA231
c3_at 0x9216, 2, je short 0x6aa24c ; VA=006AA233
c3_at 0x9218, 5, call near 0x705944 ; VA=006AA235
c3_at 0x921d, 5, call near 0x705de0 ; VA=006AA23A
c3_at 0x9222, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA23F
c3_at 0x9225, 3, mov edx, dword [byte ebp + 8] ; VA=006AA242
c3_at 0x9228, 5, call near 0x768e04 ; VA=006AA245
c3_at 0x922d, 2, jmp short 0x6aa24e ; VA=006AA24A
c3_at 0x922f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA24C
c3_at 0x9231, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA24E
c3_at 0x9233, 2, je short 0x6aa25c ; VA=006AA250
c3_at 0x9235, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA252
c3_at 0x9238, 5, call near 0x768c08 ; VA=006AA255
c3_at 0x923d, 2, jmp short 0x6aa25e ; VA=006AA25A
c3_at 0x923f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA25C
c3_at 0x9241, 1, pop ebp ; VA=006AA25E
c3_at 0x9242, 3, ret 8 ; VA=006AA25F
opaque 0x9245, 0x2a9662, 0x2
c3_at 0x9247, 1, push ebp ; VA=006AA264
c3_at 0x9248, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA265
c3_at 0x924a, 5, call near 0x705944 ; VA=006AA267
c3_at 0x924f, 5, call near 0x705de0 ; VA=006AA26C
c3_at 0x9254, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA271
c3_at 0x9256, 2, je short 0x6aa28c ; VA=006AA273
c3_at 0x9258, 5, call near 0x705944 ; VA=006AA275
c3_at 0x925d, 5, call near 0x705de0 ; VA=006AA27A
c3_at 0x9262, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA27F
c3_at 0x9265, 3, mov edx, dword [byte ebp + 8] ; VA=006AA282
c3_at 0x9268, 5, call near 0x768e04 ; VA=006AA285
c3_at 0x926d, 2, jmp short 0x6aa28e ; VA=006AA28A
c3_at 0x926f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA28C
c3_at 0x9271, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA28E
c3_at 0x9273, 2, je short 0x6aa29f ; VA=006AA290
c3_at 0x9275, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006AA292
c3_at 0x9278, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA295
c3_at 0x927b, 5, call near 0x768c20 ; VA=006AA298
c3_at 0x9280, 2, jmp short 0x6aa2a1 ; VA=006AA29D
c3_at 0x9282, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA29F
c3_at 0x9284, 1, pop ebp ; VA=006AA2A1
c3_at 0x9285, 3, ret 0xc ; VA=006AA2A2
opaque 0x9288, 0x2a96a5, 0x3
c3_at 0x928b, 1, push ebp ; VA=006AA2A8
c3_at 0x928c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA2A9
c3_at 0x928e, 5, call near 0x705944 ; VA=006AA2AB
c3_at 0x9293, 5, call near 0x705de0 ; VA=006AA2B0
c3_at 0x9298, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA2B5
c3_at 0x929a, 2, je short 0x6aa2d0 ; VA=006AA2B7
c3_at 0x929c, 5, call near 0x705944 ; VA=006AA2B9
c3_at 0x92a1, 5, call near 0x705de0 ; VA=006AA2BE
c3_at 0x92a6, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA2C3
c3_at 0x92a9, 3, mov edx, dword [byte ebp + 8] ; VA=006AA2C6
c3_at 0x92ac, 5, call near 0x768e04 ; VA=006AA2C9
c3_at 0x92b1, 2, jmp short 0x6aa2d2 ; VA=006AA2CE
c3_at 0x92b3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA2D0
c3_at 0x92b5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA2D2
c3_at 0x92b7, 2, je short 0x6aa2e3 ; VA=006AA2D4
c3_at 0x92b9, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006AA2D6
c3_at 0x92bc, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA2D9
c3_at 0x92bf, 5, call near 0x768c6c ; VA=006AA2DC
c3_at 0x92c4, 2, jmp short 0x6aa2e6 ; VA=006AA2E1
c3_at 0x92c6, 3, or eax, strict byte 0xffffffff ; VA=006AA2E3
c3_at 0x92c9, 1, pop ebp ; VA=006AA2E6
c3_at 0x92ca, 3, ret 0xc ; VA=006AA2E7
opaque 0x92cd, 0x2a96ea, 0x2
c3_at 0x92cf, 1, push ebp ; VA=006AA2EC
c3_at 0x92d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA2ED
c3_at 0x92d2, 1, push ebx ; VA=006AA2EF
c3_at 0x92d3, 1, push esi ; VA=006AA2F0
c3_at 0x92d4, 3, mov esi, dword [byte ebp + 8] ; VA=006AA2F1
c3_at 0x92d7, 5, call near 0x705944 ; VA=006AA2F4
c3_at 0x92dc, 5, call near 0x705de0 ; VA=006AA2F9
c3_at 0x92e1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA2FE
c3_at 0x92e3, 2, je short 0x6aa31b ; VA=006AA300
c3_at 0x92e5, 5, call near 0x705944 ; VA=006AA302
c3_at 0x92ea, 5, call near 0x705de0 ; VA=006AA307
c3_at 0x92ef, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA30C
c3_at 0x92f2, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA30F
c3_at 0x92f5, 5, call near 0x768e04 ; VA=006AA312
c3_at 0x92fa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA317
c3_at 0x92fc, 2, jmp short 0x6aa31d ; VA=006AA319
c3_at 0x92fe, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA31B
c3_at 0x9300, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA31D
c3_at 0x9302, 2, je short 0x6aa32d ; VA=006AA31F
c3_at 0x9304, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA321
c3_at 0x9306, 3, mov edx, dword [byte ebx + 0x60] ; VA=006AA323
c3_at 0x9309, 5, call near 0x405454 ; VA=006AA326
c3_at 0x930e, 2, jmp short 0x6aa334 ; VA=006AA32B
c3_at 0x9310, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA32D
c3_at 0x9312, 5, call near 0x405400 ; VA=006AA32F
c3_at 0x9317, 1, pop esi ; VA=006AA334
c3_at 0x9318, 1, pop ebx ; VA=006AA335
c3_at 0x9319, 1, pop ebp ; VA=006AA336
c3_at 0x931a, 3, ret 8 ; VA=006AA337
opaque 0x931d, 0x2a973a, 0x2
c3_at 0x931f, 1, push ebp ; VA=006AA33C
c3_at 0x9320, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA33D
c3_at 0x9322, 1, push ebx ; VA=006AA33F
c3_at 0x9323, 1, push esi ; VA=006AA340
c3_at 0x9324, 1, push edi ; VA=006AA341
c3_at 0x9325, 3, mov edi, dword [byte ebp + 0x14] ; VA=006AA342
c3_at 0x9328, 3, mov esi, dword [byte ebp + 0x10] ; VA=006AA345
c3_at 0x932b, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006AA348
c3_at 0x932e, 5, call near 0x705944 ; VA=006AA34B
c3_at 0x9333, 5, call near 0x705de0 ; VA=006AA350
c3_at 0x9338, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA355
c3_at 0x933a, 2, je short 0x6aa370 ; VA=006AA357
c3_at 0x933c, 5, call near 0x705944 ; VA=006AA359
c3_at 0x9341, 5, call near 0x705de0 ; VA=006AA35E
c3_at 0x9346, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA363
c3_at 0x9349, 3, mov edx, dword [byte ebp + 8] ; VA=006AA366
c3_at 0x934c, 5, call near 0x768e04 ; VA=006AA369
c3_at 0x9351, 2, jmp short 0x6aa372 ; VA=006AA36E
c3_at 0x9353, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA370
c3_at 0x9355, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA372
c3_at 0x9357, 2, je short 0x6aa38f ; VA=006AA374
c3_at 0x9359, 3, mov edx, dword [byte eax + 0x14] ; VA=006AA376
c3_at 0x935c, 2, mov dword [ebx], edx ; VA=006AA379
c3_at 0x935e, 3, mov edx, dword [byte eax + 0x18] ; VA=006AA37B
c3_at 0x9361, 2, mov dword [esi], edx ; VA=006AA37E
c3_at 0x9363, 3, mov edx, dword [byte eax + 0x1c] ; VA=006AA380
c3_at 0x9366, 2, mov dword [edi], edx ; VA=006AA383
c3_at 0x9368, 3, mov edx, dword [byte ebp + 0x18] ; VA=006AA385
c3_at 0x936b, 3, mov eax, dword [byte eax + 0x20] ; VA=006AA388
c3_at 0x936e, 2, mov dword [edx], eax ; VA=006AA38B
c3_at 0x9370, 2, jmp short 0x6aa3a2 ; VA=006AA38D
c3_at 0x9372, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA38F
c3_at 0x9374, 2, mov dword [ebx], eax ; VA=006AA391
c3_at 0x9376, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA393
c3_at 0x9378, 2, mov dword [esi], eax ; VA=006AA395
c3_at 0x937a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA397
c3_at 0x937c, 2, mov dword [edi], eax ; VA=006AA399
c3_at 0x937e, 3, mov eax, dword [byte ebp + 0x18] ; VA=006AA39B
c3_at 0x9381, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AA39E
c3_at 0x9383, 2, mov dword [eax], edx ; VA=006AA3A0
c3_at 0x9385, 1, pop edi ; VA=006AA3A2
c3_at 0x9386, 1, pop esi ; VA=006AA3A3
c3_at 0x9387, 1, pop ebx ; VA=006AA3A4
c3_at 0x9388, 1, pop ebp ; VA=006AA3A5
c3_at 0x9389, 3, ret 0x14 ; VA=006AA3A6
opaque 0x938c, 0x2a97a9, 0x3
c3_at 0x938f, 5, call near 0x705944 ; VA=006AA3AC
c3_at 0x9394, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AA3B1
c3_at 0x9398, 2, je short 0x6aa3c8 ; VA=006AA3B5
c3_at 0x939a, 5, call near 0x705944 ; VA=006AA3B7
c3_at 0x939f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA3BC
c3_at 0x93a2, 3, mov eax, dword [byte eax + 0x54] ; VA=006AA3BF
c3_at 0x93a5, 5, call near 0x57cd90 ; VA=006AA3C2
c3_at 0x93aa, 1, ret ; VA=006AA3C7
c3_at 0x93ab, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA3C8
c3_at 0x93ad, 1, ret ; VA=006AA3CA
opaque 0x93ae, 0x2a97cb, 0x1
c3_at 0x93af, 5, call near 0x705944 ; VA=006AA3CC
c3_at 0x93b4, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AA3D1
c3_at 0x93b8, 2, je short 0x6aa3e8 ; VA=006AA3D5
c3_at 0x93ba, 5, call near 0x705944 ; VA=006AA3D7
c3_at 0x93bf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA3DC
c3_at 0x93c2, 3, mov eax, dword [byte eax + 0x54] ; VA=006AA3DF
c3_at 0x93c5, 5, call near 0x57cdf4 ; VA=006AA3E2
c3_at 0x93ca, 1, ret ; VA=006AA3E7
c3_at 0x93cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA3E8
c3_at 0x93cd, 1, ret ; VA=006AA3EA
opaque 0x93ce, 0x2a97eb, 0x1
c3_at 0x93cf, 1, push ebp ; VA=006AA3EC
c3_at 0x93d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA3ED
c3_at 0x93d2, 1, push ebx ; VA=006AA3EF
c3_at 0x93d3, 3, mov ebx, dword [byte ebp + 8] ; VA=006AA3F0
c3_at 0x93d6, 5, call near 0x705944 ; VA=006AA3F3
c3_at 0x93db, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AA3F8
c3_at 0x93df, 2, je short 0x6aa412 ; VA=006AA3FC
c3_at 0x93e1, 5, call near 0x705944 ; VA=006AA3FE
c3_at 0x93e6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA403
c3_at 0x93e9, 3, mov al, byte [byte eax + 0x74] ; VA=006AA406
c3_at 0x93ec, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA409
c3_at 0x93ee, 5, call near 0x789b54 ; VA=006AA40B
c3_at 0x93f3, 2, jmp short 0x6aa41b ; VA=006AA410
c3_at 0x93f5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA412
c3_at 0x93f7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA414
c3_at 0x93f9, 5, call near 0x789b54 ; VA=006AA416
c3_at 0x93fe, 1, pop ebx ; VA=006AA41B
c3_at 0x93ff, 1, pop ebp ; VA=006AA41C
c3_at 0x9400, 3, ret 4 ; VA=006AA41D
c3_at 0x9403, 5, call near 0x705944 ; VA=006AA420
c3_at 0x9408, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AA425
c3_at 0x940c, 2, je short 0x6aa438 ; VA=006AA429
c3_at 0x940e, 5, call near 0x705944 ; VA=006AA42B
c3_at 0x9413, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA430
c3_at 0x9416, 4, movzx eax, byte [byte eax + 0x74] ; VA=006AA433
c3_at 0x941a, 1, ret ; VA=006AA437
c3_at 0x941b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA438
c3_at 0x941d, 1, ret ; VA=006AA43A
opaque 0x941e, 0x2a983b, 0x1
c3_at 0x941f, 1, push ebp ; VA=006AA43C
c3_at 0x9420, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA43D
c3_at 0x9422, 1, push ecx ; VA=006AA43F
c3_at 0x9423, 1, push ebx ; VA=006AA440
c3_at 0x9424, 3, mov ebx, dword [byte ebp + 8] ; VA=006AA441
c3_at 0x9427, 5, mov edx, strict dword 0x6aa510 ; VA=006AA444
c3_at 0x942c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA449
c3_at 0x942e, 5, call near 0x40be30 ; VA=006AA44B
c3_at 0x9433, 2, c3rr 0x84, al, al ; test al, al ; VA=006AA450
c3_at 0x9435, 2, je short 0x6aa458 ; VA=006AA452
c3_at 0x9437, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA454
c3_at 0x9439, 2, jmp short 0x6aa46e ; VA=006AA456
c3_at 0x943b, 5, mov edx, strict dword 0x6aa520 ; VA=006AA458
c3_at 0x9440, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA45D
c3_at 0x9442, 5, call near 0x40be30 ; VA=006AA45F
c3_at 0x9447, 2, c3rr 0x84, al, al ; test al, al ; VA=006AA464
c3_at 0x9449, 2, je short 0x6aa46c ; VA=006AA466
c3_at 0x944b, 2, mov bl, strict byte 1 ; VA=006AA468
c3_at 0x944d, 2, jmp short 0x6aa46e ; VA=006AA46A
c3_at 0x944f, 2, mov bl, strict byte 2 ; VA=006AA46C
c3_at 0x9451, 3, cmp bl, strict byte 2 ; VA=006AA46E
c3_at 0x9454, 2, jne short 0x6aa4bc ; VA=006AA471
c3_at 0x9456, 5, call near 0x705944 ; VA=006AA473
c3_at 0x945b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA478
c3_at 0x945e, 3, mov eax, dword [byte eax + 0x68] ; VA=006AA47B
c3_at 0x9461, 7, cmp dword [dword eax + 0x108], strict byte 0 ; VA=006AA47E
c3_at 0x9468, 2, jne short 0x6aa4ab ; VA=006AA485
c3_at 0x946a, 5, call near 0x705944 ; VA=006AA487
c3_at 0x946f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA48C
c3_at 0x9472, 3, mov eax, dword [byte eax + 0x60] ; VA=006AA48F
c3_at 0x9475, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AA492
c3_at 0x9477, 5, call near 0x7907ec ; VA=006AA494
c3_at 0x947c, 1, push eax ; VA=006AA499
c3_at 0x947d, 5, call near 0x705944 ; VA=006AA49A
c3_at 0x9482, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA49F
c3_at 0x9485, 3, mov eax, dword [byte eax + 0x68] ; VA=006AA4A2
c3_at 0x9488, 1, pop edx ; VA=006AA4A5
c3_at 0x9489, 5, call near 0x740878 ; VA=006AA4A6
c3_at 0x948e, 5, call near 0x705944 ; VA=006AA4AB
c3_at 0x9493, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA4B0
c3_at 0x9496, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA4B3
c3_at 0x9498, 5, call near 0x7101e4 ; VA=006AA4B5
c3_at 0x949d, 2, jmp short 0x6aa501 ; VA=006AA4BA
c3_at 0x949f, 3, cmp bl, strict byte 1 ; VA=006AA4BC
c3_at 0x94a2, 2, jne short 0x6aa4f2 ; VA=006AA4BF
c3_at 0x94a4, 5, call near 0x705944 ; VA=006AA4C1
c3_at 0x94a9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA4C6
c3_at 0x94ac, 5, call near 0x7175c0 ; VA=006AA4C9
c3_at 0x94b1, 3, mov byte [byte ebp - 1], al ; VA=006AA4CE
c3_at 0x94b4, 5, call near 0x705944 ; VA=006AA4D1
c3_at 0x94b9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA4D6
c3_at 0x94bc, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA4D9
c3_at 0x94be, 5, call near 0x7101e4 ; VA=006AA4DB
c3_at 0x94c3, 5, call near 0x705944 ; VA=006AA4E0
c3_at 0x94c8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA4E5
c3_at 0x94cb, 3, mov dl, byte [byte ebp - 1] ; VA=006AA4E8
c3_at 0x94ce, 5, call near 0x7175d0 ; VA=006AA4EB
c3_at 0x94d3, 2, jmp short 0x6aa501 ; VA=006AA4F0
c3_at 0x94d5, 5, call near 0x705944 ; VA=006AA4F2
c3_at 0x94da, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA4F7
c3_at 0x94dd, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA4FA
c3_at 0x94df, 5, call near 0x7101e4 ; VA=006AA4FC
c3_at 0x94e4, 1, pop ebx ; VA=006AA501
c3_at 0x94e5, 1, pop ecx ; VA=006AA502
c3_at 0x94e6, 1, pop ebp ; VA=006AA503
c3_at 0x94e7, 3, ret 4 ; VA=006AA504
opaque 0x94ea, 0x2a9907, 0x20
    db 0x00 ; Delphi literal-pool tail fill after the pool of 006AA43C before SetProjectModeInt
c3_at 0x950b, 1, push ebp ; VA=006AA528
c3_at 0x950c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA529
c3_at 0x950e, 1, push ecx ; VA=006AA52B
c3_at 0x950f, 1, push ebx ; VA=006AA52C
c3_at 0x9510, 3, mov bl, byte [byte ebp + 8] ; VA=006AA52D
c3_at 0x9513, 3, cmp bl, strict byte 2 ; VA=006AA530
c3_at 0x9516, 2, jne short 0x6aa57e ; VA=006AA533
c3_at 0x9518, 5, call near 0x705944 ; VA=006AA535
c3_at 0x951d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA53A
c3_at 0x9520, 3, mov eax, dword [byte eax + 0x68] ; VA=006AA53D
c3_at 0x9523, 7, cmp dword [dword eax + 0x108], strict byte 0 ; VA=006AA540
c3_at 0x952a, 2, jne short 0x6aa56d ; VA=006AA547
c3_at 0x952c, 5, call near 0x705944 ; VA=006AA549
c3_at 0x9531, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA54E
c3_at 0x9534, 3, mov eax, dword [byte eax + 0x60] ; VA=006AA551
c3_at 0x9537, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AA554
c3_at 0x9539, 5, call near 0x7907ec ; VA=006AA556
c3_at 0x953e, 1, push eax ; VA=006AA55B
c3_at 0x953f, 5, call near 0x705944 ; VA=006AA55C
c3_at 0x9544, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA561
c3_at 0x9547, 3, mov eax, dword [byte eax + 0x68] ; VA=006AA564
c3_at 0x954a, 1, pop edx ; VA=006AA567
c3_at 0x954b, 5, call near 0x740878 ; VA=006AA568
c3_at 0x9550, 5, call near 0x705944 ; VA=006AA56D
c3_at 0x9555, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA572
c3_at 0x9558, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA575
c3_at 0x955a, 5, call near 0x7101e4 ; VA=006AA577
c3_at 0x955f, 2, jmp short 0x6aa5c3 ; VA=006AA57C
c3_at 0x9561, 3, cmp bl, strict byte 1 ; VA=006AA57E
c3_at 0x9564, 2, jne short 0x6aa5b4 ; VA=006AA581
c3_at 0x9566, 5, call near 0x705944 ; VA=006AA583
c3_at 0x956b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA588
c3_at 0x956e, 5, call near 0x7175c0 ; VA=006AA58B
c3_at 0x9573, 3, mov byte [byte ebp - 1], al ; VA=006AA590
c3_at 0x9576, 5, call near 0x705944 ; VA=006AA593
c3_at 0x957b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA598
c3_at 0x957e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA59B
c3_at 0x9580, 5, call near 0x7101e4 ; VA=006AA59D
c3_at 0x9585, 5, call near 0x705944 ; VA=006AA5A2
c3_at 0x958a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA5A7
c3_at 0x958d, 3, mov dl, byte [byte ebp - 1] ; VA=006AA5AA
c3_at 0x9590, 5, call near 0x7175d0 ; VA=006AA5AD
c3_at 0x9595, 2, jmp short 0x6aa5c3 ; VA=006AA5B2
c3_at 0x9597, 5, call near 0x705944 ; VA=006AA5B4
c3_at 0x959c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA5B9
c3_at 0x959f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AA5BC
c3_at 0x95a1, 5, call near 0x7101e4 ; VA=006AA5BE
c3_at 0x95a6, 1, pop ebx ; VA=006AA5C3
c3_at 0x95a7, 1, pop ecx ; VA=006AA5C4
c3_at 0x95a8, 1, pop ebp ; VA=006AA5C5
c3_at 0x95a9, 3, ret 4 ; VA=006AA5C6
opaque 0x95ac, 0x2a99c9, 0x3
c3_at 0x95af, 1, push ebp ; VA=006AA5CC
c3_at 0x95b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA5CD
c3_at 0x95b2, 5, call near 0x705944 ; VA=006AA5CF
c3_at 0x95b7, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AA5D4
c3_at 0x95bb, 2, je short 0x6aa5fa ; VA=006AA5D8
c3_at 0x95bd, 5, call near 0x705944 ; VA=006AA5DA
c3_at 0x95c2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA5DF
c3_at 0x95c5, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AA5E2
c3_at 0x95c8, 1, push eax ; VA=006AA5E5
c3_at 0x95c9, 5, call near 0x705944 ; VA=006AA5E6
c3_at 0x95ce, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA5EB
c3_at 0x95d1, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AA5EE
c3_at 0x95d4, 3, mov eax, dword [byte eax + 4] ; VA=006AA5F1
c3_at 0x95d7, 1, pop edx ; VA=006AA5F4
c3_at 0x95d8, 5, call near 0x7d8a14 ; VA=006AA5F5
c3_at 0x95dd, 1, pop ebp ; VA=006AA5FA
c3_at 0x95de, 3, ret 8 ; VA=006AA5FB
opaque 0x95e1, 0x2a99fe, 0x2
c3_at 0x95e3, 1, push ebx ; VA=006AA600
c3_at 0x95e4, 5, call near 0x705944 ; VA=006AA601
c3_at 0x95e9, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AA606
c3_at 0x95ed, 2, je short 0x6aa620 ; VA=006AA60A
c3_at 0x95ef, 5, call near 0x705944 ; VA=006AA60C
c3_at 0x95f4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA611
c3_at 0x95f7, 5, call near 0x710068 ; VA=006AA614
c3_at 0x95fc, 5, call near 0x572ee0 ; VA=006AA619
c3_at 0x9601, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA61E
c3_at 0x9603, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA620
c3_at 0x9605, 1, pop ebx ; VA=006AA622
c3_at 0x9606, 1, ret ; VA=006AA623
c3_at 0x9607, 1, push ebp ; VA=006AA624
c3_at 0x9608, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA625
c3_at 0x960a, 1, push ebx ; VA=006AA627
c3_at 0x960b, 1, push esi ; VA=006AA628
c3_at 0x960c, 3, mov esi, dword [byte ebp + 8] ; VA=006AA629
c3_at 0x960f, 5, call near 0x705944 ; VA=006AA62C
c3_at 0x9614, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA631
c3_at 0x9617, 5, call near 0x710068 ; VA=006AA634
c3_at 0x961c, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA639
c3_at 0x961f, 5, call near 0x572ddc ; VA=006AA63C
c3_at 0x9624, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA641
c3_at 0x9626, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA643
c3_at 0x9628, 2, je short 0x6aa653 ; VA=006AA645
c3_at 0x962a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA647
c3_at 0x962c, 3, mov edx, dword [byte ebx + 0x10] ; VA=006AA649
c3_at 0x962f, 5, call near 0x405454 ; VA=006AA64C
c3_at 0x9634, 2, jmp short 0x6aa65a ; VA=006AA651
c3_at 0x9636, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA653
c3_at 0x9638, 5, call near 0x405400 ; VA=006AA655
c3_at 0x963d, 1, pop esi ; VA=006AA65A
c3_at 0x963e, 1, pop ebx ; VA=006AA65B
c3_at 0x963f, 1, pop ebp ; VA=006AA65C
c3_at 0x9640, 3, ret 8 ; VA=006AA65D
c3_at 0x9643, 1, push ebp ; VA=006AA660
c3_at 0x9644, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA661
c3_at 0x9646, 5, call near 0x705944 ; VA=006AA663
c3_at 0x964b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA668
c3_at 0x964e, 5, call near 0x710068 ; VA=006AA66B
c3_at 0x9653, 3, mov edx, dword [byte ebp + 8] ; VA=006AA670
c3_at 0x9656, 5, call near 0x572df0 ; VA=006AA673
c3_at 0x965b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA678
c3_at 0x965d, 2, je short 0x6aa683 ; VA=006AA67A
c3_at 0x965f, 5, call near 0x572b60 ; VA=006AA67C
c3_at 0x9664, 2, jmp short 0x6aa685 ; VA=006AA681
c3_at 0x9666, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AA683
c3_at 0x9668, 1, pop ebp ; VA=006AA685
c3_at 0x9669, 3, ret 4 ; VA=006AA686
opaque 0x966c, 0x2a9a89, 0x3
c3_at 0x966f, 1, push ebp ; VA=006AA68C
c3_at 0x9670, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA68D
c3_at 0x9672, 1, push ebx ; VA=006AA68F
c3_at 0x9673, 1, push esi ; VA=006AA690
c3_at 0x9674, 3, mov esi, dword [byte ebp + 8] ; VA=006AA691
c3_at 0x9677, 5, call near 0x705944 ; VA=006AA694
c3_at 0x967c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA699
c3_at 0x967f, 5, call near 0x710068 ; VA=006AA69C
c3_at 0x9684, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA6A1
c3_at 0x9687, 5, call near 0x572df0 ; VA=006AA6A4
c3_at 0x968c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA6A9
c3_at 0x968e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA6AB
c3_at 0x9690, 2, je short 0x6aa6bd ; VA=006AA6AD
c3_at 0x9692, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006AA6AF
c3_at 0x9694, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AA6B1
c3_at 0x9697, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA6B4
c3_at 0x9699, 5, call near 0x572aac ; VA=006AA6B6
c3_at 0x969e, 2, jmp short 0x6aa6c4 ; VA=006AA6BB
c3_at 0x96a0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA6BD
c3_at 0x96a2, 5, call near 0x405400 ; VA=006AA6BF
c3_at 0x96a7, 1, pop esi ; VA=006AA6C4
c3_at 0x96a8, 1, pop ebx ; VA=006AA6C5
c3_at 0x96a9, 1, pop ebp ; VA=006AA6C6
c3_at 0x96aa, 3, ret 0xc ; VA=006AA6C7
opaque 0x96ad, 0x2a9aca, 0x2
c3_at 0x96af, 1, push ebp ; VA=006AA6CC
c3_at 0x96b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA6CD
c3_at 0x96b2, 3, add esp, strict byte -0x20 ; VA=006AA6CF
c3_at 0x96b5, 1, push ebx ; VA=006AA6D2
c3_at 0x96b6, 5, call near 0x705944 ; VA=006AA6D3
c3_at 0x96bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA6D8
c3_at 0x96be, 5, call near 0x710068 ; VA=006AA6DB
c3_at 0x96c3, 3, mov edx, dword [byte ebp + 8] ; VA=006AA6E0
c3_at 0x96c6, 5, call near 0x572df0 ; VA=006AA6E3
c3_at 0x96cb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA6E8
c3_at 0x96cd, 2, je short 0x6aa6f8 ; VA=006AA6EA
c3_at 0x96cf, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA6EC
c3_at 0x96d2, 5, call near 0x572adc ; VA=006AA6EF
c3_at 0x96d7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA6F4
c3_at 0x96d9, 2, jmp short 0x6aa6fa ; VA=006AA6F6
c3_at 0x96db, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA6F8
c3_at 0x96dd, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA6FA
c3_at 0x96df, 6, je near 0x6aa7aa ; VA=006AA6FC
c3_at 0x96e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA702
c3_at 0x96e7, 5, call near 0x573a00 ; VA=006AA704
c3_at 0x96ec, 3, lea edx, [byte ebp - 0x14] ; VA=006AA709
c3_at 0x96ef, 2, mov ecx, dword [eax] ; VA=006AA70C
c3_at 0x96f1, 3, call dword [byte ecx + 0x54] ; VA=006AA70E
c3_at 0x96f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA711
c3_at 0x96f6, 5, call near 0x573ad8 ; VA=006AA713
c3_at 0x96fb, 4, cmp dword [byte eax + 0x40], strict byte 0 ; VA=006AA718
c3_at 0x96ff, 2, je short 0x6aa79c ; VA=006AA71C
c3_at 0x9701, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA71E
c3_at 0x9703, 5, call near 0x573ad8 ; VA=006AA720
c3_at 0x9708, 3, mov eax, dword [byte eax + 0x40] ; VA=006AA725
c3_at 0x970b, 3, fld dword [byte eax + 0xc] ; VA=006AA728
c3_at 0x970e, 3, fmul dword [byte ebp - 0x14] ; VA=006AA72B
c3_at 0x9711, 3, db 0xdb,0x7d,0xe0 ; VA=006AA72E OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9714, 1, wait ; VA=006AA731
c3_at 0x9715, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA732
c3_at 0x9717, 5, call near 0x573ad8 ; VA=006AA734
c3_at 0x971c, 3, mov eax, dword [byte eax + 0x40] ; VA=006AA739
c3_at 0x971f, 3, fld dword [byte eax + 0x24] ; VA=006AA73C
c3_at 0x9722, 3, db 0xdb,0x6d,0xe0 ; VA=006AA73F OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9725, 2, fmulp st1 ; VA=006AA742
c3_at 0x9727, 3, fstp dword [byte ebp - 0x14] ; VA=006AA744
c3_at 0x972a, 1, wait ; VA=006AA747
c3_at 0x972b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA748
c3_at 0x972d, 5, call near 0x573ad8 ; VA=006AA74A
c3_at 0x9732, 3, mov eax, dword [byte eax + 0x40] ; VA=006AA74F
c3_at 0x9735, 3, fld dword [byte eax + 0x10] ; VA=006AA752
c3_at 0x9738, 3, fmul dword [byte ebp - 0x10] ; VA=006AA755
c3_at 0x973b, 3, db 0xdb,0x7d,0xe0 ; VA=006AA758 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x973e, 1, wait ; VA=006AA75B
c3_at 0x973f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA75C
c3_at 0x9741, 5, call near 0x573ad8 ; VA=006AA75E
c3_at 0x9746, 3, mov eax, dword [byte eax + 0x40] ; VA=006AA763
c3_at 0x9749, 3, fld dword [byte eax + 0x24] ; VA=006AA766
c3_at 0x974c, 3, db 0xdb,0x6d,0xe0 ; VA=006AA769 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x974f, 2, fmulp st1 ; VA=006AA76C
c3_at 0x9751, 3, fstp dword [byte ebp - 0x10] ; VA=006AA76E
c3_at 0x9754, 1, wait ; VA=006AA771
c3_at 0x9755, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA772
c3_at 0x9757, 5, call near 0x573ad8 ; VA=006AA774
c3_at 0x975c, 3, mov eax, dword [byte eax + 0x40] ; VA=006AA779
c3_at 0x975f, 3, fld dword [byte eax + 0x14] ; VA=006AA77C
c3_at 0x9762, 3, fmul dword [byte ebp - 0xc] ; VA=006AA77F
c3_at 0x9765, 3, db 0xdb,0x7d,0xe0 ; VA=006AA782 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9768, 1, wait ; VA=006AA785
c3_at 0x9769, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA786
c3_at 0x976b, 5, call near 0x573ad8 ; VA=006AA788
c3_at 0x9770, 3, mov eax, dword [byte eax + 0x40] ; VA=006AA78D
c3_at 0x9773, 3, fld dword [byte eax + 0x24] ; VA=006AA790
c3_at 0x9776, 3, db 0xdb,0x6d,0xe0 ; VA=006AA793 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9779, 2, fmulp st1 ; VA=006AA796
c3_at 0x977b, 3, fstp dword [byte ebp - 0xc] ; VA=006AA798
c3_at 0x977e, 1, wait ; VA=006AA79B
c3_at 0x977f, 3, lea eax, [byte ebp - 0x14] ; VA=006AA79C
c3_at 0x9782, 5, call near 0x4a6d7c ; VA=006AA79F
c3_at 0x9787, 3, fstp dword [byte ebp - 4] ; VA=006AA7A4
c3_at 0x978a, 1, wait ; VA=006AA7A7
c3_at 0x978b, 2, jmp short 0x6aa7b1 ; VA=006AA7A8
c3_at 0x978d, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=006AA7AA
c3_at 0x9794, 3, fld dword [byte ebp - 4] ; VA=006AA7B1
c3_at 0x9797, 1, pop ebx ; VA=006AA7B4
c3_at 0x9798, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AA7B5
c3_at 0x979a, 1, pop ebp ; VA=006AA7B7
c3_at 0x979b, 3, ret 8 ; VA=006AA7B8
opaque 0x979e, 0x2a9bbb, 0x1
c3_at 0x979f, 1, push ebp ; VA=006AA7BC
c3_at 0x97a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA7BD
c3_at 0x97a2, 1, push ebx ; VA=006AA7BF
c3_at 0x97a3, 1, push esi ; VA=006AA7C0
c3_at 0x97a4, 5, call near 0x705944 ; VA=006AA7C1
c3_at 0x97a9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA7C6
c3_at 0x97ac, 5, call near 0x710068 ; VA=006AA7C9
c3_at 0x97b1, 3, mov edx, dword [byte ebp + 8] ; VA=006AA7CE
c3_at 0x97b4, 5, call near 0x572df0 ; VA=006AA7D1
c3_at 0x97b9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA7D6
c3_at 0x97bb, 2, je short 0x6aa7e6 ; VA=006AA7D8
c3_at 0x97bd, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA7DA
c3_at 0x97c0, 5, call near 0x572adc ; VA=006AA7DD
c3_at 0x97c5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA7E2
c3_at 0x97c7, 2, jmp short 0x6aa7e8 ; VA=006AA7E4
c3_at 0x97c9, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA7E6
c3_at 0x97cb, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006AA7E8
c3_at 0x97cd, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA7EA
c3_at 0x97cf, 2, je short 0x6aa80c ; VA=006AA7EC
c3_at 0x97d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA7EE
c3_at 0x97d3, 5, call near 0x573ad8 ; VA=006AA7F0
c3_at 0x97d8, 4, cmp dword [byte eax + 0x20], strict byte 0 ; VA=006AA7F5
c3_at 0x97dc, 2, je short 0x6aa80c ; VA=006AA7F9
c3_at 0x97de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA7FB
c3_at 0x97e0, 5, call near 0x573ad8 ; VA=006AA7FD
c3_at 0x97e5, 3, mov eax, dword [byte eax + 0x20] ; VA=006AA802
c3_at 0x97e8, 5, call near 0x83e2e0 ; VA=006AA805
c3_at 0x97ed, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AA80A
c3_at 0x97ef, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA80C
c3_at 0x97f1, 1, pop esi ; VA=006AA80E
c3_at 0x97f2, 1, pop ebx ; VA=006AA80F
c3_at 0x97f3, 1, pop ebp ; VA=006AA810
c3_at 0x97f4, 3, ret 8 ; VA=006AA811
c3_at 0x97f7, 1, push ebp ; VA=006AA814
c3_at 0x97f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA815
c3_at 0x97fa, 5, call near 0x705944 ; VA=006AA817
c3_at 0x97ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA81C
c3_at 0x9802, 5, call near 0x710068 ; VA=006AA81F
c3_at 0x9807, 3, mov edx, dword [byte ebp + 8] ; VA=006AA824
c3_at 0x980a, 5, call near 0x572df0 ; VA=006AA827
c3_at 0x980f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA82C
c3_at 0x9811, 2, je short 0x6aa83d ; VA=006AA82E
c3_at 0x9813, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA830
c3_at 0x9816, 3, mov eax, dword [byte eax + 0x34] ; VA=006AA833
c3_at 0x9819, 5, call near 0x573f18 ; VA=006AA836
c3_at 0x981e, 2, jmp short 0x6aa840 ; VA=006AA83B
c3_at 0x9820, 3, or eax, strict byte 0xffffffff ; VA=006AA83D
c3_at 0x9823, 1, pop ebp ; VA=006AA840
c3_at 0x9824, 3, ret 8 ; VA=006AA841
c3_at 0x9827, 1, push ebp ; VA=006AA844
c3_at 0x9828, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA845
c3_at 0x982a, 1, push ebx ; VA=006AA847
c3_at 0x982b, 1, push esi ; VA=006AA848
c3_at 0x982c, 1, push edi ; VA=006AA849
c3_at 0x982d, 3, mov edi, dword [byte ebp + 8] ; VA=006AA84A
c3_at 0x9830, 5, call near 0x705944 ; VA=006AA84D
c3_at 0x9835, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA852
c3_at 0x9838, 5, call near 0x710068 ; VA=006AA855
c3_at 0x983d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA85A
c3_at 0x9840, 5, call near 0x572df0 ; VA=006AA85D
c3_at 0x9845, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA862
c3_at 0x9847, 2, je short 0x6aa872 ; VA=006AA864
c3_at 0x9849, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AA866
c3_at 0x984c, 5, call near 0x572adc ; VA=006AA869
c3_at 0x9851, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA86E
c3_at 0x9853, 2, jmp short 0x6aa874 ; VA=006AA870
c3_at 0x9855, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA872
c3_at 0x9857, 3, mov esi, dword [byte ebp + 0x14] ; VA=006AA874
c3_at 0x985a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AA877
c3_at 0x985c, 5, call near 0x405400 ; VA=006AA879
c3_at 0x9861, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA87E
c3_at 0x9863, 2, je short 0x6aa8ac ; VA=006AA880
c3_at 0x9865, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA882
c3_at 0x9867, 5, call near 0x573a00 ; VA=006AA884
c3_at 0x986c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AA889
c3_at 0x986e, 5, call near 0x5658f4 ; VA=006AA88B
c3_at 0x9873, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA890
c3_at 0x9875, 2, je short 0x6aa8ac ; VA=006AA892
c3_at 0x9877, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA894
c3_at 0x9879, 5, call near 0x573a00 ; VA=006AA896
c3_at 0x987e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AA89B
c3_at 0x9880, 5, call near 0x5658f4 ; VA=006AA89D
c3_at 0x9885, 3, mov edx, dword [byte eax + 8] ; VA=006AA8A2
c3_at 0x9888, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AA8A5
c3_at 0x988a, 5, call near 0x405454 ; VA=006AA8A7
c3_at 0x988f, 1, pop edi ; VA=006AA8AC
c3_at 0x9890, 1, pop esi ; VA=006AA8AD
c3_at 0x9891, 1, pop ebx ; VA=006AA8AE
c3_at 0x9892, 1, pop ebp ; VA=006AA8AF
c3_at 0x9893, 3, ret 0x10 ; VA=006AA8B0
opaque 0x9896, 0x2a9cb3, 0x1
c3_at 0x9897, 1, push ebp ; VA=006AA8B4
c3_at 0x9898, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA8B5
c3_at 0x989a, 1, push ebx ; VA=006AA8B7
c3_at 0x989b, 1, push esi ; VA=006AA8B8
c3_at 0x989c, 1, push edi ; VA=006AA8B9
c3_at 0x989d, 5, call near 0x705944 ; VA=006AA8BA
c3_at 0x98a2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA8BF
c3_at 0x98a5, 5, call near 0x710068 ; VA=006AA8C2
c3_at 0x98aa, 3, mov edx, dword [byte ebp + 8] ; VA=006AA8C7
c3_at 0x98ad, 5, call near 0x572df0 ; VA=006AA8CA
c3_at 0x98b2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA8CF
c3_at 0x98b4, 2, je short 0x6aa8df ; VA=006AA8D1
c3_at 0x98b6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA8D3
c3_at 0x98b9, 5, call near 0x572adc ; VA=006AA8D6
c3_at 0x98be, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AA8DB
c3_at 0x98c0, 2, jmp short 0x6aa8e1 ; VA=006AA8DD
c3_at 0x98c2, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006AA8DF
c3_at 0x98c4, 3, mov edi, dword [byte ebp + 0x10] ; VA=006AA8E1
c3_at 0x98c7, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA8E4
c3_at 0x98c9, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006AA8E6
c3_at 0x98cb, 2, je short 0x6aa90a ; VA=006AA8E8
c3_at 0x98cd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA8EA
c3_at 0x98cf, 5, call near 0x573ad8 ; VA=006AA8EC
c3_at 0x98d4, 4, cmp dword [byte eax + 0x20], strict byte 0 ; VA=006AA8F1
c3_at 0x98d8, 2, je short 0x6aa90a ; VA=006AA8F5
c3_at 0x98da, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AA8F7
c3_at 0x98dc, 5, call near 0x573ad8 ; VA=006AA8F9
c3_at 0x98e1, 3, mov eax, dword [byte eax + 0x20] ; VA=006AA8FE
c3_at 0x98e4, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006AA901
c3_at 0x98e6, 5, call near 0x83e290 ; VA=006AA903
c3_at 0x98eb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA908
c3_at 0x98ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA90A
c3_at 0x98ef, 1, pop edi ; VA=006AA90C
c3_at 0x98f0, 1, pop esi ; VA=006AA90D
c3_at 0x98f1, 1, pop ebx ; VA=006AA90E
c3_at 0x98f2, 1, pop ebp ; VA=006AA90F
c3_at 0x98f3, 3, ret 0xc ; VA=006AA910
opaque 0x98f6, 0x2a9d13, 0x1
c3_at 0x98f7, 1, push ebp ; VA=006AA914
c3_at 0x98f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA915
c3_at 0x98fa, 1, push ebx ; VA=006AA917
c3_at 0x98fb, 1, push esi ; VA=006AA918
c3_at 0x98fc, 1, push edi ; VA=006AA919
c3_at 0x98fd, 5, call near 0x705944 ; VA=006AA91A
c3_at 0x9902, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA91F
c3_at 0x9905, 5, call near 0x710068 ; VA=006AA922
c3_at 0x990a, 3, mov edx, dword [byte ebp + 8] ; VA=006AA927
c3_at 0x990d, 5, call near 0x572df0 ; VA=006AA92A
c3_at 0x9912, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA92F
c3_at 0x9914, 2, je short 0x6aa93f ; VA=006AA931
c3_at 0x9916, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA933
c3_at 0x9919, 5, call near 0x572adc ; VA=006AA936
c3_at 0x991e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA93B
c3_at 0x9920, 2, jmp short 0x6aa941 ; VA=006AA93D
c3_at 0x9922, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA93F
c3_at 0x9924, 3, mov esi, dword [byte ebp + 0x10] ; VA=006AA941
c3_at 0x9927, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=006AA944
c3_at 0x9929, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA946
c3_at 0x992b, 2, je short 0x6aa989 ; VA=006AA948
c3_at 0x992d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA94A
c3_at 0x992f, 5, call near 0x573ad8 ; VA=006AA94C
c3_at 0x9934, 4, cmp dword [byte eax + 0x24], strict byte 0 ; VA=006AA951
c3_at 0x9938, 2, je short 0x6aa989 ; VA=006AA955
c3_at 0x993a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA957
c3_at 0x993c, 5, call near 0x573ad8 ; VA=006AA959
c3_at 0x9941, 3, mov eax, dword [byte eax + 0x24] ; VA=006AA95E
c3_at 0x9944, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AA961
c3_at 0x9946, 5, call near 0x83f060 ; VA=006AA963
c3_at 0x994b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA968
c3_at 0x994d, 2, je short 0x6aa989 ; VA=006AA96A
c3_at 0x994f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA96C
c3_at 0x9951, 5, call near 0x573ad8 ; VA=006AA96E
c3_at 0x9956, 3, mov eax, dword [byte eax + 0x24] ; VA=006AA973
c3_at 0x9959, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AA976
c3_at 0x995b, 5, call near 0x83f060 ; VA=006AA978
c3_at 0x9960, 5, call near 0x83e724 ; VA=006AA97D
c3_at 0x9965, 2, mov edx, dword [eax] ; VA=006AA982
c3_at 0x9967, 3, call dword [byte edx + 0x14] ; VA=006AA984
c3_at 0x996a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006AA987
c3_at 0x996c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AA989
c3_at 0x996e, 1, pop edi ; VA=006AA98B
c3_at 0x996f, 1, pop esi ; VA=006AA98C
c3_at 0x9970, 1, pop ebx ; VA=006AA98D
c3_at 0x9971, 1, pop ebp ; VA=006AA98E
c3_at 0x9972, 3, ret 0xc ; VA=006AA98F
opaque 0x9975, 0x2a9d92, 0x2
c3_at 0x9977, 1, push ebp ; VA=006AA994
c3_at 0x9978, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AA995
c3_at 0x997a, 1, push ecx ; VA=006AA997
c3_at 0x997b, 1, push ebx ; VA=006AA998
c3_at 0x997c, 1, push esi ; VA=006AA999
c3_at 0x997d, 5, call near 0x705944 ; VA=006AA99A
c3_at 0x9982, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AA99F
c3_at 0x9985, 5, call near 0x710068 ; VA=006AA9A2
c3_at 0x998a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AA9A7
c3_at 0x998d, 5, call near 0x572df0 ; VA=006AA9AA
c3_at 0x9992, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA9AF
c3_at 0x9994, 2, je short 0x6aa9bf ; VA=006AA9B1
c3_at 0x9996, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AA9B3
c3_at 0x9999, 5, call near 0x572adc ; VA=006AA9B6
c3_at 0x999e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AA9BB
c3_at 0x99a0, 2, jmp short 0x6aa9c1 ; VA=006AA9BD
c3_at 0x99a2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AA9BF
c3_at 0x99a4, 3, mov esi, dword [byte ebp + 0x14] ; VA=006AA9C1
c3_at 0x99a7, 3, mov eax, dword [byte ebp + 0x18] ; VA=006AA9C4
c3_at 0x99aa, 3, mov dword [byte ebp - 4], eax ; VA=006AA9C7
c3_at 0x99ad, 3, mov eax, dword [byte ebp + 8] ; VA=006AA9CA
c3_at 0x99b0, 5, call near 0x405400 ; VA=006AA9CD
c3_at 0x99b5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AA9D2
c3_at 0x99b7, 2, je short 0x6aaa3f ; VA=006AA9D4
c3_at 0x99b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA9D6
c3_at 0x99bb, 5, call near 0x573ad8 ; VA=006AA9D8
c3_at 0x99c0, 4, cmp dword [byte eax + 0x24], strict byte 0 ; VA=006AA9DD
c3_at 0x99c4, 2, je short 0x6aaa3f ; VA=006AA9E1
c3_at 0x99c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA9E3
c3_at 0x99c8, 5, call near 0x573ad8 ; VA=006AA9E5
c3_at 0x99cd, 3, mov eax, dword [byte eax + 0x24] ; VA=006AA9EA
c3_at 0x99d0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AA9ED
c3_at 0x99d2, 5, call near 0x83f060 ; VA=006AA9EF
c3_at 0x99d7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AA9F4
c3_at 0x99d9, 2, je short 0x6aaa3f ; VA=006AA9F6
c3_at 0x99db, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006AA9F8
c3_at 0x99df, 2, jl short 0x6aaa3f ; VA=006AA9FC
c3_at 0x99e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AA9FE
c3_at 0x99e3, 5, call near 0x573ad8 ; VA=006AAA00
c3_at 0x99e8, 3, mov eax, dword [byte eax + 0x24] ; VA=006AAA05
c3_at 0x99eb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AAA08
c3_at 0x99ed, 5, call near 0x83f060 ; VA=006AAA0A
c3_at 0x99f2, 5, call near 0x83e724 ; VA=006AAA0F
c3_at 0x99f7, 2, mov edx, dword [eax] ; VA=006AAA14
c3_at 0x99f9, 3, call dword [byte edx + 0x14] ; VA=006AAA16
c3_at 0x99fc, 3, cmp eax, dword [byte ebp - 4] ; VA=006AAA19
c3_at 0x99ff, 2, jle short 0x6aaa3f ; VA=006AAA1C
c3_at 0x9a01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AAA1E
c3_at 0x9a03, 5, call near 0x573ad8 ; VA=006AAA20
c3_at 0x9a08, 3, mov eax, dword [byte eax + 0x24] ; VA=006AAA25
c3_at 0x9a0b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AAA28
c3_at 0x9a0d, 5, call near 0x83f060 ; VA=006AAA2A
c3_at 0x9a12, 5, call near 0x83e724 ; VA=006AAA2F
c3_at 0x9a17, 3, mov ecx, dword [byte ebp + 8] ; VA=006AAA34
c3_at 0x9a1a, 3, mov edx, dword [byte ebp - 4] ; VA=006AAA37
c3_at 0x9a1d, 2, mov ebx, dword [eax] ; VA=006AAA3A
c3_at 0x9a1f, 3, call dword [byte ebx + 0xc] ; VA=006AAA3C
c3_at 0x9a22, 1, pop esi ; VA=006AAA3F
c3_at 0x9a23, 1, pop ebx ; VA=006AAA40
c3_at 0x9a24, 1, pop ecx ; VA=006AAA41
c3_at 0x9a25, 1, pop ebp ; VA=006AAA42
c3_at 0x9a26, 3, ret 0x14 ; VA=006AAA43
opaque 0x9a29, 0x2a9e46, 0x2
c3_at 0x9a2b, 1, push ebp ; VA=006AAA48
c3_at 0x9a2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AAA49
c3_at 0x9a2e, 1, push ebx ; VA=006AAA4B
c3_at 0x9a2f, 1, push esi ; VA=006AAA4C
c3_at 0x9a30, 5, call near 0x705944 ; VA=006AAA4D
c3_at 0x9a35, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAA52
c3_at 0x9a38, 5, call near 0x710068 ; VA=006AAA55
c3_at 0x9a3d, 3, mov edx, dword [byte ebp + 8] ; VA=006AAA5A
c3_at 0x9a40, 5, call near 0x572df0 ; VA=006AAA5D
c3_at 0x9a45, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AAA62
c3_at 0x9a47, 2, je short 0x6aaa72 ; VA=006AAA64
c3_at 0x9a49, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AAA66
c3_at 0x9a4c, 5, call near 0x572adc ; VA=006AAA69
c3_at 0x9a51, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AAA6E
c3_at 0x9a53, 2, jmp short 0x6aaa74 ; VA=006AAA70
c3_at 0x9a55, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006AAA72
c3_at 0x9a57, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AAA74
c3_at 0x9a59, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006AAA76
c3_at 0x9a5b, 2, je short 0x6aaa9f ; VA=006AAA78
c3_at 0x9a5d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AAA7A
c3_at 0x9a5f, 5, call near 0x573ad8 ; VA=006AAA7C
c3_at 0x9a64, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AAA81
c3_at 0x9a66, 2, je short 0x6aaa9f ; VA=006AAA83
c3_at 0x9a68, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AAA85
c3_at 0x9a6a, 5, call near 0x573ad8 ; VA=006AAA87
c3_at 0x9a6f, 4, cmp dword [byte eax + 0x10], strict byte 0 ; VA=006AAA8C
c3_at 0x9a73, 2, je short 0x6aaa9f ; VA=006AAA90
c3_at 0x9a75, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AAA92
c3_at 0x9a77, 5, call near 0x573ad8 ; VA=006AAA94
c3_at 0x9a7c, 3, mov eax, dword [byte eax + 0x10] ; VA=006AAA99
c3_at 0x9a7f, 3, mov bl, byte [byte eax + 0xc] ; VA=006AAA9C
c3_at 0x9a82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AAA9F
c3_at 0x9a84, 1, pop esi ; VA=006AAAA1
c3_at 0x9a85, 1, pop ebx ; VA=006AAAA2
c3_at 0x9a86, 1, pop ebp ; VA=006AAAA3
c3_at 0x9a87, 3, ret 8 ; VA=006AAAA4
opaque 0x9a8a, 0x2a9ea7, 0x1
c3_at 0x9a8b, 1, push ebp ; VA=006AAAA8
c3_at 0x9a8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AAAA9
c3_at 0x9a8e, 5, call near 0x705944 ; VA=006AAAAB
c3_at 0x9a93, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAAB0
c3_at 0x9a96, 2, mov edx, dword [eax] ; VA=006AAAB3
c3_at 0x9a98, 3, call dword [byte edx + 0x48] ; VA=006AAAB5
c3_at 0x9a9b, 3, push dword [byte ebp + 8] ; VA=006AAAB8
c3_at 0x9a9e, 3, push dword [byte ebp + 0xc] ; VA=006AAABB
c3_at 0x9aa1, 5, call near 0x705944 ; VA=006AAABE
c3_at 0x9aa6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAAC3
c3_at 0x9aa9, 5, call near 0x710238 ; VA=006AAAC6
c3_at 0x9aae, 1, push eax ; VA=006AAACB
c3_at 0x9aaf, 5, call near 0x705944 ; VA=006AAACC
c3_at 0x9ab4, 3, mov edx, dword [byte eax + 0x5c] ; VA=006AAAD1
c3_at 0x9ab7, 1, pop eax ; VA=006AAAD4
c3_at 0x9ab8, 5, call near 0x8233f4 ; VA=006AAAD5
c3_at 0x9abd, 5, call near 0x705944 ; VA=006AAADA
c3_at 0x9ac2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAADF
c3_at 0x9ac5, 3, mov eax, dword [byte eax + 0xc] ; VA=006AAAE2
c3_at 0x9ac8, 1, pop ebp ; VA=006AAAE5
c3_at 0x9ac9, 3, ret 8 ; VA=006AAAE6
opaque 0x9acc, 0x2a9ee9, 0x3
c3_at 0x9acf, 1, push ebp ; VA=006AAAEC
c3_at 0x9ad0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AAAED
c3_at 0x9ad2, 5, call near 0x705944 ; VA=006AAAEF
c3_at 0x9ad7, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAAF4
c3_at 0x9ada, 2, mov edx, dword [eax] ; VA=006AAAF7
c3_at 0x9adc, 3, call dword [byte edx + 0x48] ; VA=006AAAF9
c3_at 0x9adf, 3, push dword [byte ebp + 8] ; VA=006AAAFC
c3_at 0x9ae2, 3, push dword [byte ebp + 0xc] ; VA=006AAAFF
c3_at 0x9ae5, 3, push dword [byte ebp + 0x10] ; VA=006AAB02
c3_at 0x9ae8, 5, call near 0x705944 ; VA=006AAB05
c3_at 0x9aed, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAB0A
c3_at 0x9af0, 5, call near 0x710238 ; VA=006AAB0D
c3_at 0x9af5, 1, push eax ; VA=006AAB12
c3_at 0x9af6, 5, call near 0x705944 ; VA=006AAB13
c3_at 0x9afb, 3, mov edx, dword [byte eax + 0x5c] ; VA=006AAB18
c3_at 0x9afe, 1, pop eax ; VA=006AAB1B
c3_at 0x9aff, 5, call near 0x8231c0 ; VA=006AAB1C
c3_at 0x9b04, 5, call near 0x705944 ; VA=006AAB21
c3_at 0x9b09, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAB26
c3_at 0x9b0c, 3, mov eax, dword [byte eax + 0xc] ; VA=006AAB29
c3_at 0x9b0f, 1, pop ebp ; VA=006AAB2C
c3_at 0x9b10, 3, ret 0xc ; VA=006AAB2D
c3_at 0x9b13, 3, add esp, strict byte -0x38 ; VA=006AAB30
c3_at 0x9b16, 5, call near 0x705944 ; VA=006AAB33
c3_at 0x9b1b, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAB38
c3_at 0x9b1e, 2, mov edx, dword [eax] ; VA=006AAB3B
c3_at 0x9b20, 3, call dword [byte edx + 0x48] ; VA=006AAB3D
c3_at 0x9b23, 5, call near 0x705944 ; VA=006AAB40
c3_at 0x9b28, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAB45
c3_at 0x9b2b, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=006AAB48
c3_at 0x9b2d, 5, call near 0x717620 ; VA=006AAB4A
c3_at 0x9b32, 4, lea edx, [byte esp + 0x10] ; VA=006AAB4F
c3_at 0x9b36, 2, c3rr 0x8b, eax, esp ; mov eax, esp ; VA=006AAB53
c3_at 0x9b38, 5, call near 0x4a215c ; VA=006AAB55
c3_at 0x9b3d, 4, lea eax, [byte esp + 0x10] ; VA=006AAB5A
c3_at 0x9b41, 1, push eax ; VA=006AAB5E
c3_at 0x9b42, 5, call near 0x705944 ; VA=006AAB5F
c3_at 0x9b47, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAB64
c3_at 0x9b4a, 5, call near 0x710280 ; VA=006AAB67
c3_at 0x9b4f, 4, lea edx, [byte esp + 0x2c] ; VA=006AAB6C
c3_at 0x9b53, 5, call near 0x4ca428 ; VA=006AAB70
c3_at 0x9b58, 4, lea eax, [byte esp + 0x2c] ; VA=006AAB75
c3_at 0x9b5c, 4, lea edx, [byte esp + 0x20] ; VA=006AAB79
c3_at 0x9b60, 5, call near 0x4a215c ; VA=006AAB7D
c3_at 0x9b65, 4, lea eax, [byte esp + 0x20] ; VA=006AAB82
c3_at 0x9b69, 1, push eax ; VA=006AAB86
c3_at 0x9b6a, 5, call near 0x705944 ; VA=006AAB87
c3_at 0x9b6f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAB8C
c3_at 0x9b72, 5, call near 0x710238 ; VA=006AAB8F
c3_at 0x9b77, 1, push eax ; VA=006AAB94
c3_at 0x9b78, 5, call near 0x705944 ; VA=006AAB95
c3_at 0x9b7d, 3, mov edx, dword [byte eax + 0x5c] ; VA=006AAB9A
c3_at 0x9b80, 1, pop eax ; VA=006AAB9D
c3_at 0x9b81, 1, pop ecx ; VA=006AAB9E
c3_at 0x9b82, 5, call near 0x82176c ; VA=006AAB9F
c3_at 0x9b87, 5, mov eax, dword [dword 0x8fc508] ; VA=006AABA4
c3_at 0x9b8c, 3, mov edx, dword [esp] ; VA=006AABA9
c3_at 0x9b8f, 2, mov dword [eax], edx ; VA=006AABAC
c3_at 0x9b91, 5, mov eax, dword [dword 0x8fbe6c] ; VA=006AABAE
c3_at 0x9b96, 4, mov edx, dword [byte esp + 4] ; VA=006AABB3
c3_at 0x9b9a, 2, mov dword [eax], edx ; VA=006AABB7
c3_at 0x9b9c, 5, mov eax, dword [dword 0x8fbf40] ; VA=006AABB9
c3_at 0x9ba1, 4, mov edx, dword [byte esp + 8] ; VA=006AABBE
c3_at 0x9ba5, 2, mov dword [eax], edx ; VA=006AABC2
c3_at 0x9ba7, 5, call near 0x705944 ; VA=006AABC4
c3_at 0x9bac, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AABC9
c3_at 0x9baf, 3, mov eax, dword [byte eax + 0xc] ; VA=006AABCC
c3_at 0x9bb2, 3, add esp, strict byte 0x38 ; VA=006AABCF
c3_at 0x9bb5, 1, ret ; VA=006AABD2
opaque 0x9bb6, 0x2a9fd3, 0x1
c3_at 0x9bb7, 1, push ebp ; VA=006AABD4
c3_at 0x9bb8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AABD5
c3_at 0x9bba, 6, add esp, strict dword 0xffffff78 ; VA=006AABD7
c3_at 0x9bc0, 1, push ebx ; VA=006AABDD
c3_at 0x9bc1, 1, push esi ; VA=006AABDE
c3_at 0x9bc2, 5, call near 0x705944 ; VA=006AABDF
c3_at 0x9bc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AABE4
c3_at 0x9bca, 5, call near 0x710280 ; VA=006AABE7
c3_at 0x9bcf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AABEC
c3_at 0x9bd1, 3, lea eax, [byte ebp - 0x40] ; VA=006AABEE
c3_at 0x9bd4, 1, push eax ; VA=006AABF1
c3_at 0x9bd5, 5, call near 0x705944 ; VA=006AABF2
c3_at 0x9bda, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AABF7
c3_at 0x9bdd, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006AABFA
c3_at 0x9be0, 3, mov edx, dword [byte ebp + 8] ; VA=006AABFD
c3_at 0x9be3, 5, call near 0x716420 ; VA=006AAC00
c3_at 0x9be8, 3, lea edx, [byte ebp - 0x24] ; VA=006AAC05
c3_at 0x9beb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AAC08
c3_at 0x9bed, 5, call near 0x4ca428 ; VA=006AAC0A
c3_at 0x9bf2, 3, fld dword [byte ebp - 0x1c] ; VA=006AAC0F
c3_at 0x9bf5, 2, fchs ; VA=006AAC12
c3_at 0x9bf7, 3, fstp dword [byte ebp - 0x1c] ; VA=006AAC14
c3_at 0x9bfa, 1, wait ; VA=006AAC17
c3_at 0x9bfb, 2, push strict byte 0 ; VA=006AAC18
c3_at 0x9bfd, 3, lea edx, [byte ebp - 0x60] ; VA=006AAC1A
c3_at 0x9c00, 3, lea eax, [byte ebp - 0x40] ; VA=006AAC1D
c3_at 0x9c03, 5, call near 0x4a21c8 ; VA=006AAC20
c3_at 0x9c08, 3, lea eax, [byte ebp - 0x60] ; VA=006AAC25
c3_at 0x9c0b, 3, lea ecx, [byte ebp - 0x14] ; VA=006AAC28
c3_at 0x9c0e, 3, lea edx, [byte ebp - 0x24] ; VA=006AAC2B
c3_at 0x9c11, 5, call near 0x4a257c ; VA=006AAC2E
c3_at 0x9c16, 3, lea eax, [byte ebp - 0x14] ; VA=006AAC33
c3_at 0x9c19, 5, call near 0x4a3418 ; VA=006AAC36
c3_at 0x9c1e, 3, lea eax, [byte ebp - 0x50] ; VA=006AAC3B
c3_at 0x9c21, 1, push eax ; VA=006AAC3E
c3_at 0x9c22, 2, push strict byte 0 ; VA=006AAC3F
c3_at 0x9c24, 5, call near 0x705944 ; VA=006AAC41
c3_at 0x9c29, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAC46
c3_at 0x9c2c, 5, call near 0x7101f8 ; VA=006AAC49
c3_at 0x9c31, 3, lea ecx, [byte ebp - 0x14] ; VA=006AAC4E
c3_at 0x9c34, 3, lea edx, [byte ebp - 0x24] ; VA=006AAC51
c3_at 0x9c37, 2, mov esi, dword [eax] ; VA=006AAC54
c3_at 0x9c39, 3, call dword [byte esi + 0x64] ; VA=006AAC56
c3_at 0x9c3c, 2, c3rr 0x84, al, al ; test al, al ; VA=006AAC59
c3_at 0x9c3e, 6, jne near 0x6aad02 ; VA=006AAC5B
c3_at 0x9c44, 3, fld dword [byte ebp - 0x48] ; VA=006AAC61
c3_at 0x9c47, 2, fchs ; VA=006AAC64
c3_at 0x9c49, 3, fstp dword [byte ebp - 0x48] ; VA=006AAC66
c3_at 0x9c4c, 1, wait ; VA=006AAC69
c3_at 0x9c4d, 3, lea edx, [byte ebp - 0x60] ; VA=006AAC6A
c3_at 0x9c50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AAC6D
c3_at 0x9c52, 5, call near 0x4ca428 ; VA=006AAC6F
c3_at 0x9c57, 3, lea edx, [byte ebp - 0x60] ; VA=006AAC74
c3_at 0x9c5a, 3, lea ecx, [byte ebp - 0x34] ; VA=006AAC77
c3_at 0x9c5d, 3, lea eax, [byte ebp - 0x50] ; VA=006AAC7A
c3_at 0x9c60, 5, call near 0x4a257c ; VA=006AAC7D
c3_at 0x9c65, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAC82
c3_at 0x9c67, 3, mov dword [byte ebp - 0x30], eax ; VA=006AAC84
c3_at 0x9c6a, 3, lea eax, [byte ebp - 0x34] ; VA=006AAC87
c3_at 0x9c6d, 5, call near 0x4a3418 ; VA=006AAC8A
c3_at 0x9c72, 3, lea edx, [byte ebp - 0x6c] ; VA=006AAC8F
c3_at 0x9c75, 3, lea eax, [byte ebp - 0x50] ; VA=006AAC92
c3_at 0x9c78, 5, call near 0x4a215c ; VA=006AAC95
c3_at 0x9c7d, 3, lea eax, [byte ebp - 0x6c] ; VA=006AAC9A
c3_at 0x9c80, 1, push eax ; VA=006AAC9D
c3_at 0x9c81, 3, lea edx, [byte ebp - 0x60] ; VA=006AAC9E
c3_at 0x9c84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AACA1
c3_at 0x9c86, 5, call near 0x4ca428 ; VA=006AACA3
c3_at 0x9c8b, 3, lea eax, [byte ebp - 0x60] ; VA=006AACA8
c3_at 0x9c8e, 3, lea edx, [byte ebp - 0x78] ; VA=006AACAB
c3_at 0x9c91, 5, call near 0x4a215c ; VA=006AACAE
c3_at 0x9c96, 3, lea eax, [byte ebp - 0x78] ; VA=006AACB3
c3_at 0x9c99, 1, pop edx ; VA=006AACB6
c3_at 0x9c9a, 5, call near 0x5103e0 ; VA=006AACB7
c3_at 0x9c9f, 3, fstp dword [byte ebp - 4] ; VA=006AACBC
c3_at 0x9ca2, 1, wait ; VA=006AACBF
c3_at 0x9ca3, 3, lea edx, [byte ebp - 0x34] ; VA=006AACC0
c3_at 0x9ca6, 3, lea eax, [byte ebp - 0x14] ; VA=006AACC3
c3_at 0x9ca9, 5, call near 0x4a29e8 ; VA=006AACC6
c3_at 0x9cae, 3, fdivr dword [byte ebp - 4] ; VA=006AACCB
c3_at 0x9cb1, 3, fstp dword [byte ebp - 4] ; VA=006AACCE
c3_at 0x9cb4, 1, wait ; VA=006AACD1
c3_at 0x9cb5, 3, push dword [byte ebp - 4] ; VA=006AACD2
c3_at 0x9cb8, 3, lea edx, [byte ebp - 0x60] ; VA=006AACD5
c3_at 0x9cbb, 3, lea eax, [byte ebp - 0x14] ; VA=006AACD8
c3_at 0x9cbe, 5, call near 0x4a36cc ; VA=006AACDB
c3_at 0x9cc3, 3, lea eax, [byte ebp - 0x60] ; VA=006AACE0
c3_at 0x9cc6, 1, push eax ; VA=006AACE3
c3_at 0x9cc7, 6, lea edx, [dword ebp - 0x88] ; VA=006AACE4
c3_at 0x9ccd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AACEA
c3_at 0x9ccf, 5, call near 0x4ca428 ; VA=006AACEC
c3_at 0x9cd4, 6, lea eax, [dword ebp - 0x88] ; VA=006AACF1
c3_at 0x9cda, 3, lea ecx, [byte ebp - 0x50] ; VA=006AACF7
c3_at 0x9cdd, 1, pop edx ; VA=006AACFA
c3_at 0x9cde, 5, call near 0x4a238c ; VA=006AACFB
c3_at 0x9ce3, 2, jmp short 0x6aad0b ; VA=006AAD00
c3_at 0x9ce5, 3, fld dword [byte ebp - 0x48] ; VA=006AAD02
c3_at 0x9ce8, 2, fchs ; VA=006AAD05
c3_at 0x9cea, 3, fstp dword [byte ebp - 0x48] ; VA=006AAD07
c3_at 0x9ced, 1, wait ; VA=006AAD0A
c3_at 0x9cee, 3, mov eax, dword [byte ebp + 0x10] ; VA=006AAD0B
c3_at 0x9cf1, 3, mov edx, dword [byte ebp - 0x50] ; VA=006AAD0E
c3_at 0x9cf4, 2, mov dword [eax], edx ; VA=006AAD11
c3_at 0x9cf6, 3, mov eax, dword [byte ebp + 0x14] ; VA=006AAD13
c3_at 0x9cf9, 3, mov edx, dword [byte ebp - 0x4c] ; VA=006AAD16
c3_at 0x9cfc, 2, mov dword [eax], edx ; VA=006AAD19
c3_at 0x9cfe, 3, mov eax, dword [byte ebp + 0x18] ; VA=006AAD1B
c3_at 0x9d01, 3, mov edx, dword [byte ebp - 0x48] ; VA=006AAD1E
c3_at 0x9d04, 2, mov dword [eax], edx ; VA=006AAD21
c3_at 0x9d06, 1, pop esi ; VA=006AAD23
c3_at 0x9d07, 1, pop ebx ; VA=006AAD24
c3_at 0x9d08, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AAD25
c3_at 0x9d0a, 1, pop ebp ; VA=006AAD27
c3_at 0x9d0b, 3, ret 0x14 ; VA=006AAD28
opaque 0x9d0e, 0x2aa12b, 0x1
c3_at 0x9d0f, 3, add esp, strict byte -0x1c ; VA=006AAD2C
c3_at 0x9d12, 5, call near 0x705944 ; VA=006AAD2F
c3_at 0x9d17, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAD34
c3_at 0x9d1a, 5, call near 0x710280 ; VA=006AAD37
c3_at 0x9d1f, 4, lea edx, [byte esp + 0xc] ; VA=006AAD3C
c3_at 0x9d23, 5, call near 0x4ca428 ; VA=006AAD40
c3_at 0x9d28, 4, lea eax, [byte esp + 0xc] ; VA=006AAD45
c3_at 0x9d2c, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=006AAD49
c3_at 0x9d2e, 5, call near 0x4a215c ; VA=006AAD4B
c3_at 0x9d33, 1, push esp ; VA=006AAD50
c3_at 0x9d34, 5, call near 0x705944 ; VA=006AAD51
c3_at 0x9d39, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAD56
c3_at 0x9d3c, 5, call near 0x710238 ; VA=006AAD59
c3_at 0x9d41, 1, push eax ; VA=006AAD5E
c3_at 0x9d42, 5, call near 0x705944 ; VA=006AAD5F
c3_at 0x9d47, 3, mov edx, dword [byte eax + 0x5c] ; VA=006AAD64
c3_at 0x9d4a, 1, pop eax ; VA=006AAD67
c3_at 0x9d4b, 1, pop ecx ; VA=006AAD68
c3_at 0x9d4c, 5, call near 0x8216cc ; VA=006AAD69
c3_at 0x9d51, 3, add esp, strict byte 0x1c ; VA=006AAD6E
c3_at 0x9d54, 1, ret ; VA=006AAD71
opaque 0x9d55, 0x2aa172, 0x2
c3_at 0x9d57, 1, push ebp ; VA=006AAD74
c3_at 0x9d58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AAD75
c3_at 0x9d5a, 1, push ebx ; VA=006AAD77
c3_at 0x9d5b, 3, mov ebx, dword [byte ebp + 8] ; VA=006AAD78
c3_at 0x9d5e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AAD7B
c3_at 0x9d60, 2, jl short 0x6aad8c ; VA=006AAD7D
c3_at 0x9d62, 5, call near 0x705944 ; VA=006AAD7F
c3_at 0x9d67, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAD84
c3_at 0x9d6a, 3, cmp ebx, dword [byte eax + 0xc] ; VA=006AAD87
c3_at 0x9d6d, 2, jl short 0x6aad90 ; VA=006AAD8A
c3_at 0x9d6f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAD8C
c3_at 0x9d71, 2, jmp short 0x6aad9f ; VA=006AAD8E
c3_at 0x9d73, 5, call near 0x705944 ; VA=006AAD90
c3_at 0x9d78, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAD95
c3_at 0x9d7b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AAD98
c3_at 0x9d7d, 5, call near 0x89df30 ; VA=006AAD9A
c3_at 0x9d82, 1, pop ebx ; VA=006AAD9F
c3_at 0x9d83, 1, pop ebp ; VA=006AADA0
c3_at 0x9d84, 3, ret 4 ; VA=006AADA1
c3_at 0x9d87, 5, call near 0x705944 ; VA=006AADA4
c3_at 0x9d8c, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AADA9
c3_at 0x9d8f, 3, mov eax, dword [byte eax + 0xc] ; VA=006AADAC
c3_at 0x9d92, 1, ret ; VA=006AADAF
c3_at 0x9d93, 5, call near 0x705944 ; VA=006AADB0
c3_at 0x9d98, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AADB5
c3_at 0x9d9c, 2, je short 0x6aadd1 ; VA=006AADB9
c3_at 0x9d9e, 5, call near 0x705944 ; VA=006AADBB
c3_at 0x9da3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AADC0
c3_at 0x9da6, 3, mov eax, dword [byte eax + 0x68] ; VA=006AADC3
c3_at 0x9da9, 6, mov eax, dword [dword eax + 0xf0] ; VA=006AADC6
c3_at 0x9daf, 2, mov edx, dword [eax] ; VA=006AADCC
c3_at 0x9db1, 3, call dword [byte edx + 0xc] ; VA=006AADCE
c3_at 0x9db4, 1, ret ; VA=006AADD1
opaque 0x9db5, 0x2aa1d2, 0x2
c3_at 0x9db7, 3, add esp, strict byte -0x50 ; VA=006AADD4
c3_at 0x9dba, 5, call near 0x705944 ; VA=006AADD7
c3_at 0x9dbf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AADDC
c3_at 0x9dc2, 4, cmp dword [byte eax + 0x68], strict byte 0 ; VA=006AADDF
c3_at 0x9dc6, 6, je near 0x6aaecf ; VA=006AADE3
c3_at 0x9dcc, 5, call near 0x705944 ; VA=006AADE9
c3_at 0x9dd1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AADEE
c3_at 0x9dd4, 5, call near 0x710280 ; VA=006AADF1
c3_at 0x9dd9, 4, lea edx, [byte esp + 0x28] ; VA=006AADF6
c3_at 0x9ddd, 5, call near 0x4ca428 ; VA=006AADFA
c3_at 0x9de2, 4, lea eax, [byte esp + 0x28] ; VA=006AADFF
c3_at 0x9de6, 4, lea edx, [byte esp + 4] ; VA=006AAE03
c3_at 0x9dea, 5, call near 0x4a215c ; VA=006AAE07
c3_at 0x9def, 4, lea eax, [byte esp + 0x10] ; VA=006AAE0C
c3_at 0x9df3, 1, push eax ; VA=006AAE10
c3_at 0x9df4, 5, call near 0x705944 ; VA=006AAE11
c3_at 0x9df9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAE16
c3_at 0x9dfc, 3, mov eax, dword [byte eax + 0x54] ; VA=006AAE19
c3_at 0x9dff, 5, call near 0x57c968 ; VA=006AAE1C
c3_at 0x9e04, 1, push eax ; VA=006AAE21
c3_at 0x9e05, 5, call near 0x705944 ; VA=006AAE22
c3_at 0x9e0a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAE27
c3_at 0x9e0d, 6, mov eax, dword [dword eax + 0x98] ; VA=006AAE2A
c3_at 0x9e13, 1, push eax ; VA=006AAE30
c3_at 0x9e14, 5, call near 0x705944 ; VA=006AAE31
c3_at 0x9e19, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAE36
c3_at 0x9e1c, 6, mov edx, dword [dword eax + 0x94] ; VA=006AAE39
c3_at 0x9e22, 1, pop ecx ; VA=006AAE3F
c3_at 0x9e23, 1, pop eax ; VA=006AAE40
c3_at 0x9e24, 5, call near 0x4d1b94 ; VA=006AAE41
c3_at 0x9e29, 5, call near 0x705944 ; VA=006AAE46
c3_at 0x9e2e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAE4B
c3_at 0x9e31, 5, call near 0x710280 ; VA=006AAE4E
c3_at 0x9e36, 6, push dword [dword eax + 0xa4] ; VA=006AAE53
c3_at 0x9e3c, 4, lea ecx, [byte esp + 0x48] ; VA=006AAE59
c3_at 0x9e40, 4, lea edx, [byte esp + 0x14] ; VA=006AAE5D
c3_at 0x9e44, 4, lea eax, [byte esp + 8] ; VA=006AAE61
c3_at 0x9e48, 5, call near 0x510528 ; VA=006AAE65
c3_at 0x9e4d, 4, lea edx, [byte esp + 0x48] ; VA=006AAE6A
c3_at 0x9e51, 4, lea ecx, [byte esp + 0x3c] ; VA=006AAE6E
c3_at 0x9e55, 4, lea eax, [byte esp + 8] ; VA=006AAE72
c3_at 0x9e59, 5, call near 0x4a27a4 ; VA=006AAE76
c3_at 0x9e5e, 4, mov eax, dword [byte esp + 0x38] ; VA=006AAE7B
c3_at 0x9e62, 4, mov dword [byte esp + 0x10], eax ; VA=006AAE7F
c3_at 0x9e66, 4, mov eax, dword [byte esp + 0x3c] ; VA=006AAE83
c3_at 0x9e6a, 4, mov dword [byte esp + 0x14], eax ; VA=006AAE87
c3_at 0x9e6e, 4, mov eax, dword [byte esp + 0x40] ; VA=006AAE8B
c3_at 0x9e72, 4, mov dword [byte esp + 0x18], eax ; VA=006AAE8F
c3_at 0x9e76, 4, lea eax, [byte esp + 0x10] ; VA=006AAE93
c3_at 0x9e7a, 1, push eax ; VA=006AAE97
c3_at 0x9e7b, 4, lea eax, [byte esp + 4] ; VA=006AAE98
c3_at 0x9e7f, 1, push eax ; VA=006AAE9C
c3_at 0x9e80, 4, lea eax, [byte esp + 0x24] ; VA=006AAE9D
c3_at 0x9e84, 1, push eax ; VA=006AAEA1
c3_at 0x9e85, 5, call near 0x705944 ; VA=006AAEA2
c3_at 0x9e8a, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAEA7
c3_at 0x9e8d, 1, push eax ; VA=006AAEAA
c3_at 0x9e8e, 5, call near 0x705944 ; VA=006AAEAB
c3_at 0x9e93, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAEB0
c3_at 0x9e96, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAEB3
c3_at 0x9e99, 4, lea ecx, [byte esp + 0x14] ; VA=006AAEB6
c3_at 0x9e9d, 1, pop edx ; VA=006AAEBA
c3_at 0x9e9e, 5, call near 0x73fa38 ; VA=006AAEBB
c3_at 0x9ea3, 4, cmp dword [esp], strict byte 0 ; VA=006AAEC0
c3_at 0x9ea7, 2, je short 0x6aaecb ; VA=006AAEC4
c3_at 0x9ea9, 3, mov eax, dword [esp] ; VA=006AAEC6
c3_at 0x9eac, 2, jmp short 0x6aaed1 ; VA=006AAEC9
c3_at 0x9eae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAECB
c3_at 0x9eb0, 2, jmp short 0x6aaed1 ; VA=006AAECD
c3_at 0x9eb2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAECF
c3_at 0x9eb4, 3, add esp, strict byte 0x50 ; VA=006AAED1
c3_at 0x9eb7, 1, ret ; VA=006AAED4
opaque 0x9eb8, 0x2aa2d5, 0x3
c3_at 0x9ebb, 1, push ebp ; VA=006AAED8
c3_at 0x9ebc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AAED9
c3_at 0x9ebe, 3, add esp, strict byte -0x28 ; VA=006AAEDB
c3_at 0x9ec1, 5, call near 0x705944 ; VA=006AAEDE
c3_at 0x9ec6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAEE3
c3_at 0x9ec9, 4, cmp dword [byte eax + 0x68], strict byte 0 ; VA=006AAEE6
c3_at 0x9ecd, 6, je near 0x6aaf76 ; VA=006AAEEA
c3_at 0x9ed3, 3, mov eax, dword [byte ebp + 8] ; VA=006AAEF0
c3_at 0x9ed6, 3, mov dword [byte ebp - 0x10], eax ; VA=006AAEF3
c3_at 0x9ed9, 3, mov eax, dword [byte ebp + 0xc] ; VA=006AAEF6
c3_at 0x9edc, 3, mov dword [byte ebp - 0xc], eax ; VA=006AAEF9
c3_at 0x9edf, 3, mov eax, dword [byte ebp + 0x10] ; VA=006AAEFC
c3_at 0x9ee2, 3, mov dword [byte ebp - 8], eax ; VA=006AAEFF
c3_at 0x9ee5, 3, mov eax, dword [byte ebp + 0x14] ; VA=006AAF02
c3_at 0x9ee8, 3, mov dword [byte ebp - 0x1c], eax ; VA=006AAF05
c3_at 0x9eeb, 3, mov eax, dword [byte ebp + 0x18] ; VA=006AAF08
c3_at 0x9eee, 3, mov dword [byte ebp - 0x18], eax ; VA=006AAF0B
c3_at 0x9ef1, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006AAF0E
c3_at 0x9ef4, 3, mov dword [byte ebp - 0x14], eax ; VA=006AAF11
c3_at 0x9ef7, 3, mov eax, dword [byte ebp - 0x1c] ; VA=006AAF14
c3_at 0x9efa, 3, mov dword [byte ebp - 0x28], eax ; VA=006AAF17
c3_at 0x9efd, 3, mov eax, dword [byte ebp - 0x18] ; VA=006AAF1A
c3_at 0x9f00, 3, mov dword [byte ebp - 0x24], eax ; VA=006AAF1D
c3_at 0x9f03, 3, mov eax, dword [byte ebp - 0x14] ; VA=006AAF20
c3_at 0x9f06, 3, mov dword [byte ebp - 0x20], eax ; VA=006AAF23
c3_at 0x9f09, 3, lea eax, [byte ebp - 0x1c] ; VA=006AAF26
c3_at 0x9f0c, 1, push eax ; VA=006AAF29
c3_at 0x9f0d, 3, lea eax, [byte ebp - 4] ; VA=006AAF2A
c3_at 0x9f10, 1, push eax ; VA=006AAF2D
c3_at 0x9f11, 3, lea eax, [byte ebp - 0x28] ; VA=006AAF2E
c3_at 0x9f14, 1, push eax ; VA=006AAF31
c3_at 0x9f15, 5, call near 0x705944 ; VA=006AAF32
c3_at 0x9f1a, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AAF37
c3_at 0x9f1d, 1, push eax ; VA=006AAF3A
c3_at 0x9f1e, 5, call near 0x705944 ; VA=006AAF3B
c3_at 0x9f23, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAF40
c3_at 0x9f26, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAF43
c3_at 0x9f29, 3, lea ecx, [byte ebp - 0x10] ; VA=006AAF46
c3_at 0x9f2c, 1, pop edx ; VA=006AAF49
c3_at 0x9f2d, 5, call near 0x73fa38 ; VA=006AAF4A
c3_at 0x9f32, 3, mov eax, dword [byte ebp + 0x20] ; VA=006AAF4F
c3_at 0x9f35, 3, mov edx, dword [byte ebp - 0x28] ; VA=006AAF52
c3_at 0x9f38, 2, mov dword [eax], edx ; VA=006AAF55
c3_at 0x9f3a, 3, mov eax, dword [byte ebp + 0x24] ; VA=006AAF57
c3_at 0x9f3d, 3, mov edx, dword [byte ebp - 0x24] ; VA=006AAF5A
c3_at 0x9f40, 2, mov dword [eax], edx ; VA=006AAF5D
c3_at 0x9f42, 3, mov eax, dword [byte ebp + 0x28] ; VA=006AAF5F
c3_at 0x9f45, 3, mov edx, dword [byte ebp - 0x20] ; VA=006AAF62
c3_at 0x9f48, 2, mov dword [eax], edx ; VA=006AAF65
c3_at 0x9f4a, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006AAF67
c3_at 0x9f4e, 2, je short 0x6aaf72 ; VA=006AAF6B
c3_at 0x9f50, 3, mov eax, dword [byte ebp - 4] ; VA=006AAF6D
c3_at 0x9f53, 2, jmp short 0x6aaf78 ; VA=006AAF70
c3_at 0x9f55, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAF72
c3_at 0x9f57, 2, jmp short 0x6aaf78 ; VA=006AAF74
c3_at 0x9f59, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAF76
c3_at 0x9f5b, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AAF78
c3_at 0x9f5d, 1, pop ebp ; VA=006AAF7A
c3_at 0x9f5e, 3, ret 0x24 ; VA=006AAF7B
opaque 0x9f61, 0x2aa37e, 0x2
c3_at 0x9f63, 5, call near 0x705944 ; VA=006AAF80
c3_at 0x9f68, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAF85
c3_at 0x9f6b, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAF88
c3_at 0x9f6e, 7, cmp dword [dword eax + 0x150], strict byte 0 ; VA=006AAF8B
c3_at 0x9f75, 2, je short 0x6aafa6 ; VA=006AAF92
c3_at 0x9f77, 5, call near 0x705944 ; VA=006AAF94
c3_at 0x9f7c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAF99
c3_at 0x9f7f, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAF9C
c3_at 0x9f82, 6, mov eax, dword [dword eax + 0x150] ; VA=006AAF9F
c3_at 0x9f88, 1, ret ; VA=006AAFA5
c3_at 0x9f89, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AAFA6
c3_at 0x9f8b, 1, ret ; VA=006AAFA8
opaque 0x9f8c, 0x2aa3a9, 0x3
c3_at 0x9f8f, 1, push ebp ; VA=006AAFAC
c3_at 0x9f90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AAFAD
c3_at 0x9f92, 5, call near 0x705944 ; VA=006AAFAF
c3_at 0x9f97, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAFB4
c3_at 0x9f9a, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAFB7
c3_at 0x9f9d, 6, mov eax, dword [dword eax + 0x154] ; VA=006AAFBA
c3_at 0x9fa3, 3, mov edx, dword [byte ebp + 8] ; VA=006AAFC0
c3_at 0x9fa6, 2, mov dword [edx], eax ; VA=006AAFC3
c3_at 0x9fa8, 5, call near 0x705944 ; VA=006AAFC5
c3_at 0x9fad, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAFCA
c3_at 0x9fb0, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAFCD
c3_at 0x9fb3, 6, mov eax, dword [dword eax + 0x158] ; VA=006AAFD0
c3_at 0x9fb9, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AAFD6
c3_at 0x9fbc, 2, mov dword [edx], eax ; VA=006AAFD9
c3_at 0x9fbe, 5, call near 0x705944 ; VA=006AAFDB
c3_at 0x9fc3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAFE0
c3_at 0x9fc6, 3, mov eax, dword [byte eax + 0x68] ; VA=006AAFE3
c3_at 0x9fc9, 6, mov eax, dword [dword eax + 0x15c] ; VA=006AAFE6
c3_at 0x9fcf, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AAFEC
c3_at 0x9fd2, 2, mov dword [edx], eax ; VA=006AAFEF
c3_at 0x9fd4, 1, pop ebp ; VA=006AAFF1
c3_at 0x9fd5, 3, ret 0xc ; VA=006AAFF2
opaque 0x9fd8, 0x2aa3f5, 0x3
c3_at 0x9fdb, 5, call near 0x705944 ; VA=006AAFF8
c3_at 0x9fe0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AAFFD
c3_at 0x9fe3, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB000
c3_at 0x9fe6, 5, call near 0x742070 ; VA=006AB003
c3_at 0x9feb, 6, mov al, byte [dword eax + 0xf6] ; VA=006AB008
c3_at 0x9ff1, 1, ret ; VA=006AB00E
opaque 0x9ff2, 0x2aa40f, 0x1
c3_at 0x9ff3, 1, push ebp ; VA=006AB010
c3_at 0x9ff4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB011
c3_at 0x9ff6, 5, call near 0x705944 ; VA=006AB013
c3_at 0x9ffb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB018
c3_at 0x9ffe, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB01B
c3_at 0xa001, 5, call near 0x742070 ; VA=006AB01E
c3_at 0xa006, 3, mov dl, byte [byte ebp + 8] ; VA=006AB023
c3_at 0xa009, 6, mov byte [dword eax + 0xf6], dl ; VA=006AB026
c3_at 0xa00f, 1, pop ebp ; VA=006AB02C
c3_at 0xa010, 3, ret 4 ; VA=006AB02D
c3_at 0xa013, 1, push ecx ; VA=006AB030
c3_at 0xa014, 5, call near 0x705944 ; VA=006AB031
c3_at 0xa019, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB036
c3_at 0xa01c, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB039
c3_at 0xa01f, 5, call near 0x742070 ; VA=006AB03C
c3_at 0xa024, 6, mov eax, dword [dword eax + 0xe4] ; VA=006AB041
c3_at 0xa02a, 3, mov dword [esp], eax ; VA=006AB047
c3_at 0xa02d, 3, fld dword [esp] ; VA=006AB04A
c3_at 0xa030, 1, pop edx ; VA=006AB04D
c3_at 0xa031, 1, ret ; VA=006AB04E
opaque 0xa032, 0x2aa44f, 0x1
c3_at 0xa033, 1, push ebp ; VA=006AB050
c3_at 0xa034, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB051
c3_at 0xa036, 3, push dword [byte ebp + 8] ; VA=006AB053
c3_at 0xa039, 5, call near 0x705944 ; VA=006AB056
c3_at 0xa03e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB05B
c3_at 0xa041, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB05E
c3_at 0xa044, 5, call near 0x742070 ; VA=006AB061
c3_at 0xa049, 5, call near 0x795d64 ; VA=006AB066
c3_at 0xa04e, 1, pop ebp ; VA=006AB06B
c3_at 0xa04f, 3, ret 4 ; VA=006AB06C
opaque 0xa052, 0x2aa46f, 0x1
c3_at 0xa053, 1, push ecx ; VA=006AB070
c3_at 0xa054, 5, call near 0x705944 ; VA=006AB071
c3_at 0xa059, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB076
c3_at 0xa05c, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB079
c3_at 0xa05f, 5, call near 0x742070 ; VA=006AB07C
c3_at 0xa064, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AB081
c3_at 0xa06a, 3, mov dword [esp], eax ; VA=006AB087
c3_at 0xa06d, 3, fld dword [esp] ; VA=006AB08A
c3_at 0xa070, 1, pop edx ; VA=006AB08D
c3_at 0xa071, 1, ret ; VA=006AB08E
opaque 0xa072, 0x2aa48f, 0x1
c3_at 0xa073, 1, push ebp ; VA=006AB090
c3_at 0xa074, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB091
c3_at 0xa076, 3, push dword [byte ebp + 8] ; VA=006AB093
c3_at 0xa079, 5, call near 0x705944 ; VA=006AB096
c3_at 0xa07e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB09B
c3_at 0xa081, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB09E
c3_at 0xa084, 5, call near 0x742070 ; VA=006AB0A1
c3_at 0xa089, 5, call near 0x795dc0 ; VA=006AB0A6
c3_at 0xa08e, 1, pop ebp ; VA=006AB0AB
c3_at 0xa08f, 3, ret 4 ; VA=006AB0AC
opaque 0xa092, 0x2aa4af, 0x1
c3_at 0xa093, 5, call near 0x705944 ; VA=006AB0B0
c3_at 0xa098, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB0B5
c3_at 0xa09b, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB0B8
c3_at 0xa09e, 5, call near 0x742070 ; VA=006AB0BB
c3_at 0xa0a3, 6, mov al, byte [dword eax + 0x10d] ; VA=006AB0C0
c3_at 0xa0a9, 1, ret ; VA=006AB0C6
opaque 0xa0aa, 0x2aa4c7, 0x1
c3_at 0xa0ab, 1, push ebp ; VA=006AB0C8
c3_at 0xa0ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB0C9
c3_at 0xa0ae, 5, call near 0x705944 ; VA=006AB0CB
c3_at 0xa0b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB0D0
c3_at 0xa0b6, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB0D3
c3_at 0xa0b9, 5, call near 0x742070 ; VA=006AB0D6
c3_at 0xa0be, 3, mov dl, byte [byte ebp + 8] ; VA=006AB0DB
c3_at 0xa0c1, 6, mov byte [dword eax + 0x10d], dl ; VA=006AB0DE
c3_at 0xa0c7, 1, pop ebp ; VA=006AB0E4
c3_at 0xa0c8, 3, ret 4 ; VA=006AB0E5
c3_at 0xa0cb, 1, push ebp ; VA=006AB0E8
c3_at 0xa0cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB0E9
c3_at 0xa0ce, 5, call near 0x705944 ; VA=006AB0EB
c3_at 0xa0d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB0F0
c3_at 0xa0d6, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB0F3
c3_at 0xa0d9, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB0F6
c3_at 0xa0e0, 2, je short 0x6ab128 ; VA=006AB0FD
c3_at 0xa0e2, 5, call near 0x705944 ; VA=006AB0FF
c3_at 0xa0e7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB104
c3_at 0xa0ea, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB107
c3_at 0xa0ed, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB10A
c3_at 0xa0f3, 3, mov edx, dword [byte ebp + 8] ; VA=006AB110
c3_at 0xa0f6, 3, mov ecx, dword [byte eax + 0x10] ; VA=006AB113
c3_at 0xa0f9, 2, mov dword [edx], ecx ; VA=006AB116
c3_at 0xa0fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB118
c3_at 0xa0fe, 3, mov ecx, dword [byte eax + 0x14] ; VA=006AB11B
c3_at 0xa101, 2, mov dword [edx], ecx ; VA=006AB11E
c3_at 0xa103, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AB120
c3_at 0xa106, 3, mov eax, dword [byte eax + 0x18] ; VA=006AB123
c3_at 0xa109, 2, mov dword [edx], eax ; VA=006AB126
c3_at 0xa10b, 1, pop ebp ; VA=006AB128
c3_at 0xa10c, 3, ret 0xc ; VA=006AB129
c3_at 0xa10f, 1, push ebp ; VA=006AB12C
c3_at 0xa110, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB12D
c3_at 0xa112, 3, add esp, strict byte -0x10 ; VA=006AB12F
c3_at 0xa115, 5, call near 0x705944 ; VA=006AB132
c3_at 0xa11a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB137
c3_at 0xa11d, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB13A
c3_at 0xa120, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB13D
c3_at 0xa127, 2, je short 0x6ab175 ; VA=006AB144
c3_at 0xa129, 3, push dword [byte ebp + 8] ; VA=006AB146
c3_at 0xa12c, 2, push strict byte 0 ; VA=006AB149
c3_at 0xa12e, 3, push dword [byte ebp + 0xc] ; VA=006AB14B
c3_at 0xa131, 3, lea eax, [byte ebp - 0x10] ; VA=006AB14E
c3_at 0xa134, 5, call near 0x4a2144 ; VA=006AB151
c3_at 0xa139, 5, call near 0x705944 ; VA=006AB156
c3_at 0xa13e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB15B
c3_at 0xa141, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB15E
c3_at 0xa144, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB161
c3_at 0xa14a, 3, lea edx, [byte ebp - 0x10] ; VA=006AB167
c3_at 0xa14d, 5, call near 0x792458 ; VA=006AB16A
c3_at 0xa152, 3, fstp dword [byte ebp - 4] ; VA=006AB16F
c3_at 0xa155, 1, wait ; VA=006AB172
c3_at 0xa156, 2, jmp short 0x6ab17a ; VA=006AB173
c3_at 0xa158, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB175
c3_at 0xa15a, 3, mov dword [byte ebp - 4], eax ; VA=006AB177
c3_at 0xa15d, 3, fld dword [byte ebp - 4] ; VA=006AB17A
c3_at 0xa160, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AB17D
c3_at 0xa162, 1, pop ebp ; VA=006AB17F
c3_at 0xa163, 3, ret 8 ; VA=006AB180
opaque 0xa166, 0x2aa583, 0x1
c3_at 0xa167, 1, push ebp ; VA=006AB184
c3_at 0xa168, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB185
c3_at 0xa16a, 3, add esp, strict byte -0xc ; VA=006AB187
c3_at 0xa16d, 1, push ebx ; VA=006AB18A
c3_at 0xa16e, 1, push esi ; VA=006AB18B
c3_at 0xa16f, 3, mov esi, dword [byte ebp + 0x10] ; VA=006AB18C
c3_at 0xa172, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006AB18F
c3_at 0xa175, 5, call near 0x705944 ; VA=006AB192
c3_at 0xa17a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB197
c3_at 0xa17d, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB19A
c3_at 0xa180, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB19D
c3_at 0xa187, 2, je short 0x6ab1ce ; VA=006AB1A4
c3_at 0xa189, 3, push dword [byte ebp + 8] ; VA=006AB1A6
c3_at 0xa18c, 5, call near 0x705944 ; VA=006AB1A9
c3_at 0xa191, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB1AE
c3_at 0xa194, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB1B1
c3_at 0xa197, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB1B4
c3_at 0xa19d, 3, lea edx, [byte ebp - 0xc] ; VA=006AB1BA
c3_at 0xa1a0, 5, call near 0x7924e0 ; VA=006AB1BD
c3_at 0xa1a5, 3, mov eax, dword [byte ebp - 0xc] ; VA=006AB1C2
c3_at 0xa1a8, 2, mov dword [ebx], eax ; VA=006AB1C5
c3_at 0xa1aa, 3, mov eax, dword [byte ebp - 4] ; VA=006AB1C7
c3_at 0xa1ad, 2, mov dword [esi], eax ; VA=006AB1CA
c3_at 0xa1af, 2, jmp short 0x6ab1d6 ; VA=006AB1CC
c3_at 0xa1b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB1CE
c3_at 0xa1b3, 2, mov dword [ebx], eax ; VA=006AB1D0
c3_at 0xa1b5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB1D2
c3_at 0xa1b7, 2, mov dword [esi], eax ; VA=006AB1D4
c3_at 0xa1b9, 1, pop esi ; VA=006AB1D6
c3_at 0xa1ba, 1, pop ebx ; VA=006AB1D7
c3_at 0xa1bb, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AB1D8
c3_at 0xa1bd, 1, pop ebp ; VA=006AB1DA
c3_at 0xa1be, 3, ret 0xc ; VA=006AB1DB
opaque 0xa1c1, 0x2aa5de, 0x2
c3_at 0xa1c3, 5, call near 0x705944 ; VA=006AB1E0
c3_at 0xa1c8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB1E5
c3_at 0xa1cb, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB1E8
c3_at 0xa1ce, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB1EB
c3_at 0xa1d5, 2, je short 0x6ab20c ; VA=006AB1F2
c3_at 0xa1d7, 5, call near 0x705944 ; VA=006AB1F4
c3_at 0xa1dc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB1F9
c3_at 0xa1df, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB1FC
c3_at 0xa1e2, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB1FF
c3_at 0xa1e8, 3, mov eax, dword [byte eax + 0x38] ; VA=006AB205
c3_at 0xa1eb, 3, mov eax, dword [byte eax + 0x14] ; VA=006AB208
c3_at 0xa1ee, 1, ret ; VA=006AB20B
c3_at 0xa1ef, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB20C
c3_at 0xa1f1, 1, ret ; VA=006AB20E
opaque 0xa1f2, 0x2aa60f, 0x1
c3_at 0xa1f3, 1, push ebp ; VA=006AB210
c3_at 0xa1f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB211
c3_at 0xa1f6, 5, call near 0x705944 ; VA=006AB213
c3_at 0xa1fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB218
c3_at 0xa1fe, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB21B
c3_at 0xa201, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB21E
c3_at 0xa208, 2, je short 0x6ab241 ; VA=006AB225
c3_at 0xa20a, 5, call near 0x705944 ; VA=006AB227
c3_at 0xa20f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB22C
c3_at 0xa212, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB22F
c3_at 0xa215, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB232
c3_at 0xa21b, 3, mov eax, dword [byte eax + 0x38] ; VA=006AB238
c3_at 0xa21e, 3, mov edx, dword [byte ebp + 8] ; VA=006AB23B
c3_at 0xa221, 3, mov dword [byte eax + 0x14], edx ; VA=006AB23E
c3_at 0xa224, 1, pop ebp ; VA=006AB241
c3_at 0xa225, 3, ret 4 ; VA=006AB242
opaque 0xa228, 0x2aa645, 0x3
c3_at 0xa22b, 1, push ebp ; VA=006AB248
c3_at 0xa22c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB249
c3_at 0xa22e, 1, push ebx ; VA=006AB24B
c3_at 0xa22f, 1, push esi ; VA=006AB24C
c3_at 0xa230, 3, mov esi, dword [byte ebp + 8] ; VA=006AB24D
c3_at 0xa233, 5, call near 0x705944 ; VA=006AB250
c3_at 0xa238, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB255
c3_at 0xa23b, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB258
c3_at 0xa23e, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB25B
c3_at 0xa245, 2, je short 0x6ab291 ; VA=006AB262
c3_at 0xa247, 5, call near 0x705944 ; VA=006AB264
c3_at 0xa24c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB269
c3_at 0xa24f, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB26C
c3_at 0xa252, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB26F
c3_at 0xa258, 3, mov eax, dword [byte eax + 0x38] ; VA=006AB275
c3_at 0xa25b, 3, mov bl, byte [byte eax + 0x28] ; VA=006AB278
c3_at 0xa25e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AB27B
c3_at 0xa260, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AB27D
c3_at 0xa262, 2, c3rr 0x8a, dl, bl ; mov dl, bl ; VA=006AB27F
c3_at 0xa264, 6, mov ecx, dword [dword 0x8fbde0] ; VA=006AB281
c3_at 0xa26a, 3, mov edx, dword [ecx + edx*4] ; VA=006AB287
c3_at 0xa26d, 5, call near 0x405454 ; VA=006AB28A
c3_at 0xa272, 2, jmp short 0x6ab298 ; VA=006AB28F
c3_at 0xa274, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AB291
c3_at 0xa276, 5, call near 0x405400 ; VA=006AB293
c3_at 0xa27b, 1, pop esi ; VA=006AB298
c3_at 0xa27c, 1, pop ebx ; VA=006AB299
c3_at 0xa27d, 1, pop ebp ; VA=006AB29A
c3_at 0xa27e, 3, ret 4 ; VA=006AB29B
opaque 0xa281, 0x2aa69e, 0x2
c3_at 0xa283, 1, push ebp ; VA=006AB2A0
c3_at 0xa284, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB2A1
c3_at 0xa286, 1, push ebx ; VA=006AB2A3
c3_at 0xa287, 3, mov eax, dword [byte ebp + 8] ; VA=006AB2A4
c3_at 0xa28a, 5, call near 0x4058b0 ; VA=006AB2A7
c3_at 0xa28f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB2AC
c3_at 0xa291, 1, push ebp ; VA=006AB2AE
c3_at 0xa292, 5, push strict dword 0x6ab313 ; VA=006AB2AF
c3_at 0xa297, 3, push dword fs:[eax] ; VA=006AB2B4
c3_at 0xa29a, 3, mov dword fs:[eax], esp ; VA=006AB2B7
c3_at 0xa29d, 5, call near 0x705944 ; VA=006AB2BA
c3_at 0xa2a2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB2BF
c3_at 0xa2a5, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB2C2
c3_at 0xa2a8, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006AB2C5
c3_at 0xa2af, 2, je short 0x6ab2fd ; VA=006AB2CC
c3_at 0xa2b1, 5, call near 0x705944 ; VA=006AB2CE
c3_at 0xa2b6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB2D3
c3_at 0xa2b9, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB2D6
c3_at 0xa2bc, 6, mov eax, dword [dword eax + 0x120] ; VA=006AB2D9
c3_at 0xa2c2, 3, mov ebx, dword [byte eax + 0x38] ; VA=006AB2DF
c3_at 0xa2c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB2E2
c3_at 0xa2c7, 3, mov al, byte [byte ebx + 0x28] ; VA=006AB2E4
c3_at 0xa2ca, 1, push eax ; VA=006AB2E7
c3_at 0xa2cb, 5, mov eax, dword [dword 0x8fbde0] ; VA=006AB2E8
c3_at 0xa2d0, 3, mov ecx, dword [byte ebp + 8] ; VA=006AB2ED
c3_at 0xa2d3, 5, mov edx, strict dword 7 ; VA=006AB2F0
c3_at 0xa2d8, 5, call near 0x895358 ; VA=006AB2F5
c3_at 0xa2dd, 3, mov byte [byte ebx + 0x28], al ; VA=006AB2FA
c3_at 0xa2e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB2FD
c3_at 0xa2e2, 1, pop edx ; VA=006AB2FF
c3_at 0xa2e3, 1, pop ecx ; VA=006AB300
c3_at 0xa2e4, 1, pop ecx ; VA=006AB301
c3_at 0xa2e5, 3, mov dword fs:[eax], edx ; VA=006AB302
c3_at 0xa2e8, 5, push strict dword 0x6ab31a ; VA=006AB305
c3_at 0xa2ed, 3, lea eax, [byte ebp + 8] ; VA=006AB30A
c3_at 0xa2f0, 5, call near 0x405400 ; VA=006AB30D
c3_at 0xa2f5, 1, ret ; VA=006AB312
c3_at 0xa2f6, 5, jmp near 0x404d1c ; VA=006AB313
c3_at 0xa2fb, 2, jmp short 0x6ab30a ; VA=006AB318
c3_at 0xa2fd, 1, pop ebx ; VA=006AB31A
c3_at 0xa2fe, 1, pop ebp ; VA=006AB31B
c3_at 0xa2ff, 3, ret 4 ; VA=006AB31C
opaque 0xa302, 0x2aa71f, 0x1
c3_at 0xa303, 1, push ebp ; VA=006AB320
c3_at 0xa304, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB321
c3_at 0xa306, 3, add esp, strict byte -8 ; VA=006AB323
c3_at 0xa309, 1, push ebx ; VA=006AB326
c3_at 0xa30a, 1, push esi ; VA=006AB327
c3_at 0xa30b, 1, push edi ; VA=006AB328
c3_at 0xa30c, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006AB329
c3_at 0xa310, 5, call near 0x705944 ; VA=006AB32D
c3_at 0xa315, 3, mov edx, dword [byte ebp + 8] ; VA=006AB332
c3_at 0xa318, 5, call near 0x7060d8 ; VA=006AB335
c3_at 0xa31d, 3, mov dword [byte ebp - 8], eax ; VA=006AB33A
c3_at 0xa320, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=006AB33D
c3_at 0xa324, 6, je near 0x6ab3ed ; VA=006AB341
c3_at 0xa32a, 5, call near 0x705944 ; VA=006AB347
c3_at 0xa32f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB34C
c3_at 0xa332, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB34F
c3_at 0xa335, 5, call near 0x742070 ; VA=006AB352
c3_at 0xa33a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AB357
c3_at 0xa33c, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB359
c3_at 0xa342, 3, mov edi, dword [byte eax + 0xc] ; VA=006AB35F
c3_at 0xa345, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006AB362
c3_at 0xa347, 6, jl near 0x6ab3ed ; VA=006AB364
c3_at 0xa34d, 1, inc edi ; VA=006AB36A
c3_at 0xa34e, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AB36B
c3_at 0xa350, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB36D
c3_at 0xa352, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB36F
c3_at 0xa358, 5, call near 0x79ac88 ; VA=006AB375
c3_at 0xa35d, 3, mov eax, dword [byte eax + 4] ; VA=006AB37A
c3_at 0xa360, 3, cmp eax, dword [byte ebp - 8] ; VA=006AB37D
c3_at 0xa363, 2, jne short 0x6ab3e9 ; VA=006AB380
c3_at 0xa365, 4, cmp dword [byte ebp + 0xc], strict byte -1 ; VA=006AB382
c3_at 0xa369, 2, jle short 0x6ab3ed ; VA=006AB386
c3_at 0xa36b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB388
c3_at 0xa36d, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB38A
c3_at 0xa373, 5, call near 0x79ac88 ; VA=006AB390
c3_at 0xa378, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AB395
c3_at 0xa37b, 5, call near 0x406b7c ; VA=006AB398
c3_at 0xa380, 3, cmp eax, dword [byte ebp + 0xc] ; VA=006AB39D
c3_at 0xa383, 2, jl short 0x6ab3ed ; VA=006AB3A0
c3_at 0xa385, 4, cmp dword [byte ebp + 0x10], strict byte -1 ; VA=006AB3A2
c3_at 0xa389, 2, jle short 0x6ab3ed ; VA=006AB3A6
c3_at 0xa38b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB3A8
c3_at 0xa38d, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB3AA
c3_at 0xa393, 5, call near 0x79ac88 ; VA=006AB3B0
c3_at 0xa398, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AB3B5
c3_at 0xa39b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB3B8
c3_at 0xa39e, 3, mov eax, dword [eax + edx*4] ; VA=006AB3BB
c3_at 0xa3a1, 5, call near 0x406b7c ; VA=006AB3BE
c3_at 0xa3a6, 3, cmp eax, dword [byte ebp + 0x10] ; VA=006AB3C3
c3_at 0xa3a9, 2, jl short 0x6ab3ed ; VA=006AB3C6
c3_at 0xa3ab, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB3C8
c3_at 0xa3ad, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB3CA
c3_at 0xa3b3, 5, call near 0x79ac88 ; VA=006AB3D0
c3_at 0xa3b8, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AB3D5
c3_at 0xa3bb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB3D8
c3_at 0xa3be, 3, mov eax, dword [eax + edx*4] ; VA=006AB3DB
c3_at 0xa3c1, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AB3DE
c3_at 0xa3c4, 3, mov al, byte [eax + edx] ; VA=006AB3E1
c3_at 0xa3c7, 3, mov byte [byte ebp - 1], al ; VA=006AB3E4
c3_at 0xa3ca, 2, jmp short 0x6ab3ed ; VA=006AB3E7
c3_at 0xa3cc, 1, inc ebx ; VA=006AB3E9
c3_at 0xa3cd, 1, dec edi ; VA=006AB3EA
c3_at 0xa3ce, 2, jne short 0x6ab36d ; VA=006AB3EB
c3_at 0xa3d0, 3, mov al, byte [byte ebp - 1] ; VA=006AB3ED
c3_at 0xa3d3, 1, pop edi ; VA=006AB3F0
c3_at 0xa3d4, 1, pop esi ; VA=006AB3F1
c3_at 0xa3d5, 1, pop ebx ; VA=006AB3F2
c3_at 0xa3d6, 1, pop ecx ; VA=006AB3F3
c3_at 0xa3d7, 1, pop ecx ; VA=006AB3F4
c3_at 0xa3d8, 1, pop ebp ; VA=006AB3F5
c3_at 0xa3d9, 3, ret 0xc ; VA=006AB3F6
opaque 0xa3dc, 0x2aa7f9, 0x3
c3_at 0xa3df, 1, push ebp ; VA=006AB3FC
c3_at 0xa3e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB3FD
c3_at 0xa3e2, 1, push ecx ; VA=006AB3FF
c3_at 0xa3e3, 1, push ebx ; VA=006AB400
c3_at 0xa3e4, 1, push esi ; VA=006AB401
c3_at 0xa3e5, 1, push edi ; VA=006AB402
c3_at 0xa3e6, 5, call near 0x705944 ; VA=006AB403
c3_at 0xa3eb, 3, mov edx, dword [byte ebp + 8] ; VA=006AB408
c3_at 0xa3ee, 5, call near 0x7060d8 ; VA=006AB40B
c3_at 0xa3f3, 3, mov dword [byte ebp - 4], eax ; VA=006AB410
c3_at 0xa3f6, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006AB413
c3_at 0xa3fa, 6, je near 0x6ab4c3 ; VA=006AB417
c3_at 0xa400, 5, call near 0x705944 ; VA=006AB41D
c3_at 0xa405, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB422
c3_at 0xa408, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB425
c3_at 0xa40b, 5, call near 0x742070 ; VA=006AB428
c3_at 0xa410, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AB42D
c3_at 0xa412, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB42F
c3_at 0xa418, 3, mov edi, dword [byte eax + 0xc] ; VA=006AB435
c3_at 0xa41b, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006AB438
c3_at 0xa41d, 6, jl near 0x6ab4c3 ; VA=006AB43A
c3_at 0xa423, 1, inc edi ; VA=006AB440
c3_at 0xa424, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AB441
c3_at 0xa426, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB443
c3_at 0xa428, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB445
c3_at 0xa42e, 5, call near 0x79ac88 ; VA=006AB44B
c3_at 0xa433, 3, mov eax, dword [byte eax + 4] ; VA=006AB450
c3_at 0xa436, 3, cmp eax, dword [byte ebp - 4] ; VA=006AB453
c3_at 0xa439, 2, jne short 0x6ab4bf ; VA=006AB456
c3_at 0xa43b, 4, cmp dword [byte ebp + 0xc], strict byte -1 ; VA=006AB458
c3_at 0xa43f, 2, jle short 0x6ab4c3 ; VA=006AB45C
c3_at 0xa441, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB45E
c3_at 0xa443, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB460
c3_at 0xa449, 5, call near 0x79ac88 ; VA=006AB466
c3_at 0xa44e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AB46B
c3_at 0xa451, 5, call near 0x406b7c ; VA=006AB46E
c3_at 0xa456, 3, cmp eax, dword [byte ebp + 0xc] ; VA=006AB473
c3_at 0xa459, 2, jl short 0x6ab4c3 ; VA=006AB476
c3_at 0xa45b, 4, cmp dword [byte ebp + 0x10], strict byte -1 ; VA=006AB478
c3_at 0xa45f, 2, jle short 0x6ab4c3 ; VA=006AB47C
c3_at 0xa461, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB47E
c3_at 0xa463, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB480
c3_at 0xa469, 5, call near 0x79ac88 ; VA=006AB486
c3_at 0xa46e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AB48B
c3_at 0xa471, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB48E
c3_at 0xa474, 3, mov eax, dword [eax + edx*4] ; VA=006AB491
c3_at 0xa477, 5, call near 0x406b7c ; VA=006AB494
c3_at 0xa47c, 3, cmp eax, dword [byte ebp + 0x10] ; VA=006AB499
c3_at 0xa47f, 2, jl short 0x6ab4c3 ; VA=006AB49C
c3_at 0xa481, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB49E
c3_at 0xa483, 6, mov eax, dword [dword esi + 0xa0] ; VA=006AB4A0
c3_at 0xa489, 5, call near 0x79ac88 ; VA=006AB4A6
c3_at 0xa48e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AB4AB
c3_at 0xa491, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB4AE
c3_at 0xa494, 3, mov eax, dword [eax + edx*4] ; VA=006AB4B1
c3_at 0xa497, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AB4B4
c3_at 0xa49a, 3, mov cl, byte [byte ebp + 0x14] ; VA=006AB4B7
c3_at 0xa49d, 3, mov byte [eax + edx], cl ; VA=006AB4BA
c3_at 0xa4a0, 2, jmp short 0x6ab4c3 ; VA=006AB4BD
c3_at 0xa4a2, 1, inc ebx ; VA=006AB4BF
c3_at 0xa4a3, 1, dec edi ; VA=006AB4C0
c3_at 0xa4a4, 2, jne short 0x6ab443 ; VA=006AB4C1
c3_at 0xa4a6, 1, pop edi ; VA=006AB4C3
c3_at 0xa4a7, 1, pop esi ; VA=006AB4C4
c3_at 0xa4a8, 1, pop ebx ; VA=006AB4C5
c3_at 0xa4a9, 1, pop ecx ; VA=006AB4C6
c3_at 0xa4aa, 1, pop ebp ; VA=006AB4C7
c3_at 0xa4ab, 3, ret 0x10 ; VA=006AB4C8
opaque 0xa4ae, 0x2aa8cb, 0x1
c3_at 0xa4af, 5, call near 0x705944 ; VA=006AB4CC
c3_at 0xa4b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB4D1
c3_at 0xa4b7, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB4D4
c3_at 0xa4ba, 6, mov al, byte [dword eax + 0x160] ; VA=006AB4D7
c3_at 0xa4c0, 1, ret ; VA=006AB4DD
opaque 0xa4c1, 0x2aa8de, 0x2
c3_at 0xa4c3, 1, push ebp ; VA=006AB4E0
c3_at 0xa4c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB4E1
c3_at 0xa4c6, 5, call near 0x705944 ; VA=006AB4E3
c3_at 0xa4cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB4E8
c3_at 0xa4ce, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB4EB
c3_at 0xa4d1, 3, mov dl, byte [byte ebp + 8] ; VA=006AB4EE
c3_at 0xa4d4, 6, mov byte [dword eax + 0x160], dl ; VA=006AB4F1
c3_at 0xa4da, 1, pop ebp ; VA=006AB4F7
c3_at 0xa4db, 3, ret 4 ; VA=006AB4F8
opaque 0xa4de, 0x2aa8fb, 0x1
c3_at 0xa4df, 1, push ebp ; VA=006AB4FC
c3_at 0xa4e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB4FD
c3_at 0xa4e2, 3, add esp, strict byte -0xc ; VA=006AB4FF
c3_at 0xa4e5, 3, push dword [byte ebp + 8] ; VA=006AB502
c3_at 0xa4e8, 3, push dword [byte ebp + 0xc] ; VA=006AB505
c3_at 0xa4eb, 3, push dword [byte ebp + 0x10] ; VA=006AB508
c3_at 0xa4ee, 3, lea eax, [byte ebp - 0xc] ; VA=006AB50B
c3_at 0xa4f1, 5, call near 0x4a2144 ; VA=006AB50E
c3_at 0xa4f6, 5, call near 0x705944 ; VA=006AB513
c3_at 0xa4fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB518
c3_at 0xa4fe, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB51B
c3_at 0xa501, 3, mov edx, dword [byte ebp - 0xc] ; VA=006AB51E
c3_at 0xa504, 6, mov dword [dword eax + 0x164], edx ; VA=006AB521
c3_at 0xa50a, 3, mov edx, dword [byte ebp - 8] ; VA=006AB527
c3_at 0xa50d, 6, mov dword [dword eax + 0x168], edx ; VA=006AB52A
c3_at 0xa513, 3, mov edx, dword [byte ebp - 4] ; VA=006AB530
c3_at 0xa516, 6, mov dword [dword eax + 0x16c], edx ; VA=006AB533
c3_at 0xa51c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AB539
c3_at 0xa51e, 1, pop ebp ; VA=006AB53B
c3_at 0xa51f, 3, ret 0xc ; VA=006AB53C
opaque 0xa522, 0x2aa93f, 0x1
c3_at 0xa523, 1, push ebp ; VA=006AB540
c3_at 0xa524, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB541
c3_at 0xa526, 3, add esp, strict byte -0xc ; VA=006AB543
c3_at 0xa529, 3, push dword [byte ebp + 8] ; VA=006AB546
c3_at 0xa52c, 3, push dword [byte ebp + 0xc] ; VA=006AB549
c3_at 0xa52f, 3, push dword [byte ebp + 0x10] ; VA=006AB54C
c3_at 0xa532, 3, lea eax, [byte ebp - 0xc] ; VA=006AB54F
c3_at 0xa535, 5, call near 0x4a2144 ; VA=006AB552
c3_at 0xa53a, 5, call near 0x705944 ; VA=006AB557
c3_at 0xa53f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB55C
c3_at 0xa542, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB55F
c3_at 0xa545, 3, mov edx, dword [byte ebp - 0xc] ; VA=006AB562
c3_at 0xa548, 6, mov dword [dword eax + 0x170], edx ; VA=006AB565
c3_at 0xa54e, 3, mov edx, dword [byte ebp - 8] ; VA=006AB56B
c3_at 0xa551, 6, mov dword [dword eax + 0x174], edx ; VA=006AB56E
c3_at 0xa557, 3, mov edx, dword [byte ebp - 4] ; VA=006AB574
c3_at 0xa55a, 6, mov dword [dword eax + 0x178], edx ; VA=006AB577
c3_at 0xa560, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AB57D
c3_at 0xa562, 1, pop ebp ; VA=006AB57F
c3_at 0xa563, 3, ret 0xc ; VA=006AB580
opaque 0xa566, 0x2aa983, 0x1
c3_at 0xa567, 1, push ebp ; VA=006AB584
c3_at 0xa568, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB585
c3_at 0xa56a, 5, call near 0x705944 ; VA=006AB587
c3_at 0xa56f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB58C
c3_at 0xa572, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB58F
c3_at 0xa575, 3, mov edx, dword [byte ebp + 8] ; VA=006AB592
c3_at 0xa578, 6, mov dword [dword eax + 0x17c], edx ; VA=006AB595
c3_at 0xa57e, 1, pop ebp ; VA=006AB59B
c3_at 0xa57f, 3, ret 4 ; VA=006AB59C
opaque 0xa582, 0x2aa99f, 0x1
c3_at 0xa583, 1, push ebp ; VA=006AB5A0
c3_at 0xa584, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB5A1
c3_at 0xa586, 3, add esp, strict byte -0xc ; VA=006AB5A3
c3_at 0xa589, 3, push dword [byte ebp + 8] ; VA=006AB5A6
c3_at 0xa58c, 3, push dword [byte ebp + 0xc] ; VA=006AB5A9
c3_at 0xa58f, 3, push dword [byte ebp + 0x10] ; VA=006AB5AC
c3_at 0xa592, 3, lea eax, [byte ebp - 0xc] ; VA=006AB5AF
c3_at 0xa595, 5, call near 0x4a2144 ; VA=006AB5B2
c3_at 0xa59a, 5, call near 0x705944 ; VA=006AB5B7
c3_at 0xa59f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB5BC
c3_at 0xa5a2, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB5BF
c3_at 0xa5a5, 3, mov edx, dword [byte ebp - 0xc] ; VA=006AB5C2
c3_at 0xa5a8, 6, mov dword [dword eax + 0x180], edx ; VA=006AB5C5
c3_at 0xa5ae, 3, mov edx, dword [byte ebp - 8] ; VA=006AB5CB
c3_at 0xa5b1, 6, mov dword [dword eax + 0x184], edx ; VA=006AB5CE
c3_at 0xa5b7, 3, mov edx, dword [byte ebp - 4] ; VA=006AB5D4
c3_at 0xa5ba, 6, mov dword [dword eax + 0x188], edx ; VA=006AB5D7
c3_at 0xa5c0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AB5DD
c3_at 0xa5c2, 1, pop ebp ; VA=006AB5DF
c3_at 0xa5c3, 3, ret 0xc ; VA=006AB5E0
opaque 0xa5c6, 0x2aa9e3, 0x1
c3_at 0xa5c7, 5, call near 0x705944 ; VA=006AB5E4
c3_at 0xa5cc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB5E9
c3_at 0xa5cf, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB5EC
c3_at 0xa5d2, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB5EF
c3_at 0xa5d8, 5, call near 0x79af6c ; VA=006AB5F5
c3_at 0xa5dd, 1, ret ; VA=006AB5FA
opaque 0xa5de, 0x2aa9fb, 0x1
c3_at 0xa5df, 1, push ebp ; VA=006AB5FC
c3_at 0xa5e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB5FD
c3_at 0xa5e2, 1, push ebx ; VA=006AB5FF
c3_at 0xa5e3, 3, mov ebx, dword [byte ebp + 8] ; VA=006AB600
c3_at 0xa5e6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AB603
c3_at 0xa5e8, 2, jl short 0x6ab646 ; VA=006AB605
c3_at 0xa5ea, 5, call near 0x705944 ; VA=006AB607
c3_at 0xa5ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB60C
c3_at 0xa5f2, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB60F
c3_at 0xa5f5, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB612
c3_at 0xa5fb, 5, call near 0x79af6c ; VA=006AB618
c3_at 0xa600, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006AB61D
c3_at 0xa602, 2, jge short 0x6ab646 ; VA=006AB61F
c3_at 0xa604, 5, call near 0x705944 ; VA=006AB621
c3_at 0xa609, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB626
c3_at 0xa60c, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB629
c3_at 0xa60f, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB62C
c3_at 0xa615, 3, mov eax, dword [byte eax + 4] ; VA=006AB632
c3_at 0xa618, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB635
c3_at 0xa61a, 5, call near 0x79ac88 ; VA=006AB637
c3_at 0xa61f, 3, mov eax, dword [byte eax + 4] ; VA=006AB63C
c3_at 0xa622, 5, call near 0x7b03c0 ; VA=006AB63F
c3_at 0xa627, 2, jmp short 0x6ab648 ; VA=006AB644
c3_at 0xa629, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB646
c3_at 0xa62b, 1, pop ebx ; VA=006AB648
c3_at 0xa62c, 1, pop ebp ; VA=006AB649
c3_at 0xa62d, 3, ret 4 ; VA=006AB64A
opaque 0xa630, 0x2aaa4d, 0x3
c3_at 0xa633, 1, push ebp ; VA=006AB650
c3_at 0xa634, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB651
c3_at 0xa636, 1, push ebx ; VA=006AB653
c3_at 0xa637, 3, mov ebx, dword [byte ebp + 8] ; VA=006AB654
c3_at 0xa63a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AB657
c3_at 0xa63c, 2, jl short 0x6ab695 ; VA=006AB659
c3_at 0xa63e, 5, call near 0x705944 ; VA=006AB65B
c3_at 0xa643, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB660
c3_at 0xa646, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB663
c3_at 0xa649, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB666
c3_at 0xa64f, 5, call near 0x79af6c ; VA=006AB66C
c3_at 0xa654, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006AB671
c3_at 0xa656, 2, jge short 0x6ab695 ; VA=006AB673
c3_at 0xa658, 5, call near 0x705944 ; VA=006AB675
c3_at 0xa65d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB67A
c3_at 0xa660, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB67D
c3_at 0xa663, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB680
c3_at 0xa669, 3, mov eax, dword [byte eax + 4] ; VA=006AB686
c3_at 0xa66c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB689
c3_at 0xa66e, 5, call near 0x79ac88 ; VA=006AB68B
c3_at 0xa673, 3, mov eax, dword [byte eax + 0x54] ; VA=006AB690
c3_at 0xa676, 2, jmp short 0x6ab697 ; VA=006AB693
c3_at 0xa678, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AB695
c3_at 0xa67a, 1, pop ebx ; VA=006AB697
c3_at 0xa67b, 1, pop ebp ; VA=006AB698
c3_at 0xa67c, 3, ret 4 ; VA=006AB699
c3_at 0xa67f, 1, push ebp ; VA=006AB69C
c3_at 0xa680, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB69D
c3_at 0xa682, 1, push ebx ; VA=006AB69F
c3_at 0xa683, 3, mov ebx, dword [byte ebp + 8] ; VA=006AB6A0
c3_at 0xa686, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AB6A3
c3_at 0xa688, 6, jl near 0x6ab72e ; VA=006AB6A5
c3_at 0xa68e, 5, call near 0x705944 ; VA=006AB6AB
c3_at 0xa693, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB6B0
c3_at 0xa696, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB6B3
c3_at 0xa699, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB6B6
c3_at 0xa69f, 5, call near 0x79af6c ; VA=006AB6BC
c3_at 0xa6a4, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006AB6C1
c3_at 0xa6a6, 2, jge short 0x6ab72e ; VA=006AB6C3
c3_at 0xa6a8, 5, call near 0x705944 ; VA=006AB6C5
c3_at 0xa6ad, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB6CA
c3_at 0xa6b0, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB6CD
c3_at 0xa6b3, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB6D0
c3_at 0xa6b9, 3, mov eax, dword [byte eax + 4] ; VA=006AB6D6
c3_at 0xa6bc, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB6D9
c3_at 0xa6be, 5, call near 0x79ac88 ; VA=006AB6DB
c3_at 0xa6c3, 3, mov eax, dword [byte eax + 0x58] ; VA=006AB6E0
c3_at 0xa6c6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB6E3
c3_at 0xa6c9, 2, mov dword [edx], eax ; VA=006AB6E6
c3_at 0xa6cb, 5, call near 0x705944 ; VA=006AB6E8
c3_at 0xa6d0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB6ED
c3_at 0xa6d3, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB6F0
c3_at 0xa6d6, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB6F3
c3_at 0xa6dc, 3, mov eax, dword [byte eax + 4] ; VA=006AB6F9
c3_at 0xa6df, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB6FC
c3_at 0xa6e1, 5, call near 0x79ac88 ; VA=006AB6FE
c3_at 0xa6e6, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AB703
c3_at 0xa6e9, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AB706
c3_at 0xa6ec, 2, mov dword [edx], eax ; VA=006AB709
c3_at 0xa6ee, 5, call near 0x705944 ; VA=006AB70B
c3_at 0xa6f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB710
c3_at 0xa6f6, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB713
c3_at 0xa6f9, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB716
c3_at 0xa6ff, 3, mov eax, dword [byte eax + 4] ; VA=006AB71C
c3_at 0xa702, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB71F
c3_at 0xa704, 5, call near 0x79ac88 ; VA=006AB721
c3_at 0xa709, 3, mov eax, dword [byte eax + 0x60] ; VA=006AB726
c3_at 0xa70c, 3, mov edx, dword [byte ebp + 0x14] ; VA=006AB729
c3_at 0xa70f, 2, mov dword [edx], eax ; VA=006AB72C
c3_at 0xa711, 1, pop ebx ; VA=006AB72E
c3_at 0xa712, 1, pop ebp ; VA=006AB72F
c3_at 0xa713, 3, ret 0x10 ; VA=006AB730
opaque 0xa716, 0x2aab33, 0x1
c3_at 0xa717, 1, push ebp ; VA=006AB734
c3_at 0xa718, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB735
c3_at 0xa71a, 1, push ebx ; VA=006AB737
c3_at 0xa71b, 1, push esi ; VA=006AB738
c3_at 0xa71c, 1, push edi ; VA=006AB739
c3_at 0xa71d, 5, call near 0x705944 ; VA=006AB73A
c3_at 0xa722, 3, mov edx, dword [byte ebp + 8] ; VA=006AB73F
c3_at 0xa725, 5, call near 0x7060d8 ; VA=006AB742
c3_at 0xa72a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006AB747
c3_at 0xa72c, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006AB749
c3_at 0xa72e, 2, je short 0x6ab7a7 ; VA=006AB74B
c3_at 0xa730, 5, call near 0x705944 ; VA=006AB74D
c3_at 0xa735, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB752
c3_at 0xa738, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB755
c3_at 0xa73b, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB758
c3_at 0xa741, 5, call near 0x79af6c ; VA=006AB75E
c3_at 0xa746, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AB763
c3_at 0xa748, 1, dec esi ; VA=006AB765
c3_at 0xa749, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006AB766
c3_at 0xa74b, 2, jl short 0x6ab7a7 ; VA=006AB768
c3_at 0xa74d, 1, inc esi ; VA=006AB76A
c3_at 0xa74e, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AB76B
c3_at 0xa750, 5, call near 0x705944 ; VA=006AB76D
c3_at 0xa755, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB772
c3_at 0xa758, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB775
c3_at 0xa75b, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB778
c3_at 0xa761, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB77E
c3_at 0xa763, 5, call near 0x79af38 ; VA=006AB780
c3_at 0xa768, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=006AB785
c3_at 0xa76a, 2, jne short 0x6ab7a3 ; VA=006AB787
c3_at 0xa76c, 5, call near 0x705944 ; VA=006AB789
c3_at 0xa771, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB78E
c3_at 0xa774, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB791
c3_at 0xa777, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB794
c3_at 0xa77d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AB79A
c3_at 0xa77f, 2, mov ecx, dword [eax] ; VA=006AB79C
c3_at 0xa781, 3, call dword [byte ecx + 0x10] ; VA=006AB79E
c3_at 0xa784, 2, jmp short 0x6ab7a7 ; VA=006AB7A1
c3_at 0xa786, 1, inc ebx ; VA=006AB7A3
c3_at 0xa787, 1, dec esi ; VA=006AB7A4
c3_at 0xa788, 2, jne short 0x6ab76d ; VA=006AB7A5
c3_at 0xa78a, 1, pop edi ; VA=006AB7A7
c3_at 0xa78b, 1, pop esi ; VA=006AB7A8
c3_at 0xa78c, 1, pop ebx ; VA=006AB7A9
c3_at 0xa78d, 1, pop ebp ; VA=006AB7AA
c3_at 0xa78e, 3, ret 4 ; VA=006AB7AB
opaque 0xa791, 0x2aabae, 0x2
c3_at 0xa793, 5, call near 0x705944 ; VA=006AB7B0
c3_at 0xa798, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB7B5
c3_at 0xa79b, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB7B8
c3_at 0xa79e, 6, mov eax, dword [dword eax + 0x130] ; VA=006AB7BB
c3_at 0xa7a4, 5, call near 0x79b074 ; VA=006AB7C1
c3_at 0xa7a9, 1, ret ; VA=006AB7C6
opaque 0xa7aa, 0x2aabc7, 0x1
c3_at 0xa7ab, 1, push ebp ; VA=006AB7C8
c3_at 0xa7ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB7C9
c3_at 0xa7ae, 3, add esp, strict byte -0xc ; VA=006AB7CB
c3_at 0xa7b1, 5, call near 0x705944 ; VA=006AB7CE
c3_at 0xa7b6, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AB7D3
c3_at 0xa7ba, 2, je short 0x6ab807 ; VA=006AB7D7
c3_at 0xa7bc, 3, mov eax, dword [byte ebp + 8] ; VA=006AB7D9
c3_at 0xa7bf, 3, mov dword [byte ebp - 0xc], eax ; VA=006AB7DC
c3_at 0xa7c2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006AB7DF
c3_at 0xa7c5, 3, mov dword [byte ebp - 8], eax ; VA=006AB7E2
c3_at 0xa7c8, 3, mov eax, dword [byte ebp + 0x10] ; VA=006AB7E5
c3_at 0xa7cb, 3, mov dword [byte ebp - 4], eax ; VA=006AB7E8
c3_at 0xa7ce, 5, call near 0x705944 ; VA=006AB7EB
c3_at 0xa7d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB7F0
c3_at 0xa7d6, 3, mov eax, dword [byte eax + 0x68] ; VA=006AB7F3
c3_at 0xa7d9, 6, mov eax, dword [dword eax + 0xf0] ; VA=006AB7F6
c3_at 0xa7df, 3, mov eax, dword [byte eax + 8] ; VA=006AB7FC
c3_at 0xa7e2, 3, lea edx, [byte ebp - 0xc] ; VA=006AB7FF
c3_at 0xa7e5, 5, call near 0x5f2a70 ; VA=006AB802
c3_at 0xa7ea, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AB807
c3_at 0xa7ec, 1, pop ebp ; VA=006AB809
c3_at 0xa7ed, 3, ret 0xc ; VA=006AB80A
opaque 0xa7f0, 0x2aac0d, 0x3
c3_at 0xa7f3, 1, push ebp ; VA=006AB810
c3_at 0xa7f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB811
c3_at 0xa7f6, 5, call near 0x705944 ; VA=006AB813
c3_at 0xa7fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB818
c3_at 0xa7fe, 5, add eax, strict dword 0xec ; VA=006AB81B
c3_at 0xa803, 3, mov edx, dword [byte ebp + 8] ; VA=006AB820
c3_at 0xa806, 5, call near 0x405454 ; VA=006AB823
c3_at 0xa80b, 5, call near 0x705944 ; VA=006AB828
c3_at 0xa810, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB82D
c3_at 0xa813, 7, mov byte [dword eax + 0xea], strict byte 1 ; VA=006AB830
c3_at 0xa81a, 1, pop ebp ; VA=006AB837
c3_at 0xa81b, 3, ret 4 ; VA=006AB838
opaque 0xa81e, 0x2aac3b, 0x1
c3_at 0xa81f, 1, push ebp ; VA=006AB83C
c3_at 0xa820, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AB83D
c3_at 0xa822, 1, push ebx ; VA=006AB83F
c3_at 0xa823, 5, call near 0x705944 ; VA=006AB840
c3_at 0xa828, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB845
c3_at 0xa82b, 7, mov byte [dword eax + 0xf1], strict byte 1 ; VA=006AB848
c3_at 0xa832, 5, call near 0x705944 ; VA=006AB84F
c3_at 0xa837, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB854
c3_at 0xa83a, 5, add eax, strict dword 0xf4 ; VA=006AB857
c3_at 0xa83f, 3, mov edx, dword [byte ebp + 8] ; VA=006AB85C
c3_at 0xa842, 5, call near 0x405454 ; VA=006AB85F
c3_at 0xa847, 5, call near 0x705944 ; VA=006AB864
c3_at 0xa84c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB869
c3_at 0xa84f, 5, add eax, strict dword 0xf8 ; VA=006AB86C
c3_at 0xa854, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AB871
c3_at 0xa857, 5, call near 0x405454 ; VA=006AB874
c3_at 0xa85c, 5, call near 0x705944 ; VA=006AB879
c3_at 0xa861, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB87E
c3_at 0xa864, 5, add eax, strict dword 0xfc ; VA=006AB881
c3_at 0xa869, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AB886
c3_at 0xa86c, 5, call near 0x405454 ; VA=006AB889
c3_at 0xa871, 5, call near 0x705944 ; VA=006AB88E
c3_at 0xa876, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB893
c3_at 0xa879, 3, mov edx, dword [byte ebp + 0x14] ; VA=006AB896
c3_at 0xa87c, 6, mov dword [dword eax + 0x100], edx ; VA=006AB899
c3_at 0xa882, 5, call near 0x705944 ; VA=006AB89F
c3_at 0xa887, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB8A4
c3_at 0xa88a, 3, mov edx, dword [byte ebp + 0x18] ; VA=006AB8A7
c3_at 0xa88d, 6, mov dword [dword eax + 0x104], edx ; VA=006AB8AA
c3_at 0xa893, 5, call near 0x705944 ; VA=006AB8B0
c3_at 0xa898, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB8B5
c3_at 0xa89b, 3, mov edx, dword [byte ebp + 0x1c] ; VA=006AB8B8
c3_at 0xa89e, 6, mov dword [dword eax + 0x108], edx ; VA=006AB8BB
c3_at 0xa8a4, 3, mov edx, dword [byte ebp + 0x24] ; VA=006AB8C1
c3_at 0xa8a7, 3, mov eax, dword [byte ebp + 0x20] ; VA=006AB8C4
c3_at 0xa8aa, 5, call near 0x8484ac ; VA=006AB8C7
c3_at 0xa8af, 1, push edx ; VA=006AB8CC
c3_at 0xa8b0, 1, push eax ; VA=006AB8CD
c3_at 0xa8b1, 5, call near 0x705944 ; VA=006AB8CE
c3_at 0xa8b6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB8D3
c3_at 0xa8b9, 6, pop dword [dword eax + 0x110] ; VA=006AB8D6
c3_at 0xa8bf, 6, pop dword [dword eax + 0x114] ; VA=006AB8DC
c3_at 0xa8c5, 5, call near 0x705944 ; VA=006AB8E2
c3_at 0xa8ca, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB8E7
c3_at 0xa8cd, 3, mov eax, dword [byte eax + 0x50] ; VA=006AB8EA
c3_at 0xa8d0, 3, mov eax, dword [byte eax + 0x50] ; VA=006AB8ED
c3_at 0xa8d3, 3, mov ebx, dword [byte eax + 0x10] ; VA=006AB8F0
c3_at 0xa8d6, 5, call near 0x705944 ; VA=006AB8F3
c3_at 0xa8db, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB8F8
c3_at 0xa8de, 6, mov dword [dword eax + 0x118], ebx ; VA=006AB8FB
c3_at 0xa8e4, 5, call near 0x705944 ; VA=006AB901
c3_at 0xa8e9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB906
c3_at 0xa8ec, 3, mov edx, dword [byte ebp + 0x28] ; VA=006AB909
c3_at 0xa8ef, 6, mov dword [dword eax + 0x11c], edx ; VA=006AB90C
c3_at 0xa8f5, 5, call near 0x705944 ; VA=006AB912
c3_at 0xa8fa, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB917
c3_at 0xa8fd, 3, mov edx, dword [byte ebp + 0x2c] ; VA=006AB91A
c3_at 0xa900, 6, mov dword [dword eax + 0x120], edx ; VA=006AB91D
c3_at 0xa906, 5, call near 0x705944 ; VA=006AB923
c3_at 0xa90b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB928
c3_at 0xa90e, 5, add eax, strict dword 0x124 ; VA=006AB92B
c3_at 0xa913, 3, mov edx, dword [byte ebp + 0x30] ; VA=006AB930
c3_at 0xa916, 5, call near 0x405454 ; VA=006AB933
c3_at 0xa91b, 5, call near 0x705944 ; VA=006AB938
c3_at 0xa920, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB93D
c3_at 0xa923, 5, add eax, strict dword 0x128 ; VA=006AB940
c3_at 0xa928, 3, mov edx, dword [byte ebp + 0x34] ; VA=006AB945
c3_at 0xa92b, 5, call near 0x405454 ; VA=006AB948
c3_at 0xa930, 5, call near 0x705944 ; VA=006AB94D
c3_at 0xa935, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB952
c3_at 0xa938, 5, add eax, strict dword 0x12c ; VA=006AB955
c3_at 0xa93d, 3, mov edx, dword [byte ebp + 0x38] ; VA=006AB95A
c3_at 0xa940, 5, call near 0x405454 ; VA=006AB95D
c3_at 0xa945, 5, call near 0x705944 ; VA=006AB962
c3_at 0xa94a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB967
c3_at 0xa94d, 5, add eax, strict dword 0x130 ; VA=006AB96A
c3_at 0xa952, 3, mov edx, dword [byte ebp + 0x3c] ; VA=006AB96F
c3_at 0xa955, 5, call near 0x405454 ; VA=006AB972
c3_at 0xa95a, 5, call near 0x705944 ; VA=006AB977
c3_at 0xa95f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB97C
c3_at 0xa962, 5, add eax, strict dword 0x134 ; VA=006AB97F
c3_at 0xa967, 3, mov edx, dword [byte ebp + 0x40] ; VA=006AB984
c3_at 0xa96a, 5, call near 0x405454 ; VA=006AB987
c3_at 0xa96f, 5, call near 0x705944 ; VA=006AB98C
c3_at 0xa974, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB991
c3_at 0xa977, 5, add eax, strict dword 0x138 ; VA=006AB994
c3_at 0xa97c, 3, mov edx, dword [byte ebp + 0x44] ; VA=006AB999
c3_at 0xa97f, 5, call near 0x405454 ; VA=006AB99C
c3_at 0xa984, 5, call near 0x705944 ; VA=006AB9A1
c3_at 0xa989, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB9A6
c3_at 0xa98c, 5, add eax, strict dword 0x13c ; VA=006AB9A9
c3_at 0xa991, 3, mov edx, dword [byte ebp + 0x48] ; VA=006AB9AE
c3_at 0xa994, 5, call near 0x405454 ; VA=006AB9B1
c3_at 0xa999, 5, call near 0x705944 ; VA=006AB9B6
c3_at 0xa99e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB9BB
c3_at 0xa9a1, 5, add eax, strict dword 0x140 ; VA=006AB9BE
c3_at 0xa9a6, 3, mov edx, dword [byte ebp + 0x4c] ; VA=006AB9C3
c3_at 0xa9a9, 5, call near 0x405454 ; VA=006AB9C6
c3_at 0xa9ae, 5, call near 0x705944 ; VA=006AB9CB
c3_at 0xa9b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB9D0
c3_at 0xa9b6, 5, add eax, strict dword 0x144 ; VA=006AB9D3
c3_at 0xa9bb, 3, mov edx, dword [byte ebp + 0x50] ; VA=006AB9D8
c3_at 0xa9be, 5, call near 0x405454 ; VA=006AB9DB
c3_at 0xa9c3, 5, call near 0x705944 ; VA=006AB9E0
c3_at 0xa9c8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB9E5
c3_at 0xa9cb, 5, add eax, strict dword 0x148 ; VA=006AB9E8
c3_at 0xa9d0, 5, call near 0x405400 ; VA=006AB9ED
c3_at 0xa9d5, 5, call near 0x705944 ; VA=006AB9F2
c3_at 0xa9da, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AB9F7
c3_at 0xa9dd, 7, mov byte [dword eax + 0x14c], strict byte 1 ; VA=006AB9FA
c3_at 0xa9e4, 5, call near 0x705944 ; VA=006ABA01
c3_at 0xa9e9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA06
c3_at 0xa9ec, 5, add eax, strict dword 0x150 ; VA=006ABA09
c3_at 0xa9f1, 5, call near 0x405400 ; VA=006ABA0E
c3_at 0xa9f6, 1, pop ebx ; VA=006ABA13
c3_at 0xa9f7, 1, pop ebp ; VA=006ABA14
c3_at 0xa9f8, 3, ret 0x4c ; VA=006ABA15
c3_at 0xa9fb, 1, push ebp ; VA=006ABA18
c3_at 0xa9fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ABA19
c3_at 0xa9fe, 5, call near 0x705944 ; VA=006ABA1B
c3_at 0xaa03, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA20
c3_at 0xaa06, 7, mov byte [dword eax + 0xf1], strict byte 1 ; VA=006ABA23
c3_at 0xaa0d, 5, call near 0x705944 ; VA=006ABA2A
c3_at 0xaa12, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA2F
c3_at 0xaa15, 5, add eax, strict dword 0xf4 ; VA=006ABA32
c3_at 0xaa1a, 3, mov edx, dword [byte ebp + 8] ; VA=006ABA37
c3_at 0xaa1d, 5, call near 0x405454 ; VA=006ABA3A
c3_at 0xaa22, 5, call near 0x705944 ; VA=006ABA3F
c3_at 0xaa27, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA44
c3_at 0xaa2a, 5, add eax, strict dword 0xf8 ; VA=006ABA47
c3_at 0xaa2f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006ABA4C
c3_at 0xaa32, 5, call near 0x405454 ; VA=006ABA4F
c3_at 0xaa37, 5, call near 0x705944 ; VA=006ABA54
c3_at 0xaa3c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA59
c3_at 0xaa3f, 5, add eax, strict dword 0xfc ; VA=006ABA5C
c3_at 0xaa44, 3, mov edx, dword [byte ebp + 0x10] ; VA=006ABA61
c3_at 0xaa47, 5, call near 0x405454 ; VA=006ABA64
c3_at 0xaa4c, 5, call near 0x705944 ; VA=006ABA69
c3_at 0xaa51, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA6E
c3_at 0xaa54, 3, mov edx, dword [byte ebp + 0x14] ; VA=006ABA71
c3_at 0xaa57, 6, mov dword [dword eax + 0x100], edx ; VA=006ABA74
c3_at 0xaa5d, 5, call near 0x705944 ; VA=006ABA7A
c3_at 0xaa62, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA7F
c3_at 0xaa65, 3, mov edx, dword [byte ebp + 0x18] ; VA=006ABA82
c3_at 0xaa68, 6, mov dword [dword eax + 0x104], edx ; VA=006ABA85
c3_at 0xaa6e, 5, call near 0x705944 ; VA=006ABA8B
c3_at 0xaa73, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABA90
c3_at 0xaa76, 3, mov edx, dword [byte ebp + 0x1c] ; VA=006ABA93
c3_at 0xaa79, 6, mov dword [dword eax + 0x108], edx ; VA=006ABA96
c3_at 0xaa7f, 3, mov edx, dword [byte ebp + 0x24] ; VA=006ABA9C
c3_at 0xaa82, 3, mov eax, dword [byte ebp + 0x20] ; VA=006ABA9F
c3_at 0xaa85, 5, call near 0x8484ac ; VA=006ABAA2
c3_at 0xaa8a, 1, push edx ; VA=006ABAA7
c3_at 0xaa8b, 1, push eax ; VA=006ABAA8
c3_at 0xaa8c, 5, call near 0x705944 ; VA=006ABAA9
c3_at 0xaa91, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABAAE
c3_at 0xaa94, 6, pop dword [dword eax + 0x110] ; VA=006ABAB1
c3_at 0xaa9a, 6, pop dword [dword eax + 0x114] ; VA=006ABAB7
c3_at 0xaaa0, 5, call near 0x705944 ; VA=006ABABD
c3_at 0xaaa5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABAC2
c3_at 0xaaa8, 3, mov edx, dword [byte ebp + 0x28] ; VA=006ABAC5
c3_at 0xaaab, 6, mov dword [dword eax + 0x118], edx ; VA=006ABAC8
c3_at 0xaab1, 5, call near 0x705944 ; VA=006ABACE
c3_at 0xaab6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABAD3
c3_at 0xaab9, 3, mov edx, dword [byte ebp + 0x2c] ; VA=006ABAD6
c3_at 0xaabc, 6, mov dword [dword eax + 0x11c], edx ; VA=006ABAD9
c3_at 0xaac2, 5, call near 0x705944 ; VA=006ABADF
c3_at 0xaac7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABAE4
c3_at 0xaaca, 3, mov edx, dword [byte ebp + 0x30] ; VA=006ABAE7
c3_at 0xaacd, 6, mov dword [dword eax + 0x120], edx ; VA=006ABAEA
c3_at 0xaad3, 5, call near 0x705944 ; VA=006ABAF0
c3_at 0xaad8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABAF5
c3_at 0xaadb, 5, add eax, strict dword 0x124 ; VA=006ABAF8
c3_at 0xaae0, 3, mov edx, dword [byte ebp + 0x34] ; VA=006ABAFD
c3_at 0xaae3, 5, call near 0x405454 ; VA=006ABB00
c3_at 0xaae8, 5, call near 0x705944 ; VA=006ABB05
c3_at 0xaaed, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB0A
c3_at 0xaaf0, 5, add eax, strict dword 0x128 ; VA=006ABB0D
c3_at 0xaaf5, 3, mov edx, dword [byte ebp + 0x38] ; VA=006ABB12
c3_at 0xaaf8, 5, call near 0x405454 ; VA=006ABB15
c3_at 0xaafd, 5, call near 0x705944 ; VA=006ABB1A
c3_at 0xab02, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB1F
c3_at 0xab05, 5, add eax, strict dword 0x12c ; VA=006ABB22
c3_at 0xab0a, 3, mov edx, dword [byte ebp + 0x3c] ; VA=006ABB27
c3_at 0xab0d, 5, call near 0x405454 ; VA=006ABB2A
c3_at 0xab12, 5, call near 0x705944 ; VA=006ABB2F
c3_at 0xab17, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB34
c3_at 0xab1a, 5, add eax, strict dword 0x130 ; VA=006ABB37
c3_at 0xab1f, 3, mov edx, dword [byte ebp + 0x40] ; VA=006ABB3C
c3_at 0xab22, 5, call near 0x405454 ; VA=006ABB3F
c3_at 0xab27, 5, call near 0x705944 ; VA=006ABB44
c3_at 0xab2c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB49
c3_at 0xab2f, 5, add eax, strict dword 0x134 ; VA=006ABB4C
c3_at 0xab34, 3, mov edx, dword [byte ebp + 0x44] ; VA=006ABB51
c3_at 0xab37, 5, call near 0x405454 ; VA=006ABB54
c3_at 0xab3c, 5, call near 0x705944 ; VA=006ABB59
c3_at 0xab41, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB5E
c3_at 0xab44, 5, add eax, strict dword 0x138 ; VA=006ABB61
c3_at 0xab49, 3, mov edx, dword [byte ebp + 0x48] ; VA=006ABB66
c3_at 0xab4c, 5, call near 0x405454 ; VA=006ABB69
c3_at 0xab51, 5, call near 0x705944 ; VA=006ABB6E
c3_at 0xab56, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB73
c3_at 0xab59, 5, add eax, strict dword 0x13c ; VA=006ABB76
c3_at 0xab5e, 3, mov edx, dword [byte ebp + 0x4c] ; VA=006ABB7B
c3_at 0xab61, 5, call near 0x405454 ; VA=006ABB7E
c3_at 0xab66, 5, call near 0x705944 ; VA=006ABB83
c3_at 0xab6b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB88
c3_at 0xab6e, 5, add eax, strict dword 0x140 ; VA=006ABB8B
c3_at 0xab73, 3, mov edx, dword [byte ebp + 0x50] ; VA=006ABB90
c3_at 0xab76, 5, call near 0x405454 ; VA=006ABB93
c3_at 0xab7b, 5, call near 0x705944 ; VA=006ABB98
c3_at 0xab80, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABB9D
c3_at 0xab83, 5, add eax, strict dword 0x144 ; VA=006ABBA0
c3_at 0xab88, 3, mov edx, dword [byte ebp + 0x54] ; VA=006ABBA5
c3_at 0xab8b, 5, call near 0x405454 ; VA=006ABBA8
c3_at 0xab90, 5, call near 0x705944 ; VA=006ABBAD
c3_at 0xab95, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABBB2
c3_at 0xab98, 5, add eax, strict dword 0x148 ; VA=006ABBB5
c3_at 0xab9d, 3, mov edx, dword [byte ebp + 0x58] ; VA=006ABBBA
c3_at 0xaba0, 5, call near 0x405454 ; VA=006ABBBD
c3_at 0xaba5, 5, call near 0x705944 ; VA=006ABBC2
c3_at 0xabaa, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABBC7
c3_at 0xabad, 7, mov byte [dword eax + 0x14c], strict byte 1 ; VA=006ABBCA
c3_at 0xabb4, 5, call near 0x705944 ; VA=006ABBD1
c3_at 0xabb9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABBD6
c3_at 0xabbc, 5, add eax, strict dword 0x150 ; VA=006ABBD9
c3_at 0xabc1, 5, call near 0x405400 ; VA=006ABBDE
c3_at 0xabc6, 1, pop ebp ; VA=006ABBE3
c3_at 0xabc7, 3, ret 0x54 ; VA=006ABBE4
opaque 0xabca, 0x2aafe7, 0x1
c3_at 0xabcb, 1, push ebp ; VA=006ABBE8
c3_at 0xabcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ABBE9
c3_at 0xabce, 5, call near 0x705944 ; VA=006ABBEB
c3_at 0xabd3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABBF0
c3_at 0xabd6, 7, mov byte [dword eax + 0xf1], strict byte 1 ; VA=006ABBF3
c3_at 0xabdd, 5, call near 0x705944 ; VA=006ABBFA
c3_at 0xabe2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABBFF
c3_at 0xabe5, 5, add eax, strict dword 0xf4 ; VA=006ABC02
c3_at 0xabea, 3, mov edx, dword [byte ebp + 8] ; VA=006ABC07
c3_at 0xabed, 5, call near 0x405454 ; VA=006ABC0A
c3_at 0xabf2, 5, call near 0x705944 ; VA=006ABC0F
c3_at 0xabf7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC14
c3_at 0xabfa, 5, add eax, strict dword 0xf8 ; VA=006ABC17
c3_at 0xabff, 3, mov edx, dword [byte ebp + 0xc] ; VA=006ABC1C
c3_at 0xac02, 5, call near 0x405454 ; VA=006ABC1F
c3_at 0xac07, 5, call near 0x705944 ; VA=006ABC24
c3_at 0xac0c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC29
c3_at 0xac0f, 5, add eax, strict dword 0xfc ; VA=006ABC2C
c3_at 0xac14, 3, mov edx, dword [byte ebp + 0x10] ; VA=006ABC31
c3_at 0xac17, 5, call near 0x405454 ; VA=006ABC34
c3_at 0xac1c, 5, call near 0x705944 ; VA=006ABC39
c3_at 0xac21, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC3E
c3_at 0xac24, 3, mov edx, dword [byte ebp + 0x14] ; VA=006ABC41
c3_at 0xac27, 6, mov dword [dword eax + 0x100], edx ; VA=006ABC44
c3_at 0xac2d, 5, call near 0x705944 ; VA=006ABC4A
c3_at 0xac32, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC4F
c3_at 0xac35, 3, mov edx, dword [byte ebp + 0x18] ; VA=006ABC52
c3_at 0xac38, 6, mov dword [dword eax + 0x104], edx ; VA=006ABC55
c3_at 0xac3e, 5, call near 0x705944 ; VA=006ABC5B
c3_at 0xac43, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC60
c3_at 0xac46, 3, mov edx, dword [byte ebp + 0x1c] ; VA=006ABC63
c3_at 0xac49, 6, mov dword [dword eax + 0x108], edx ; VA=006ABC66
c3_at 0xac4f, 3, mov edx, dword [byte ebp + 0x24] ; VA=006ABC6C
c3_at 0xac52, 3, mov eax, dword [byte ebp + 0x20] ; VA=006ABC6F
c3_at 0xac55, 5, call near 0x8484ac ; VA=006ABC72
c3_at 0xac5a, 1, push edx ; VA=006ABC77
c3_at 0xac5b, 1, push eax ; VA=006ABC78
c3_at 0xac5c, 5, call near 0x705944 ; VA=006ABC79
c3_at 0xac61, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC7E
c3_at 0xac64, 6, pop dword [dword eax + 0x110] ; VA=006ABC81
c3_at 0xac6a, 6, pop dword [dword eax + 0x114] ; VA=006ABC87
c3_at 0xac70, 5, call near 0x705944 ; VA=006ABC8D
c3_at 0xac75, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABC92
c3_at 0xac78, 3, mov edx, dword [byte ebp + 0x28] ; VA=006ABC95
c3_at 0xac7b, 6, mov dword [dword eax + 0x118], edx ; VA=006ABC98
c3_at 0xac81, 5, call near 0x705944 ; VA=006ABC9E
c3_at 0xac86, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABCA3
c3_at 0xac89, 3, mov edx, dword [byte ebp + 0x2c] ; VA=006ABCA6
c3_at 0xac8c, 6, mov dword [dword eax + 0x11c], edx ; VA=006ABCA9
c3_at 0xac92, 5, call near 0x705944 ; VA=006ABCAF
c3_at 0xac97, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABCB4
c3_at 0xac9a, 3, mov edx, dword [byte ebp + 0x30] ; VA=006ABCB7
c3_at 0xac9d, 6, mov dword [dword eax + 0x120], edx ; VA=006ABCBA
c3_at 0xaca3, 5, call near 0x705944 ; VA=006ABCC0
c3_at 0xaca8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABCC5
c3_at 0xacab, 5, add eax, strict dword 0x124 ; VA=006ABCC8
c3_at 0xacb0, 3, mov edx, dword [byte ebp + 0x34] ; VA=006ABCCD
c3_at 0xacb3, 5, call near 0x405454 ; VA=006ABCD0
c3_at 0xacb8, 5, call near 0x705944 ; VA=006ABCD5
c3_at 0xacbd, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABCDA
c3_at 0xacc0, 5, add eax, strict dword 0x128 ; VA=006ABCDD
c3_at 0xacc5, 3, mov edx, dword [byte ebp + 0x38] ; VA=006ABCE2
c3_at 0xacc8, 5, call near 0x405454 ; VA=006ABCE5
c3_at 0xaccd, 5, call near 0x705944 ; VA=006ABCEA
c3_at 0xacd2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABCEF
c3_at 0xacd5, 5, add eax, strict dword 0x12c ; VA=006ABCF2
c3_at 0xacda, 3, mov edx, dword [byte ebp + 0x3c] ; VA=006ABCF7
c3_at 0xacdd, 5, call near 0x405454 ; VA=006ABCFA
c3_at 0xace2, 5, call near 0x705944 ; VA=006ABCFF
c3_at 0xace7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD04
c3_at 0xacea, 5, add eax, strict dword 0x130 ; VA=006ABD07
c3_at 0xacef, 3, mov edx, dword [byte ebp + 0x40] ; VA=006ABD0C
c3_at 0xacf2, 5, call near 0x405454 ; VA=006ABD0F
c3_at 0xacf7, 5, call near 0x705944 ; VA=006ABD14
c3_at 0xacfc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD19
c3_at 0xacff, 5, add eax, strict dword 0x134 ; VA=006ABD1C
c3_at 0xad04, 3, mov edx, dword [byte ebp + 0x44] ; VA=006ABD21
c3_at 0xad07, 5, call near 0x405454 ; VA=006ABD24
c3_at 0xad0c, 5, call near 0x705944 ; VA=006ABD29
c3_at 0xad11, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD2E
c3_at 0xad14, 5, add eax, strict dword 0x138 ; VA=006ABD31
c3_at 0xad19, 3, mov edx, dword [byte ebp + 0x48] ; VA=006ABD36
c3_at 0xad1c, 5, call near 0x405454 ; VA=006ABD39
c3_at 0xad21, 5, call near 0x705944 ; VA=006ABD3E
c3_at 0xad26, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD43
c3_at 0xad29, 5, add eax, strict dword 0x13c ; VA=006ABD46
c3_at 0xad2e, 3, mov edx, dword [byte ebp + 0x4c] ; VA=006ABD4B
c3_at 0xad31, 5, call near 0x405454 ; VA=006ABD4E
c3_at 0xad36, 5, call near 0x705944 ; VA=006ABD53
c3_at 0xad3b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD58
c3_at 0xad3e, 5, add eax, strict dword 0x140 ; VA=006ABD5B
c3_at 0xad43, 3, mov edx, dword [byte ebp + 0x50] ; VA=006ABD60
c3_at 0xad46, 5, call near 0x405454 ; VA=006ABD63
c3_at 0xad4b, 5, call near 0x705944 ; VA=006ABD68
c3_at 0xad50, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD6D
c3_at 0xad53, 5, add eax, strict dword 0x144 ; VA=006ABD70
c3_at 0xad58, 3, mov edx, dword [byte ebp + 0x54] ; VA=006ABD75
c3_at 0xad5b, 5, call near 0x405454 ; VA=006ABD78
c3_at 0xad60, 5, call near 0x705944 ; VA=006ABD7D
c3_at 0xad65, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD82
c3_at 0xad68, 5, add eax, strict dword 0x148 ; VA=006ABD85
c3_at 0xad6d, 3, mov edx, dword [byte ebp + 0x58] ; VA=006ABD8A
c3_at 0xad70, 5, call near 0x405454 ; VA=006ABD8D
c3_at 0xad75, 5, call near 0x705944 ; VA=006ABD92
c3_at 0xad7a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABD97
c3_at 0xad7d, 3, mov dl, byte [byte ebp + 0x60] ; VA=006ABD9A
c3_at 0xad80, 6, mov byte [dword eax + 0x14c], dl ; VA=006ABD9D
c3_at 0xad86, 5, call near 0x705944 ; VA=006ABDA3
c3_at 0xad8b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABDA8
c3_at 0xad8e, 5, add eax, strict dword 0x150 ; VA=006ABDAB
c3_at 0xad93, 3, mov edx, dword [byte ebp + 0x5c] ; VA=006ABDB0
c3_at 0xad96, 5, call near 0x405454 ; VA=006ABDB3
c3_at 0xad9b, 1, pop ebp ; VA=006ABDB8
c3_at 0xad9c, 3, ret 0x5c ; VA=006ABDB9
c3_at 0xad9f, 1, push ebp ; VA=006ABDBC
c3_at 0xada0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ABDBD
c3_at 0xada2, 5, call near 0x705944 ; VA=006ABDBF
c3_at 0xada7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABDC4
c3_at 0xadaa, 6, mov al, byte [dword eax + 0xf1] ; VA=006ABDC7
c3_at 0xadb0, 3, mov edx, dword [byte ebp + 0x64] ; VA=006ABDCD
c3_at 0xadb3, 2, mov byte [edx], al ; VA=006ABDD0
c3_at 0xadb5, 5, call near 0x705944 ; VA=006ABDD2
c3_at 0xadba, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABDD7
c3_at 0xadbd, 6, mov edx, dword [dword eax + 0xf4] ; VA=006ABDDA
c3_at 0xadc3, 3, mov eax, dword [byte ebp + 8] ; VA=006ABDE0
c3_at 0xadc6, 5, call near 0x405454 ; VA=006ABDE3
c3_at 0xadcb, 5, call near 0x705944 ; VA=006ABDE8
c3_at 0xadd0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABDED
c3_at 0xadd3, 6, mov edx, dword [dword eax + 0xf8] ; VA=006ABDF0
c3_at 0xadd9, 3, mov eax, dword [byte ebp + 0xc] ; VA=006ABDF6
c3_at 0xaddc, 5, call near 0x405454 ; VA=006ABDF9
c3_at 0xade1, 5, call near 0x705944 ; VA=006ABDFE
c3_at 0xade6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE03
c3_at 0xade9, 6, mov edx, dword [dword eax + 0xfc] ; VA=006ABE06
c3_at 0xadef, 3, mov eax, dword [byte ebp + 0x10] ; VA=006ABE0C
c3_at 0xadf2, 5, call near 0x405454 ; VA=006ABE0F
c3_at 0xadf7, 5, call near 0x705944 ; VA=006ABE14
c3_at 0xadfc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE19
c3_at 0xadff, 6, mov eax, dword [dword eax + 0x100] ; VA=006ABE1C
c3_at 0xae05, 3, mov edx, dword [byte ebp + 0x14] ; VA=006ABE22
c3_at 0xae08, 2, mov dword [edx], eax ; VA=006ABE25
c3_at 0xae0a, 5, call near 0x705944 ; VA=006ABE27
c3_at 0xae0f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE2C
c3_at 0xae12, 6, mov eax, dword [dword eax + 0x104] ; VA=006ABE2F
c3_at 0xae18, 3, mov edx, dword [byte ebp + 0x18] ; VA=006ABE35
c3_at 0xae1b, 2, mov dword [edx], eax ; VA=006ABE38
c3_at 0xae1d, 5, call near 0x705944 ; VA=006ABE3A
c3_at 0xae22, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE3F
c3_at 0xae25, 6, mov eax, dword [dword eax + 0x108] ; VA=006ABE42
c3_at 0xae2b, 3, mov edx, dword [byte ebp + 0x1c] ; VA=006ABE48
c3_at 0xae2e, 2, mov dword [edx], eax ; VA=006ABE4B
c3_at 0xae30, 5, call near 0x705944 ; VA=006ABE4D
c3_at 0xae35, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE52
c3_at 0xae38, 6, push dword [dword eax + 0x114] ; VA=006ABE55
c3_at 0xae3e, 6, push dword [dword eax + 0x110] ; VA=006ABE5B
c3_at 0xae44, 3, mov edx, dword [byte ebp + 0x24] ; VA=006ABE61
c3_at 0xae47, 3, mov eax, dword [byte ebp + 0x20] ; VA=006ABE64
c3_at 0xae4a, 5, call near 0x8484d0 ; VA=006ABE67
c3_at 0xae4f, 5, call near 0x705944 ; VA=006ABE6C
c3_at 0xae54, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE71
c3_at 0xae57, 6, mov eax, dword [dword eax + 0x118] ; VA=006ABE74
c3_at 0xae5d, 3, mov edx, dword [byte ebp + 0x28] ; VA=006ABE7A
c3_at 0xae60, 2, mov dword [edx], eax ; VA=006ABE7D
c3_at 0xae62, 5, call near 0x705944 ; VA=006ABE7F
c3_at 0xae67, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE84
c3_at 0xae6a, 6, mov eax, dword [dword eax + 0x11c] ; VA=006ABE87
c3_at 0xae70, 3, mov edx, dword [byte ebp + 0x2c] ; VA=006ABE8D
c3_at 0xae73, 2, mov dword [edx], eax ; VA=006ABE90
c3_at 0xae75, 5, call near 0x705944 ; VA=006ABE92
c3_at 0xae7a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABE97
c3_at 0xae7d, 6, mov eax, dword [dword eax + 0x120] ; VA=006ABE9A
c3_at 0xae83, 3, mov edx, dword [byte ebp + 0x30] ; VA=006ABEA0
c3_at 0xae86, 2, mov dword [edx], eax ; VA=006ABEA3
c3_at 0xae88, 5, call near 0x705944 ; VA=006ABEA5
c3_at 0xae8d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABEAA
c3_at 0xae90, 6, mov edx, dword [dword eax + 0x124] ; VA=006ABEAD
c3_at 0xae96, 3, mov eax, dword [byte ebp + 0x34] ; VA=006ABEB3
c3_at 0xae99, 5, call near 0x405454 ; VA=006ABEB6
c3_at 0xae9e, 5, call near 0x705944 ; VA=006ABEBB
c3_at 0xaea3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABEC0
c3_at 0xaea6, 6, mov edx, dword [dword eax + 0x128] ; VA=006ABEC3
c3_at 0xaeac, 3, mov eax, dword [byte ebp + 0x38] ; VA=006ABEC9
c3_at 0xaeaf, 5, call near 0x405454 ; VA=006ABECC
c3_at 0xaeb4, 5, call near 0x705944 ; VA=006ABED1
c3_at 0xaeb9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABED6
c3_at 0xaebc, 6, mov edx, dword [dword eax + 0x12c] ; VA=006ABED9
c3_at 0xaec2, 3, mov eax, dword [byte ebp + 0x3c] ; VA=006ABEDF
c3_at 0xaec5, 5, call near 0x405454 ; VA=006ABEE2
c3_at 0xaeca, 5, call near 0x705944 ; VA=006ABEE7
c3_at 0xaecf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABEEC
c3_at 0xaed2, 6, mov edx, dword [dword eax + 0x130] ; VA=006ABEEF
c3_at 0xaed8, 3, mov eax, dword [byte ebp + 0x40] ; VA=006ABEF5
c3_at 0xaedb, 5, call near 0x405454 ; VA=006ABEF8
c3_at 0xaee0, 5, call near 0x705944 ; VA=006ABEFD
c3_at 0xaee5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF02
c3_at 0xaee8, 6, mov edx, dword [dword eax + 0x134] ; VA=006ABF05
c3_at 0xaeee, 3, mov eax, dword [byte ebp + 0x44] ; VA=006ABF0B
c3_at 0xaef1, 5, call near 0x405454 ; VA=006ABF0E
c3_at 0xaef6, 5, call near 0x705944 ; VA=006ABF13
c3_at 0xaefb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF18
c3_at 0xaefe, 6, mov edx, dword [dword eax + 0x138] ; VA=006ABF1B
c3_at 0xaf04, 3, mov eax, dword [byte ebp + 0x48] ; VA=006ABF21
c3_at 0xaf07, 5, call near 0x405454 ; VA=006ABF24
c3_at 0xaf0c, 5, call near 0x705944 ; VA=006ABF29
c3_at 0xaf11, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF2E
c3_at 0xaf14, 6, mov edx, dword [dword eax + 0x13c] ; VA=006ABF31
c3_at 0xaf1a, 3, mov eax, dword [byte ebp + 0x4c] ; VA=006ABF37
c3_at 0xaf1d, 5, call near 0x405454 ; VA=006ABF3A
c3_at 0xaf22, 5, call near 0x705944 ; VA=006ABF3F
c3_at 0xaf27, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF44
c3_at 0xaf2a, 6, mov edx, dword [dword eax + 0x140] ; VA=006ABF47
c3_at 0xaf30, 3, mov eax, dword [byte ebp + 0x50] ; VA=006ABF4D
c3_at 0xaf33, 5, call near 0x405454 ; VA=006ABF50
c3_at 0xaf38, 5, call near 0x705944 ; VA=006ABF55
c3_at 0xaf3d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF5A
c3_at 0xaf40, 6, mov edx, dword [dword eax + 0x144] ; VA=006ABF5D
c3_at 0xaf46, 3, mov eax, dword [byte ebp + 0x54] ; VA=006ABF63
c3_at 0xaf49, 5, call near 0x405454 ; VA=006ABF66
c3_at 0xaf4e, 5, call near 0x705944 ; VA=006ABF6B
c3_at 0xaf53, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF70
c3_at 0xaf56, 6, mov edx, dword [dword eax + 0x148] ; VA=006ABF73
c3_at 0xaf5c, 3, mov eax, dword [byte ebp + 0x58] ; VA=006ABF79
c3_at 0xaf5f, 5, call near 0x405454 ; VA=006ABF7C
c3_at 0xaf64, 5, call near 0x705944 ; VA=006ABF81
c3_at 0xaf69, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF86
c3_at 0xaf6c, 6, mov al, byte [dword eax + 0x14c] ; VA=006ABF89
c3_at 0xaf72, 3, mov edx, dword [byte ebp + 0x60] ; VA=006ABF8F
c3_at 0xaf75, 2, mov byte [edx], al ; VA=006ABF92
c3_at 0xaf77, 5, call near 0x705944 ; VA=006ABF94
c3_at 0xaf7c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ABF99
c3_at 0xaf7f, 6, mov edx, dword [dword eax + 0x150] ; VA=006ABF9C
c3_at 0xaf85, 3, mov eax, dword [byte ebp + 0x5c] ; VA=006ABFA2
c3_at 0xaf88, 5, call near 0x405454 ; VA=006ABFA5
c3_at 0xaf8d, 1, pop ebp ; VA=006ABFAA
c3_at 0xaf8e, 3, ret 0x60 ; VA=006ABFAB
opaque 0xaf91, 0x2ab3ae, 0x2
c3_at 0xaf93, 1, push ebp ; VA=006ABFB0
c3_at 0xaf94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ABFB1
c3_at 0xaf96, 3, mov eax, dword [byte ebp + 8] ; VA=006ABFB3
c3_at 0xaf99, 5, call near 0x4058b0 ; VA=006ABFB6
c3_at 0xaf9e, 3, mov eax, dword [byte ebp + 0xc] ; VA=006ABFBB
c3_at 0xafa1, 5, call near 0x4058b0 ; VA=006ABFBE
c3_at 0xafa6, 3, mov eax, dword [byte ebp + 0x10] ; VA=006ABFC3
c3_at 0xafa9, 5, call near 0x4058b0 ; VA=006ABFC6
c3_at 0xafae, 3, mov eax, dword [byte ebp + 0x34] ; VA=006ABFCB
c3_at 0xafb1, 5, call near 0x4058b0 ; VA=006ABFCE
c3_at 0xafb6, 3, mov eax, dword [byte ebp + 0x38] ; VA=006ABFD3
c3_at 0xafb9, 5, call near 0x4058b0 ; VA=006ABFD6
c3_at 0xafbe, 3, mov eax, dword [byte ebp + 0x3c] ; VA=006ABFDB
c3_at 0xafc1, 5, call near 0x4058b0 ; VA=006ABFDE
c3_at 0xafc6, 3, mov eax, dword [byte ebp + 0x40] ; VA=006ABFE3
c3_at 0xafc9, 5, call near 0x4058b0 ; VA=006ABFE6
c3_at 0xafce, 3, mov eax, dword [byte ebp + 0x44] ; VA=006ABFEB
c3_at 0xafd1, 5, call near 0x4058b0 ; VA=006ABFEE
c3_at 0xafd6, 3, mov eax, dword [byte ebp + 0x48] ; VA=006ABFF3
c3_at 0xafd9, 5, call near 0x4058b0 ; VA=006ABFF6
c3_at 0xafde, 3, mov eax, dword [byte ebp + 0x4c] ; VA=006ABFFB
c3_at 0xafe1, 5, call near 0x4058b0 ; VA=006ABFFE
c3_at 0xafe6, 3, mov eax, dword [byte ebp + 0x50] ; VA=006AC003
c3_at 0xafe9, 5, call near 0x4058b0 ; VA=006AC006
c3_at 0xafee, 3, mov eax, dword [byte ebp + 0x54] ; VA=006AC00B
c3_at 0xaff1, 5, call near 0x4058b0 ; VA=006AC00E
c3_at 0xaff6, 3, mov eax, dword [byte ebp + 0x58] ; VA=006AC013
c3_at 0xaff9, 5, call near 0x4058b0 ; VA=006AC016
c3_at 0xaffe, 3, mov eax, dword [byte ebp + 0x5c] ; VA=006AC01B
c3_at 0xb001, 5, call near 0x4058b0 ; VA=006AC01E
c3_at 0xb006, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC023
c3_at 0xb008, 1, push ebp ; VA=006AC025
c3_at 0xb009, 5, push strict dword 0x6ac228 ; VA=006AC026
c3_at 0xb00e, 3, push dword fs:[eax] ; VA=006AC02B
c3_at 0xb011, 3, mov dword fs:[eax], esp ; VA=006AC02E
c3_at 0xb014, 5, call near 0x705944 ; VA=006AC031
c3_at 0xb019, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC036
c3_at 0xb01c, 3, mov dl, byte [byte ebp + 0x64] ; VA=006AC039
c3_at 0xb01f, 6, mov byte [dword eax + 0xf1], dl ; VA=006AC03C
c3_at 0xb025, 5, call near 0x705944 ; VA=006AC042
c3_at 0xb02a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC047
c3_at 0xb02d, 5, add eax, strict dword 0xf4 ; VA=006AC04A
c3_at 0xb032, 3, mov edx, dword [byte ebp + 8] ; VA=006AC04F
c3_at 0xb035, 5, call near 0x405454 ; VA=006AC052
c3_at 0xb03a, 5, call near 0x705944 ; VA=006AC057
c3_at 0xb03f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC05C
c3_at 0xb042, 5, add eax, strict dword 0xf8 ; VA=006AC05F
c3_at 0xb047, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC064
c3_at 0xb04a, 5, call near 0x405454 ; VA=006AC067
c3_at 0xb04f, 5, call near 0x705944 ; VA=006AC06C
c3_at 0xb054, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC071
c3_at 0xb057, 5, add eax, strict dword 0xfc ; VA=006AC074
c3_at 0xb05c, 3, mov edx, dword [byte ebp + 0x10] ; VA=006AC079
c3_at 0xb05f, 5, call near 0x405454 ; VA=006AC07C
c3_at 0xb064, 5, call near 0x705944 ; VA=006AC081
c3_at 0xb069, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC086
c3_at 0xb06c, 3, mov edx, dword [byte ebp + 0x14] ; VA=006AC089
c3_at 0xb06f, 6, mov dword [dword eax + 0x100], edx ; VA=006AC08C
c3_at 0xb075, 5, call near 0x705944 ; VA=006AC092
c3_at 0xb07a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC097
c3_at 0xb07d, 3, mov edx, dword [byte ebp + 0x18] ; VA=006AC09A
c3_at 0xb080, 6, mov dword [dword eax + 0x104], edx ; VA=006AC09D
c3_at 0xb086, 5, call near 0x705944 ; VA=006AC0A3
c3_at 0xb08b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC0A8
c3_at 0xb08e, 3, mov edx, dword [byte ebp + 0x1c] ; VA=006AC0AB
c3_at 0xb091, 6, mov dword [dword eax + 0x108], edx ; VA=006AC0AE
c3_at 0xb097, 3, mov edx, dword [byte ebp + 0x24] ; VA=006AC0B4
c3_at 0xb09a, 3, mov eax, dword [byte ebp + 0x20] ; VA=006AC0B7
c3_at 0xb09d, 5, call near 0x8484ac ; VA=006AC0BA
c3_at 0xb0a2, 1, push edx ; VA=006AC0BF
c3_at 0xb0a3, 1, push eax ; VA=006AC0C0
c3_at 0xb0a4, 5, call near 0x705944 ; VA=006AC0C1
c3_at 0xb0a9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC0C6
c3_at 0xb0ac, 6, pop dword [dword eax + 0x110] ; VA=006AC0C9
c3_at 0xb0b2, 6, pop dword [dword eax + 0x114] ; VA=006AC0CF
c3_at 0xb0b8, 5, call near 0x705944 ; VA=006AC0D5
c3_at 0xb0bd, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC0DA
c3_at 0xb0c0, 3, mov edx, dword [byte ebp + 0x28] ; VA=006AC0DD
c3_at 0xb0c3, 6, mov dword [dword eax + 0x118], edx ; VA=006AC0E0
c3_at 0xb0c9, 5, call near 0x705944 ; VA=006AC0E6
c3_at 0xb0ce, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC0EB
c3_at 0xb0d1, 3, mov edx, dword [byte ebp + 0x2c] ; VA=006AC0EE
c3_at 0xb0d4, 6, mov dword [dword eax + 0x11c], edx ; VA=006AC0F1
c3_at 0xb0da, 5, call near 0x705944 ; VA=006AC0F7
c3_at 0xb0df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC0FC
c3_at 0xb0e2, 3, mov edx, dword [byte ebp + 0x30] ; VA=006AC0FF
c3_at 0xb0e5, 6, mov dword [dword eax + 0x120], edx ; VA=006AC102
c3_at 0xb0eb, 5, call near 0x705944 ; VA=006AC108
c3_at 0xb0f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC10D
c3_at 0xb0f3, 5, add eax, strict dword 0x124 ; VA=006AC110
c3_at 0xb0f8, 3, mov edx, dword [byte ebp + 0x34] ; VA=006AC115
c3_at 0xb0fb, 5, call near 0x405454 ; VA=006AC118
c3_at 0xb100, 5, call near 0x705944 ; VA=006AC11D
c3_at 0xb105, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC122
c3_at 0xb108, 5, add eax, strict dword 0x128 ; VA=006AC125
c3_at 0xb10d, 3, mov edx, dword [byte ebp + 0x38] ; VA=006AC12A
c3_at 0xb110, 5, call near 0x405454 ; VA=006AC12D
c3_at 0xb115, 5, call near 0x705944 ; VA=006AC132
c3_at 0xb11a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC137
c3_at 0xb11d, 5, add eax, strict dword 0x12c ; VA=006AC13A
c3_at 0xb122, 3, mov edx, dword [byte ebp + 0x3c] ; VA=006AC13F
c3_at 0xb125, 5, call near 0x405454 ; VA=006AC142
c3_at 0xb12a, 5, call near 0x705944 ; VA=006AC147
c3_at 0xb12f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC14C
c3_at 0xb132, 5, add eax, strict dword 0x130 ; VA=006AC14F
c3_at 0xb137, 3, mov edx, dword [byte ebp + 0x40] ; VA=006AC154
c3_at 0xb13a, 5, call near 0x405454 ; VA=006AC157
c3_at 0xb13f, 5, call near 0x705944 ; VA=006AC15C
c3_at 0xb144, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC161
c3_at 0xb147, 5, add eax, strict dword 0x134 ; VA=006AC164
c3_at 0xb14c, 3, mov edx, dword [byte ebp + 0x44] ; VA=006AC169
c3_at 0xb14f, 5, call near 0x405454 ; VA=006AC16C
c3_at 0xb154, 5, call near 0x705944 ; VA=006AC171
c3_at 0xb159, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC176
c3_at 0xb15c, 5, add eax, strict dword 0x138 ; VA=006AC179
c3_at 0xb161, 3, mov edx, dword [byte ebp + 0x48] ; VA=006AC17E
c3_at 0xb164, 5, call near 0x405454 ; VA=006AC181
c3_at 0xb169, 5, call near 0x705944 ; VA=006AC186
c3_at 0xb16e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC18B
c3_at 0xb171, 5, add eax, strict dword 0x13c ; VA=006AC18E
c3_at 0xb176, 3, mov edx, dword [byte ebp + 0x4c] ; VA=006AC193
c3_at 0xb179, 5, call near 0x405454 ; VA=006AC196
c3_at 0xb17e, 5, call near 0x705944 ; VA=006AC19B
c3_at 0xb183, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC1A0
c3_at 0xb186, 5, add eax, strict dword 0x140 ; VA=006AC1A3
c3_at 0xb18b, 3, mov edx, dword [byte ebp + 0x50] ; VA=006AC1A8
c3_at 0xb18e, 5, call near 0x405454 ; VA=006AC1AB
c3_at 0xb193, 5, call near 0x705944 ; VA=006AC1B0
c3_at 0xb198, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC1B5
c3_at 0xb19b, 5, add eax, strict dword 0x144 ; VA=006AC1B8
c3_at 0xb1a0, 3, mov edx, dword [byte ebp + 0x54] ; VA=006AC1BD
c3_at 0xb1a3, 5, call near 0x405454 ; VA=006AC1C0
c3_at 0xb1a8, 5, call near 0x705944 ; VA=006AC1C5
c3_at 0xb1ad, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC1CA
c3_at 0xb1b0, 5, add eax, strict dword 0x148 ; VA=006AC1CD
c3_at 0xb1b5, 3, mov edx, dword [byte ebp + 0x58] ; VA=006AC1D2
c3_at 0xb1b8, 5, call near 0x405454 ; VA=006AC1D5
c3_at 0xb1bd, 5, call near 0x705944 ; VA=006AC1DA
c3_at 0xb1c2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC1DF
c3_at 0xb1c5, 3, mov dl, byte [byte ebp + 0x60] ; VA=006AC1E2
c3_at 0xb1c8, 6, mov byte [dword eax + 0x14c], dl ; VA=006AC1E5
c3_at 0xb1ce, 5, call near 0x705944 ; VA=006AC1EB
c3_at 0xb1d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC1F0
c3_at 0xb1d6, 5, add eax, strict dword 0x150 ; VA=006AC1F3
c3_at 0xb1db, 3, mov edx, dword [byte ebp + 0x5c] ; VA=006AC1F8
c3_at 0xb1de, 5, call near 0x405454 ; VA=006AC1FB
c3_at 0xb1e3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC200
c3_at 0xb1e5, 1, pop edx ; VA=006AC202
c3_at 0xb1e6, 1, pop ecx ; VA=006AC203
c3_at 0xb1e7, 1, pop ecx ; VA=006AC204
c3_at 0xb1e8, 3, mov dword fs:[eax], edx ; VA=006AC205
c3_at 0xb1eb, 5, push strict dword 0x6ac22f ; VA=006AC208
c3_at 0xb1f0, 3, lea eax, [byte ebp + 8] ; VA=006AC20D
c3_at 0xb1f3, 5, mov edx, strict dword 3 ; VA=006AC210
c3_at 0xb1f8, 5, call near 0x405424 ; VA=006AC215
c3_at 0xb1fd, 3, lea eax, [byte ebp + 0x34] ; VA=006AC21A
c3_at 0xb200, 5, mov edx, strict dword 0xb ; VA=006AC21D
c3_at 0xb205, 5, call near 0x405424 ; VA=006AC222
c3_at 0xb20a, 1, ret ; VA=006AC227
opaque 0xb20b, 0x2ab628, 0xc
c3_at 0xb217, 5, call near 0x705944 ; VA=006AC234
c3_at 0xb21c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC239
c3_at 0xb21f, 7, mov byte [dword eax + 0xf1], strict byte 1 ; VA=006AC23C
c3_at 0xb226, 1, ret ; VA=006AC243
c3_at 0xb227, 1, push ebp ; VA=006AC244
c3_at 0xb228, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC245
c3_at 0xb22a, 5, mov eax, strict dword 0x7fffffff ; VA=006AC247
c3_at 0xb22f, 5, call near 0x403a0c ; VA=006AC24C
c3_at 0xb234, 1, cdq ; VA=006AC251
c3_at 0xb235, 1, push edx ; VA=006AC252
c3_at 0xb236, 1, push eax ; VA=006AC253
c3_at 0xb237, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC254
c3_at 0xb23a, 3, mov eax, dword [byte ebp + 8] ; VA=006AC257
c3_at 0xb23d, 5, call near 0x8484d0 ; VA=006AC25A
c3_at 0xb242, 1, pop ebp ; VA=006AC25F
c3_at 0xb243, 3, ret 8 ; VA=006AC260
opaque 0xb246, 0x2ab663, 0x1
c3_at 0xb247, 1, push ebp ; VA=006AC264
c3_at 0xb248, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC265
c3_at 0xb24a, 5, call near 0x705944 ; VA=006AC267
c3_at 0xb24f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC26C
c3_at 0xb252, 6, mov eax, dword [dword eax + 0x1a8] ; VA=006AC26F
c3_at 0xb258, 3, push dword [byte eax + 0x1c] ; VA=006AC275
c3_at 0xb25b, 3, push dword [byte eax + 0x18] ; VA=006AC278
c3_at 0xb25e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC27B
c3_at 0xb261, 3, mov eax, dword [byte ebp + 8] ; VA=006AC27E
c3_at 0xb264, 5, call near 0x8484d0 ; VA=006AC281
c3_at 0xb269, 1, pop ebp ; VA=006AC286
c3_at 0xb26a, 3, ret 8 ; VA=006AC287
opaque 0xb26d, 0x2ab68a, 0x2
c3_at 0xb26f, 1, push ebp ; VA=006AC28C
c3_at 0xb270, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC28D
c3_at 0xb272, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC28F
c3_at 0xb275, 3, mov eax, dword [byte ebp + 8] ; VA=006AC292
c3_at 0xb278, 5, call near 0x8484ac ; VA=006AC295
c3_at 0xb27d, 1, push edx ; VA=006AC29A
c3_at 0xb27e, 1, push eax ; VA=006AC29B
c3_at 0xb27f, 5, call near 0x705944 ; VA=006AC29C
c3_at 0xb284, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC2A1
c3_at 0xb287, 6, mov eax, dword [dword eax + 0x1a8] ; VA=006AC2A4
c3_at 0xb28d, 3, pop dword [byte eax + 0x18] ; VA=006AC2AA
c3_at 0xb290, 3, pop dword [byte eax + 0x1c] ; VA=006AC2AD
c3_at 0xb293, 1, pop ebp ; VA=006AC2B0
c3_at 0xb294, 3, ret 8 ; VA=006AC2B1
c3_at 0xb297, 1, push ebp ; VA=006AC2B4
c3_at 0xb298, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC2B5
c3_at 0xb29a, 5, call near 0x705944 ; VA=006AC2B7
c3_at 0xb29f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC2BC
c3_at 0xb2a2, 6, mov eax, dword [dword eax + 0x1b0] ; VA=006AC2BF
c3_at 0xb2a8, 6, push dword [dword eax + 0x10c] ; VA=006AC2C5
c3_at 0xb2ae, 6, push dword [dword eax + 0x108] ; VA=006AC2CB
c3_at 0xb2b4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC2D1
c3_at 0xb2b7, 3, mov eax, dword [byte ebp + 8] ; VA=006AC2D4
c3_at 0xb2ba, 5, call near 0x8484d0 ; VA=006AC2D7
c3_at 0xb2bf, 1, pop ebp ; VA=006AC2DC
c3_at 0xb2c0, 3, ret 8 ; VA=006AC2DD
c3_at 0xb2c3, 1, push ebp ; VA=006AC2E0
c3_at 0xb2c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC2E1
c3_at 0xb2c6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC2E3
c3_at 0xb2c9, 3, mov eax, dword [byte ebp + 8] ; VA=006AC2E6
c3_at 0xb2cc, 5, call near 0x8484ac ; VA=006AC2E9
c3_at 0xb2d1, 1, push edx ; VA=006AC2EE
c3_at 0xb2d2, 1, push eax ; VA=006AC2EF
c3_at 0xb2d3, 5, call near 0x705944 ; VA=006AC2F0
c3_at 0xb2d8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC2F5
c3_at 0xb2db, 6, mov eax, dword [dword eax + 0x1b0] ; VA=006AC2F8
c3_at 0xb2e1, 6, pop dword [dword eax + 0x108] ; VA=006AC2FE
c3_at 0xb2e7, 6, pop dword [dword eax + 0x10c] ; VA=006AC304
c3_at 0xb2ed, 1, pop ebp ; VA=006AC30A
c3_at 0xb2ee, 3, ret 8 ; VA=006AC30B
opaque 0xb2f1, 0x2ab70e, 0x2
c3_at 0xb2f3, 5, call near 0x705944 ; VA=006AC310
c3_at 0xb2f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC315
c3_at 0xb2fb, 7, mov byte [dword eax + 0xf0], strict byte 1 ; VA=006AC318
c3_at 0xb302, 1, ret ; VA=006AC31F
c3_at 0xb303, 1, push ebp ; VA=006AC320
c3_at 0xb304, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC321
c3_at 0xb306, 2, push strict byte 1 ; VA=006AC323
c3_at 0xb308, 2, push strict byte 0 ; VA=006AC325
c3_at 0xb30a, 3, mov eax, dword [byte ebp + 0xc] ; VA=006AC327
c3_at 0xb30d, 5, call near 0x4058c0 ; VA=006AC32A
c3_at 0xb312, 1, push eax ; VA=006AC32F
c3_at 0xb313, 3, mov eax, dword [byte ebp + 8] ; VA=006AC330
c3_at 0xb316, 5, call near 0x4058c0 ; VA=006AC333
c3_at 0xb31b, 1, push eax ; VA=006AC338
c3_at 0xb31c, 5, push strict dword 0x6ac358 ; VA=006AC339
c3_at 0xb321, 2, push strict byte 0 ; VA=006AC33E
c3_at 0xb323, 5, call near 0x43dc3c ; VA=006AC340
c3_at 0xb328, 5, call near 0x705944 ; VA=006AC345
c3_at 0xb32d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC34A
c3_at 0xb330, 7, mov byte [dword eax + 0xf0], strict byte 1 ; VA=006AC34D
c3_at 0xb337, 1, pop ebp ; VA=006AC354
c3_at 0xb338, 3, ret 8 ; VA=006AC355
opaque 0xb33b, 0x2ab758, 0x5
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006AC320 before RestartApplication
c3_at 0xb343, 5, mov eax, dword [dword 0x8fc9d8] ; VA=006AC360
c3_at 0xb348, 3, mov byte [eax], strict byte 1 ; VA=006AC365
c3_at 0xb34b, 5, call near 0x705944 ; VA=006AC368
c3_at 0xb350, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC36D
c3_at 0xb353, 7, mov byte [dword eax + 0xf0], strict byte 1 ; VA=006AC370
c3_at 0xb35a, 1, ret ; VA=006AC377
c3_at 0xb35b, 1, push ebp ; VA=006AC378
c3_at 0xb35c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC379
c3_at 0xb35e, 5, mov eax, dword [dword 0x8fc9d8] ; VA=006AC37B
c3_at 0xb363, 3, mov byte [eax], strict byte 1 ; VA=006AC380
c3_at 0xb366, 5, mov eax, dword [dword 0x8fcdf4] ; VA=006AC383
c3_at 0xb36b, 3, mov edx, dword [byte ebp + 8] ; VA=006AC388
c3_at 0xb36e, 5, call near 0x405454 ; VA=006AC38B
c3_at 0xb373, 5, call near 0x705944 ; VA=006AC390
c3_at 0xb378, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC395
c3_at 0xb37b, 7, mov byte [dword eax + 0xf0], strict byte 1 ; VA=006AC398
c3_at 0xb382, 1, pop ebp ; VA=006AC39F
c3_at 0xb383, 3, ret 4 ; VA=006AC3A0
opaque 0xb386, 0x2ab7a3, 0x1
c3_at 0xb387, 1, push ebp ; VA=006AC3A4
c3_at 0xb388, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC3A5
c3_at 0xb38a, 2, push strict byte 0 ; VA=006AC3A7
c3_at 0xb38c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC3A9
c3_at 0xb38e, 1, push ebp ; VA=006AC3AB
c3_at 0xb38f, 5, push strict dword 0x6ac3f4 ; VA=006AC3AC
c3_at 0xb394, 3, push dword fs:[eax] ; VA=006AC3B1
c3_at 0xb397, 3, mov dword fs:[eax], esp ; VA=006AC3B4
c3_at 0xb39a, 3, lea edx, [byte ebp - 4] ; VA=006AC3B7
c3_at 0xb39d, 5, mov eax, dword [dword 0x8fc6ac] ; VA=006AC3BA
c3_at 0xb3a2, 2, mov eax, dword [eax] ; VA=006AC3BF
c3_at 0xb3a4, 5, call near 0x47cf44 ; VA=006AC3C1
c3_at 0xb3a9, 3, mov eax, dword [byte ebp - 4] ; VA=006AC3C6
c3_at 0xb3ac, 1, push eax ; VA=006AC3C9
c3_at 0xb3ad, 5, call near 0x705944 ; VA=006AC3CA
c3_at 0xb3b2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC3CF
c3_at 0xb3b5, 3, mov edx, dword [byte eax + 0x7c] ; VA=006AC3D2
c3_at 0xb3b8, 3, mov ecx, dword [byte ebp + 8] ; VA=006AC3D5
c3_at 0xb3bb, 1, pop eax ; VA=006AC3D8
c3_at 0xb3bc, 5, call near 0x846868 ; VA=006AC3D9
c3_at 0xb3c1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC3DE
c3_at 0xb3c3, 1, pop edx ; VA=006AC3E0
c3_at 0xb3c4, 1, pop ecx ; VA=006AC3E1
c3_at 0xb3c5, 1, pop ecx ; VA=006AC3E2
c3_at 0xb3c6, 3, mov dword fs:[eax], edx ; VA=006AC3E3
c3_at 0xb3c9, 5, push strict dword 0x6ac3fb ; VA=006AC3E6
c3_at 0xb3ce, 3, lea eax, [byte ebp - 4] ; VA=006AC3EB
c3_at 0xb3d1, 5, call near 0x405400 ; VA=006AC3EE
c3_at 0xb3d6, 1, ret ; VA=006AC3F3
c3_at 0xb3d7, 5, jmp near 0x404d1c ; VA=006AC3F4
c3_at 0xb3dc, 2, jmp short 0x6ac3eb ; VA=006AC3F9
c3_at 0xb3de, 1, pop ecx ; VA=006AC3FB
c3_at 0xb3df, 1, pop ebp ; VA=006AC3FC
c3_at 0xb3e0, 3, ret 4 ; VA=006AC3FD
c3_at 0xb3e3, 5, call near 0x705944 ; VA=006AC400
c3_at 0xb3e8, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AC405
c3_at 0xb3ec, 2, je short 0x6ac41f ; VA=006AC409
c3_at 0xb3ee, 5, call near 0x705944 ; VA=006AC40B
c3_at 0xb3f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC410
c3_at 0xb3f6, 5, call near 0x7101f0 ; VA=006AC413
c3_at 0xb3fb, 6, mov al, byte [dword eax + 0xd3] ; VA=006AC418
c3_at 0xb401, 1, ret ; VA=006AC41E
c3_at 0xb402, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC41F
c3_at 0xb404, 1, ret ; VA=006AC421
opaque 0xb405, 0x2ab822, 0x2
c3_at 0xb407, 1, push ebp ; VA=006AC424
c3_at 0xb408, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC425
c3_at 0xb40a, 5, call near 0x705944 ; VA=006AC427
c3_at 0xb40f, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AC42C
c3_at 0xb413, 2, je short 0x6ac447 ; VA=006AC430
c3_at 0xb415, 5, call near 0x705944 ; VA=006AC432
c3_at 0xb41a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC437
c3_at 0xb41d, 5, call near 0x7101f0 ; VA=006AC43A
c3_at 0xb422, 3, mov dl, byte [byte ebp + 8] ; VA=006AC43F
c3_at 0xb425, 5, call near 0x5dc58c ; VA=006AC442
c3_at 0xb42a, 1, pop ebp ; VA=006AC447
c3_at 0xb42b, 3, ret 4 ; VA=006AC448
opaque 0xb42e, 0x2ab84b, 0x1
c3_at 0xb42f, 5, call near 0x705944 ; VA=006AC44C
c3_at 0xb434, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC451
c3_at 0xb437, 5, call near 0x7101f0 ; VA=006AC454
c3_at 0xb43c, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC459
c3_at 0xb442, 6, mov eax, dword [dword eax + 0xb4] ; VA=006AC45F
c3_at 0xb448, 1, ret ; VA=006AC465
opaque 0xb449, 0x2ab866, 0x2
c3_at 0xb44b, 1, push ebp ; VA=006AC468
c3_at 0xb44c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC469
c3_at 0xb44e, 1, push ebx ; VA=006AC46B
c3_at 0xb44f, 3, mov ebx, dword [byte ebp + 8] ; VA=006AC46C
c3_at 0xb452, 5, call near 0x705944 ; VA=006AC46F
c3_at 0xb457, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC474
c3_at 0xb45a, 5, call near 0x7101f0 ; VA=006AC477
c3_at 0xb45f, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC47C
c3_at 0xb465, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AC482
c3_at 0xb467, 5, call near 0x81c438 ; VA=006AC484
c3_at 0xb46c, 5, call near 0x705944 ; VA=006AC489
c3_at 0xb471, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC48E
c3_at 0xb474, 5, call near 0x7101f0 ; VA=006AC491
c3_at 0xb479, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC496
c3_at 0xb47f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AC49C
c3_at 0xb481, 5, call near 0x81c4a8 ; VA=006AC49E
c3_at 0xb486, 1, pop ebx ; VA=006AC4A3
c3_at 0xb487, 1, pop ebp ; VA=006AC4A4
c3_at 0xb488, 3, ret 4 ; VA=006AC4A5
c3_at 0xb48b, 1, push ecx ; VA=006AC4A8
c3_at 0xb48c, 5, call near 0x705944 ; VA=006AC4A9
c3_at 0xb491, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC4AE
c3_at 0xb494, 5, call near 0x7101f0 ; VA=006AC4B1
c3_at 0xb499, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC4B6
c3_at 0xb49f, 6, mov eax, dword [dword eax + 0x1a8] ; VA=006AC4BC
c3_at 0xb4a5, 3, mov dword [esp], eax ; VA=006AC4C2
c3_at 0xb4a8, 3, fld dword [esp] ; VA=006AC4C5
c3_at 0xb4ab, 1, pop edx ; VA=006AC4C8
c3_at 0xb4ac, 1, ret ; VA=006AC4C9
opaque 0xb4ad, 0x2ab8ca, 0x2
c3_at 0xb4af, 1, push ebp ; VA=006AC4CC
c3_at 0xb4b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC4CD
c3_at 0xb4b2, 5, call near 0x705944 ; VA=006AC4CF
c3_at 0xb4b7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC4D4
c3_at 0xb4ba, 5, call near 0x7101f0 ; VA=006AC4D7
c3_at 0xb4bf, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC4DC
c3_at 0xb4c5, 3, mov edx, dword [byte ebp + 8] ; VA=006AC4E2
c3_at 0xb4c8, 6, mov dword [dword eax + 0x1a8], edx ; VA=006AC4E5
c3_at 0xb4ce, 1, pop ebp ; VA=006AC4EB
c3_at 0xb4cf, 3, ret 4 ; VA=006AC4EC
opaque 0xb4d2, 0x2ab8ef, 0x1
c3_at 0xb4d3, 1, push ecx ; VA=006AC4F0
c3_at 0xb4d4, 5, call near 0x705944 ; VA=006AC4F1
c3_at 0xb4d9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC4F6
c3_at 0xb4dc, 5, call near 0x7101f0 ; VA=006AC4F9
c3_at 0xb4e1, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC4FE
c3_at 0xb4e7, 6, mov eax, dword [dword eax + 0x188] ; VA=006AC504
c3_at 0xb4ed, 3, mov dword [esp], eax ; VA=006AC50A
c3_at 0xb4f0, 3, fld dword [esp] ; VA=006AC50D
c3_at 0xb4f3, 1, pop edx ; VA=006AC510
c3_at 0xb4f4, 1, ret ; VA=006AC511
opaque 0xb4f5, 0x2ab912, 0x2
c3_at 0xb4f7, 1, push ebp ; VA=006AC514
c3_at 0xb4f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC515
c3_at 0xb4fa, 5, call near 0x705944 ; VA=006AC517
c3_at 0xb4ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC51C
c3_at 0xb502, 5, call near 0x7101f0 ; VA=006AC51F
c3_at 0xb507, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC524
c3_at 0xb50d, 3, mov edx, dword [byte ebp + 8] ; VA=006AC52A
c3_at 0xb510, 6, mov dword [dword eax + 0x188], edx ; VA=006AC52D
c3_at 0xb516, 1, pop ebp ; VA=006AC533
c3_at 0xb517, 3, ret 4 ; VA=006AC534
opaque 0xb51a, 0x2ab937, 0x1
c3_at 0xb51b, 1, push ecx ; VA=006AC538
c3_at 0xb51c, 5, call near 0x705944 ; VA=006AC539
c3_at 0xb521, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC53E
c3_at 0xb524, 5, call near 0x7101f0 ; VA=006AC541
c3_at 0xb529, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC546
c3_at 0xb52f, 6, mov eax, dword [dword eax + 0xf0] ; VA=006AC54C
c3_at 0xb535, 3, mov dword [esp], eax ; VA=006AC552
c3_at 0xb538, 3, fld dword [esp] ; VA=006AC555
c3_at 0xb53b, 1, pop edx ; VA=006AC558
c3_at 0xb53c, 1, ret ; VA=006AC559
opaque 0xb53d, 0x2ab95a, 0x2
c3_at 0xb53f, 1, push ebp ; VA=006AC55C
c3_at 0xb540, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC55D
c3_at 0xb542, 5, call near 0x705944 ; VA=006AC55F
c3_at 0xb547, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC564
c3_at 0xb54a, 5, call near 0x7101f0 ; VA=006AC567
c3_at 0xb54f, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC56C
c3_at 0xb555, 3, mov edx, dword [byte ebp + 8] ; VA=006AC572
c3_at 0xb558, 6, mov dword [dword eax + 0xf0], edx ; VA=006AC575
c3_at 0xb55e, 1, pop ebp ; VA=006AC57B
c3_at 0xb55f, 3, ret 4 ; VA=006AC57C
opaque 0xb562, 0x2ab97f, 0x1
c3_at 0xb563, 1, push ebp ; VA=006AC580
c3_at 0xb564, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC581
c3_at 0xb566, 5, call near 0x705944 ; VA=006AC583
c3_at 0xb56b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC588
c3_at 0xb56e, 5, call near 0x7101f0 ; VA=006AC58B
c3_at 0xb573, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC590
c3_at 0xb579, 6, mov eax, dword [dword eax + 0xcc] ; VA=006AC596
c3_at 0xb57f, 3, mov edx, dword [byte ebp + 8] ; VA=006AC59C
c3_at 0xb582, 2, mov dword [edx], eax ; VA=006AC59F
c3_at 0xb584, 5, call near 0x705944 ; VA=006AC5A1
c3_at 0xb589, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC5A6
c3_at 0xb58c, 5, call near 0x7101f0 ; VA=006AC5A9
c3_at 0xb591, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC5AE
c3_at 0xb597, 6, mov eax, dword [dword eax + 0xd0] ; VA=006AC5B4
c3_at 0xb59d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC5BA
c3_at 0xb5a0, 2, mov dword [edx], eax ; VA=006AC5BD
c3_at 0xb5a2, 1, pop ebp ; VA=006AC5BF
c3_at 0xb5a3, 3, ret 8 ; VA=006AC5C0
opaque 0xb5a6, 0x2ab9c3, 0x1
c3_at 0xb5a7, 1, push ebp ; VA=006AC5C4
c3_at 0xb5a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC5C5
c3_at 0xb5aa, 5, call near 0x705944 ; VA=006AC5C7
c3_at 0xb5af, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC5CC
c3_at 0xb5b2, 5, call near 0x7101f0 ; VA=006AC5CF
c3_at 0xb5b7, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC5D4
c3_at 0xb5bd, 3, mov edx, dword [byte ebp + 8] ; VA=006AC5DA
c3_at 0xb5c0, 6, mov dword [dword eax + 0xcc], edx ; VA=006AC5DD
c3_at 0xb5c6, 5, call near 0x705944 ; VA=006AC5E3
c3_at 0xb5cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC5E8
c3_at 0xb5ce, 5, call near 0x7101f0 ; VA=006AC5EB
c3_at 0xb5d3, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC5F0
c3_at 0xb5d9, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC5F6
c3_at 0xb5dc, 6, mov dword [dword eax + 0xd0], edx ; VA=006AC5F9
c3_at 0xb5e2, 1, pop ebp ; VA=006AC5FF
c3_at 0xb5e3, 3, ret 8 ; VA=006AC600
opaque 0xb5e6, 0x2aba03, 0x1
c3_at 0xb5e7, 1, push ebp ; VA=006AC604
c3_at 0xb5e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC605
c3_at 0xb5ea, 3, fld dword [byte ebp + 8] ; VA=006AC607
c3_at 0xb5ed, 6, fcomp dword [dword 0x6ac634] ; VA=006AC60A
c3_at 0xb5f3, 2, fnstsw ax ; VA=006AC610
c3_at 0xb5f5, 1, sahf ; VA=006AC612
c3_at 0xb5f6, 2, jbe short 0x6ac630 ; VA=006AC613
c3_at 0xb5f8, 3, push dword [byte ebp + 8] ; VA=006AC615
c3_at 0xb5fb, 5, call near 0x705944 ; VA=006AC618
c3_at 0xb600, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC61D
c3_at 0xb603, 5, call near 0x710228 ; VA=006AC620
c3_at 0xb608, 6, mov eax, dword [dword eax + 0xa4] ; VA=006AC625
c3_at 0xb60e, 5, call near 0x872e6c ; VA=006AC62B
c3_at 0xb613, 1, pop ebp ; VA=006AC630
c3_at 0xb614, 3, ret 4 ; VA=006AC631
opaque 0xb617, 0x2aba34, 0x4
c3_at 0xb61b, 1, push ecx ; VA=006AC638
c3_at 0xb61c, 5, call near 0x705944 ; VA=006AC639
c3_at 0xb621, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC63E
c3_at 0xb624, 5, call near 0x710228 ; VA=006AC641
c3_at 0xb629, 6, mov eax, dword [dword eax + 0xa4] ; VA=006AC646
c3_at 0xb62f, 5, call near 0x872e90 ; VA=006AC64C
c3_at 0xb634, 3, fstp dword [esp] ; VA=006AC651
c3_at 0xb637, 1, wait ; VA=006AC654
c3_at 0xb638, 3, fld dword [esp] ; VA=006AC655
c3_at 0xb63b, 1, pop edx ; VA=006AC658
c3_at 0xb63c, 1, ret ; VA=006AC659
opaque 0xb63d, 0x2aba5a, 0x2
c3_at 0xb63f, 1, push ebp ; VA=006AC65C
c3_at 0xb640, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC65D
c3_at 0xb642, 5, call near 0x705944 ; VA=006AC65F
c3_at 0xb647, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC664
c3_at 0xb64a, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AC667
c3_at 0xb650, 3, mov edx, dword [byte ebp + 8] ; VA=006AC66D
c3_at 0xb653, 2, mov dword [edx], eax ; VA=006AC670
c3_at 0xb655, 5, call near 0x705944 ; VA=006AC672
c3_at 0xb65a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC677
c3_at 0xb65d, 6, mov eax, dword [dword eax + 0xcc] ; VA=006AC67A
c3_at 0xb663, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC680
c3_at 0xb666, 2, mov dword [edx], eax ; VA=006AC683
c3_at 0xb668, 5, call near 0x705944 ; VA=006AC685
c3_at 0xb66d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC68A
c3_at 0xb670, 6, fld dword [dword eax + 0xc8] ; VA=006AC68D
c3_at 0xb676, 2, fchs ; VA=006AC693
c3_at 0xb678, 3, mov eax, dword [byte ebp + 0x10] ; VA=006AC695
c3_at 0xb67b, 2, fstp dword [eax] ; VA=006AC698
c3_at 0xb67d, 1, wait ; VA=006AC69A
c3_at 0xb67e, 1, pop ebp ; VA=006AC69B
c3_at 0xb67f, 3, ret 0xc ; VA=006AC69C
opaque 0xb682, 0x2aba9f, 0x1
c3_at 0xb683, 1, push ebp ; VA=006AC6A0
c3_at 0xb684, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC6A1
c3_at 0xb686, 1, push ecx ; VA=006AC6A3
c3_at 0xb687, 5, call near 0x705944 ; VA=006AC6A4
c3_at 0xb68c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC6A9
c3_at 0xb68f, 5, call near 0x7101f8 ; VA=006AC6AC
c3_at 0xb694, 6, mov eax, dword [dword eax + 0xd4] ; VA=006AC6B1
c3_at 0xb69a, 2, sar eax, 1 ; VA=006AC6B7
c3_at 0xb69c, 2, jns short 0x6ac6be ; VA=006AC6B9
c3_at 0xb69e, 3, adc eax, strict byte 0 ; VA=006AC6BB
c3_at 0xb6a1, 3, mov dword [byte ebp - 4], eax ; VA=006AC6BE
c3_at 0xb6a4, 3, fild dword [byte ebp - 4] ; VA=006AC6C1
c3_at 0xb6a7, 3, fadd dword [byte ebp + 8] ; VA=006AC6C4
c3_at 0xb6aa, 3, fstp dword [byte ebp + 8] ; VA=006AC6C7
c3_at 0xb6ad, 1, wait ; VA=006AC6CA
c3_at 0xb6ae, 5, call near 0x705944 ; VA=006AC6CB
c3_at 0xb6b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC6D0
c3_at 0xb6b6, 5, call near 0x7101f8 ; VA=006AC6D3
c3_at 0xb6bb, 6, mov eax, dword [dword eax + 0xd8] ; VA=006AC6D8
c3_at 0xb6c1, 2, sar eax, 1 ; VA=006AC6DE
c3_at 0xb6c3, 2, jns short 0x6ac6e5 ; VA=006AC6E0
c3_at 0xb6c5, 3, adc eax, strict byte 0 ; VA=006AC6E2
c3_at 0xb6c8, 3, mov dword [byte ebp - 4], eax ; VA=006AC6E5
c3_at 0xb6cb, 3, fild dword [byte ebp - 4] ; VA=006AC6E8
c3_at 0xb6ce, 3, fadd dword [byte ebp + 0x10] ; VA=006AC6EB
c3_at 0xb6d1, 3, fstp dword [byte ebp + 0x10] ; VA=006AC6EE
c3_at 0xb6d4, 1, wait ; VA=006AC6F1
c3_at 0xb6d5, 3, fld dword [byte ebp + 8] ; VA=006AC6F2
c3_at 0xb6d8, 6, fcomp dword [dword 0x6ac750] ; VA=006AC6F5
c3_at 0xb6de, 2, fnstsw ax ; VA=006AC6FB
c3_at 0xb6e0, 1, sahf ; VA=006AC6FD
c3_at 0xb6e1, 2, jb short 0x6ac744 ; VA=006AC6FE
c3_at 0xb6e3, 5, call near 0x705944 ; VA=006AC700
c3_at 0xb6e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC705
c3_at 0xb6eb, 5, call near 0x7101f8 ; VA=006AC708
c3_at 0xb6f0, 6, fild dword [dword eax + 0xd4] ; VA=006AC70D
c3_at 0xb6f6, 3, fcomp dword [byte ebp + 8] ; VA=006AC713
c3_at 0xb6f9, 2, fnstsw ax ; VA=006AC716
c3_at 0xb6fb, 1, sahf ; VA=006AC718
c3_at 0xb6fc, 2, jb short 0x6ac744 ; VA=006AC719
c3_at 0xb6fe, 3, fld dword [byte ebp + 0x10] ; VA=006AC71B
c3_at 0xb701, 6, fcomp dword [dword 0x6ac750] ; VA=006AC71E
c3_at 0xb707, 2, fnstsw ax ; VA=006AC724
c3_at 0xb709, 1, sahf ; VA=006AC726
c3_at 0xb70a, 2, jb short 0x6ac744 ; VA=006AC727
c3_at 0xb70c, 5, call near 0x705944 ; VA=006AC729
c3_at 0xb711, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC72E
c3_at 0xb714, 5, call near 0x7101f8 ; VA=006AC731
c3_at 0xb719, 6, fild dword [dword eax + 0xd8] ; VA=006AC736
c3_at 0xb71f, 3, fcomp dword [byte ebp + 0x10] ; VA=006AC73C
c3_at 0xb722, 2, fnstsw ax ; VA=006AC73F
c3_at 0xb724, 1, sahf ; VA=006AC741
c3_at 0xb725, 2, jae short 0x6ac748 ; VA=006AC742
c3_at 0xb727, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC744
c3_at 0xb729, 2, jmp short 0x6ac74a ; VA=006AC746
c3_at 0xb72b, 2, mov al, strict byte 1 ; VA=006AC748
c3_at 0xb72d, 1, pop ecx ; VA=006AC74A
c3_at 0xb72e, 1, pop ebp ; VA=006AC74B
c3_at 0xb72f, 3, ret 0xc ; VA=006AC74C
opaque 0xb732, 0x2abb4f, 0x5
c3_at 0xb737, 1, push ecx ; VA=006AC754
c3_at 0xb738, 5, call near 0x705944 ; VA=006AC755
c3_at 0xb73d, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AC75A
c3_at 0xb741, 2, je short 0x6ac772 ; VA=006AC75E
c3_at 0xb743, 5, call near 0x705944 ; VA=006AC760
c3_at 0xb748, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC765
c3_at 0xb74b, 3, mov eax, dword [byte eax + 0x70] ; VA=006AC768
c3_at 0xb74e, 3, fld qword [byte eax + 0x50] ; VA=006AC76B
c3_at 0xb751, 3, fstp dword [esp] ; VA=006AC76E
c3_at 0xb754, 1, wait ; VA=006AC771
c3_at 0xb755, 3, fld dword [esp] ; VA=006AC772
c3_at 0xb758, 1, pop edx ; VA=006AC775
c3_at 0xb759, 1, ret ; VA=006AC776
opaque 0xb75a, 0x2abb77, 0x1
c3_at 0xb75b, 3, add esp, strict byte -8 ; VA=006AC778
c3_at 0xb75e, 5, call near 0x705944 ; VA=006AC77B
c3_at 0xb763, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AC780
c3_at 0xb767, 2, je short 0x6ac7ec ; VA=006AC784
c3_at 0xb769, 5, call near 0x705944 ; VA=006AC786
c3_at 0xb76e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC78B
c3_at 0xb771, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AC78E
c3_at 0xb774, 7, cmp byte [dword eax + 0xf1], strict byte 1 ; VA=006AC791
c3_at 0xb77b, 2, jne short 0x6ac7c4 ; VA=006AC798
c3_at 0xb77d, 5, call near 0x872ce4 ; VA=006AC79A
c3_at 0xb782, 5, call near 0x872e1c ; VA=006AC79F
c3_at 0xb787, 4, fstp dword [byte esp + 4] ; VA=006AC7A4
c3_at 0xb78b, 1, wait ; VA=006AC7A8
c3_at 0xb78c, 5, call near 0x705944 ; VA=006AC7A9
c3_at 0xb791, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC7AE
c3_at 0xb794, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AC7B1
c3_at 0xb797, 6, fld qword [dword eax + 0x110] ; VA=006AC7B4
c3_at 0xb79d, 4, fdiv dword [byte esp + 4] ; VA=006AC7BA
c3_at 0xb7a1, 3, fstp dword [esp] ; VA=006AC7BE
c3_at 0xb7a4, 1, wait ; VA=006AC7C1
c3_at 0xb7a5, 2, jmp short 0x6ac7ec ; VA=006AC7C2
c3_at 0xb7a7, 5, call near 0x872ce4 ; VA=006AC7C4
c3_at 0xb7ac, 5, call near 0x872e1c ; VA=006AC7C9
c3_at 0xb7b1, 4, fstp dword [byte esp + 4] ; VA=006AC7CE
c3_at 0xb7b5, 1, wait ; VA=006AC7D2
c3_at 0xb7b6, 5, call near 0x705944 ; VA=006AC7D3
c3_at 0xb7bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC7D8
c3_at 0xb7be, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AC7DB
c3_at 0xb7c1, 6, fld qword [dword eax + 0x108] ; VA=006AC7DE
c3_at 0xb7c7, 4, fdiv dword [byte esp + 4] ; VA=006AC7E4
c3_at 0xb7cb, 3, fstp dword [esp] ; VA=006AC7E8
c3_at 0xb7ce, 1, wait ; VA=006AC7EB
c3_at 0xb7cf, 3, fld dword [esp] ; VA=006AC7EC
c3_at 0xb7d2, 1, pop ecx ; VA=006AC7EF
c3_at 0xb7d3, 1, pop edx ; VA=006AC7F0
c3_at 0xb7d4, 1, ret ; VA=006AC7F1
opaque 0xb7d5, 0x2abbf2, 0x2
c3_at 0xb7d7, 3, add esp, strict byte -8 ; VA=006AC7F4
c3_at 0xb7da, 5, call near 0x705944 ; VA=006AC7F7
c3_at 0xb7df, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AC7FC
c3_at 0xb7e3, 2, je short 0x6ac82a ; VA=006AC800
c3_at 0xb7e5, 5, call near 0x872ce4 ; VA=006AC802
c3_at 0xb7ea, 5, call near 0x872e1c ; VA=006AC807
c3_at 0xb7ef, 4, fstp dword [byte esp + 4] ; VA=006AC80C
c3_at 0xb7f3, 1, wait ; VA=006AC810
c3_at 0xb7f4, 5, call near 0x705944 ; VA=006AC811
c3_at 0xb7f9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC816
c3_at 0xb7fc, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AC819
c3_at 0xb7ff, 6, fld qword [dword eax + 0x108] ; VA=006AC81C
c3_at 0xb805, 4, fdiv dword [byte esp + 4] ; VA=006AC822
c3_at 0xb809, 3, fstp dword [esp] ; VA=006AC826
c3_at 0xb80c, 1, wait ; VA=006AC829
c3_at 0xb80d, 3, fld dword [esp] ; VA=006AC82A
c3_at 0xb810, 1, pop ecx ; VA=006AC82D
c3_at 0xb811, 1, pop edx ; VA=006AC82E
c3_at 0xb812, 1, ret ; VA=006AC82F
c3_at 0xb813, 1, push ebp ; VA=006AC830
c3_at 0xb814, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC831
c3_at 0xb816, 5, call near 0x705944 ; VA=006AC833
c3_at 0xb81b, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AC838
c3_at 0xb81f, 2, je short 0x6ac860 ; VA=006AC83C
c3_at 0xb821, 5, call near 0x705944 ; VA=006AC83E
c3_at 0xb826, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC843
c3_at 0xb829, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AC846
c3_at 0xb82c, 5, add eax, strict dword 0x108 ; VA=006AC849
c3_at 0xb831, 1, push eax ; VA=006AC84E
c3_at 0xb832, 5, call near 0x872ce4 ; VA=006AC84F
c3_at 0xb837, 5, call near 0x872e1c ; VA=006AC854
c3_at 0xb83c, 3, fmul dword [byte ebp + 8] ; VA=006AC859
c3_at 0xb83f, 1, pop eax ; VA=006AC85C
c3_at 0xb840, 2, fstp qword [eax] ; VA=006AC85D
c3_at 0xb842, 1, wait ; VA=006AC85F
c3_at 0xb843, 1, pop ebp ; VA=006AC860
c3_at 0xb844, 3, ret 4 ; VA=006AC861
c3_at 0xb847, 1, push ecx ; VA=006AC864
c3_at 0xb848, 5, call near 0x40eff4 ; VA=006AC865
c3_at 0xb84d, 3, fstp dword [esp] ; VA=006AC86A
c3_at 0xb850, 1, wait ; VA=006AC86D
c3_at 0xb851, 3, fld dword [esp] ; VA=006AC86E
c3_at 0xb854, 1, pop edx ; VA=006AC871
c3_at 0xb855, 1, ret ; VA=006AC872
opaque 0xb856, 0x2abc73, 0x1
c3_at 0xb857, 5, call near 0x705944 ; VA=006AC874
c3_at 0xb85c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC879
c3_at 0xb85f, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC87C
c3_at 0xb862, 4, cmp dword [byte eax + 0x18], strict byte 0 ; VA=006AC87F
c3_at 0xb866, 2, je short 0x6ac898 ; VA=006AC883
c3_at 0xb868, 5, call near 0x705944 ; VA=006AC885
c3_at 0xb86d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC88A
c3_at 0xb870, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC88D
c3_at 0xb873, 3, mov eax, dword [byte eax + 0x18] ; VA=006AC890
c3_at 0xb876, 4, movzx eax, byte [byte eax + 0x18] ; VA=006AC893
c3_at 0xb87a, 1, ret ; VA=006AC897
c3_at 0xb87b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC898
c3_at 0xb87d, 1, ret ; VA=006AC89A
opaque 0xb87e, 0x2abc9b, 0x1
c3_at 0xb87f, 1, push ebp ; VA=006AC89C
c3_at 0xb880, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC89D
c3_at 0xb882, 1, push ebx ; VA=006AC89F
c3_at 0xb883, 5, call near 0x705944 ; VA=006AC8A0
c3_at 0xb888, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC8A5
c3_at 0xb88b, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC8A8
c3_at 0xb88e, 4, cmp dword [byte eax + 0x18], strict byte 0 ; VA=006AC8AB
c3_at 0xb892, 2, je short 0x6ac8fe ; VA=006AC8AF
c3_at 0xb894, 5, call near 0x705944 ; VA=006AC8B1
c3_at 0xb899, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC8B6
c3_at 0xb89c, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC8B9
c3_at 0xb89f, 3, mov eax, dword [byte eax + 0x18] ; VA=006AC8BC
c3_at 0xb8a2, 3, mov al, byte [byte eax + 0x18] ; VA=006AC8BF
c3_at 0xb8a5, 3, mov bl, byte [byte ebp + 8] ; VA=006AC8C2
c3_at 0xb8a8, 2, db 0x3a,0xc3 ; VA=006AC8C5 OPAQUE-INSTRUCTION: NASM selects another encoding; original bytes retained explicitly
c3_at 0xb8aa, 2, je short 0x6ac8fe ; VA=006AC8C7
c3_at 0xb8ac, 5, call near 0x705944 ; VA=006AC8C9
c3_at 0xb8b1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC8CE
c3_at 0xb8b4, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC8D1
c3_at 0xb8b7, 3, mov eax, dword [byte eax + 0x18] ; VA=006AC8D4
c3_at 0xb8ba, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AC8D7
c3_at 0xb8bc, 5, call near 0x576e08 ; VA=006AC8D9
c3_at 0xb8c1, 5, call near 0x705944 ; VA=006AC8DE
c3_at 0xb8c6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC8E3
c3_at 0xb8c9, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC8E6
c3_at 0xb8cc, 3, mov eax, dword [byte eax + 0x18] ; VA=006AC8E9
c3_at 0xb8cf, 1, push eax ; VA=006AC8EC
c3_at 0xb8d0, 5, call near 0x705944 ; VA=006AC8ED
c3_at 0xb8d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC8F2
c3_at 0xb8d8, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AC8F5
c3_at 0xb8db, 1, pop edx ; VA=006AC8F8
c3_at 0xb8dc, 5, call near 0x739268 ; VA=006AC8F9
c3_at 0xb8e1, 1, pop ebx ; VA=006AC8FE
c3_at 0xb8e2, 1, pop ebp ; VA=006AC8FF
c3_at 0xb8e3, 3, ret 4 ; VA=006AC900
opaque 0xb8e6, 0x2abd03, 0x1
c3_at 0xb8e7, 1, push ebp ; VA=006AC904
c3_at 0xb8e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC905
c3_at 0xb8ea, 5, call near 0x705944 ; VA=006AC907
c3_at 0xb8ef, 3, mov edx, dword [byte ebp + 8] ; VA=006AC90C
c3_at 0xb8f2, 5, call near 0x706180 ; VA=006AC90F
c3_at 0xb8f7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AC914
c3_at 0xb8f9, 2, je short 0x6ac920 ; VA=006AC916
c3_at 0xb8fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC918
c3_at 0xb8fe, 5, call near 0x78f664 ; VA=006AC91B
c3_at 0xb903, 1, pop ebp ; VA=006AC920
c3_at 0xb904, 3, ret 8 ; VA=006AC921
c3_at 0xb907, 1, push ebp ; VA=006AC924
c3_at 0xb908, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC925
c3_at 0xb90a, 5, call near 0x705944 ; VA=006AC927
c3_at 0xb90f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC92C
c3_at 0xb912, 3, mov eax, dword [byte eax + 0x50] ; VA=006AC92F
c3_at 0xb915, 6, mov eax, dword [dword eax + 0xa0] ; VA=006AC932
c3_at 0xb91b, 3, mov edx, dword [byte ebp + 8] ; VA=006AC938
c3_at 0xb91e, 5, call near 0x567e5c ; VA=006AC93B
c3_at 0xb923, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AC940
c3_at 0xb925, 2, je short 0x6ac94b ; VA=006AC942
c3_at 0xb927, 2, mov dl, strict byte 1 ; VA=006AC944
c3_at 0xb929, 5, call near 0x567a88 ; VA=006AC946
c3_at 0xb92e, 1, pop ebp ; VA=006AC94B
c3_at 0xb92f, 3, ret 4 ; VA=006AC94C
opaque 0xb932, 0x2abd4f, 0x1
c3_at 0xb933, 1, push ebp ; VA=006AC950
c3_at 0xb934, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AC951
c3_at 0xb936, 3, add esp, strict byte -0x14 ; VA=006AC953
c3_at 0xb939, 1, push ebx ; VA=006AC956
c3_at 0xb93a, 1, push esi ; VA=006AC957
c3_at 0xb93b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC958
c3_at 0xb93d, 3, mov dword [byte ebp - 0x14], eax ; VA=006AC95A
c3_at 0xb940, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AC95D
c3_at 0xb942, 1, push ebp ; VA=006AC95F
c3_at 0xb943, 5, push strict dword 0x6aca77 ; VA=006AC960
c3_at 0xb948, 3, push dword fs:[eax] ; VA=006AC965
c3_at 0xb94b, 3, mov dword fs:[eax], esp ; VA=006AC968
c3_at 0xb94e, 5, call near 0x705944 ; VA=006AC96B
c3_at 0xb953, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AC970
c3_at 0xb956, 5, call near 0x710068 ; VA=006AC973
c3_at 0xb95b, 3, mov edx, dword [byte ebp + 8] ; VA=006AC978
c3_at 0xb95e, 5, call near 0x572df0 ; VA=006AC97B
c3_at 0xb963, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AC980
c3_at 0xb965, 6, je near 0x6aca61 ; VA=006AC982
c3_at 0xb96b, 3, mov eax, dword [byte eax + 0x34] ; VA=006AC988
c3_at 0xb96e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AC98B
c3_at 0xb971, 5, call near 0x573f58 ; VA=006AC98E
c3_at 0xb976, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AC993
c3_at 0xb978, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AC995
c3_at 0xb97a, 6, je near 0x6aca61 ; VA=006AC997
c3_at 0xb980, 2, mov dl, strict byte 1 ; VA=006AC99D
c3_at 0xb982, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AC99F
c3_at 0xb984, 5, call near 0x573a88 ; VA=006AC9A1
c3_at 0xb989, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AC9A6
c3_at 0xb98b, 5, call near 0x573ad8 ; VA=006AC9A8
c3_at 0xb990, 4, cmp dword [byte eax + 0x24], strict byte 0 ; VA=006AC9AD
c3_at 0xb994, 6, je near 0x6aca61 ; VA=006AC9B1
c3_at 0xb99a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AC9B7
c3_at 0xb99c, 5, call near 0x573ad8 ; VA=006AC9B9
c3_at 0xb9a1, 3, mov eax, dword [byte eax + 0x24] ; VA=006AC9BE
c3_at 0xb9a4, 5, call near 0x83f088 ; VA=006AC9C1
c3_at 0xb9a9, 1, dec eax ; VA=006AC9C6
c3_at 0xb9aa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AC9C7
c3_at 0xb9ac, 6, jl near 0x6aca61 ; VA=006AC9C9
c3_at 0xb9b2, 1, inc eax ; VA=006AC9CF
c3_at 0xb9b3, 3, mov dword [byte ebp - 0xc], eax ; VA=006AC9D0
c3_at 0xb9b6, 7, mov dword [byte ebp - 4], strict dword 0 ; VA=006AC9D3
c3_at 0xb9bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AC9DA
c3_at 0xb9bf, 5, call near 0x573ad8 ; VA=006AC9DC
c3_at 0xb9c4, 3, mov eax, dword [byte eax + 0x24] ; VA=006AC9E1
c3_at 0xb9c7, 3, mov edx, dword [byte ebp - 4] ; VA=006AC9E4
c3_at 0xb9ca, 5, call near 0x83f060 ; VA=006AC9E7
c3_at 0xb9cf, 5, call near 0x83e724 ; VA=006AC9EC
c3_at 0xb9d4, 2, mov edx, dword [eax] ; VA=006AC9F1
c3_at 0xb9d6, 3, call dword [byte edx + 0x14] ; VA=006AC9F3
c3_at 0xb9d9, 1, dec eax ; VA=006AC9F6
c3_at 0xb9da, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AC9F7
c3_at 0xb9dc, 2, jl short 0x6aca55 ; VA=006AC9F9
c3_at 0xb9de, 1, inc eax ; VA=006AC9FB
c3_at 0xb9df, 3, mov dword [byte ebp - 0x10], eax ; VA=006AC9FC
c3_at 0xb9e2, 7, mov dword [byte ebp - 8], strict dword 0 ; VA=006AC9FF
c3_at 0xb9e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ACA06
c3_at 0xb9eb, 5, call near 0x573ad8 ; VA=006ACA08
c3_at 0xb9f0, 3, mov eax, dword [byte eax + 0x24] ; VA=006ACA0D
c3_at 0xb9f3, 3, mov edx, dword [byte ebp - 4] ; VA=006ACA10
c3_at 0xb9f6, 5, call near 0x83f060 ; VA=006ACA13
c3_at 0xb9fb, 5, call near 0x83e724 ; VA=006ACA18
c3_at 0xba00, 3, lea ecx, [byte ebp - 0x14] ; VA=006ACA1D
c3_at 0xba03, 3, mov edx, dword [byte ebp - 8] ; VA=006ACA20
c3_at 0xba06, 2, mov esi, dword [eax] ; VA=006ACA23
c3_at 0xba08, 3, call dword [byte esi + 0xc] ; VA=006ACA25
c3_at 0xba0b, 3, mov eax, dword [byte ebp - 0x14] ; VA=006ACA28
c3_at 0xba0e, 1, push eax ; VA=006ACA2B
c3_at 0xba0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ACA2C
c3_at 0xba11, 5, call near 0x573a00 ; VA=006ACA2E
c3_at 0xba16, 6, mov eax, dword [dword eax + 0xa0] ; VA=006ACA33
c3_at 0xba1c, 3, mov eax, dword [byte eax + 0x38] ; VA=006ACA39
c3_at 0xba1f, 1, pop edx ; VA=006ACA3C
c3_at 0xba20, 5, call near 0x4f20b4 ; VA=006ACA3D
c3_at 0xba25, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACA42
c3_at 0xba27, 2, je short 0x6aca4d ; VA=006ACA44
c3_at 0xba29, 2, mov dl, strict byte 1 ; VA=006ACA46
c3_at 0xba2b, 5, call near 0x4f08f8 ; VA=006ACA48
c3_at 0xba30, 3, inc dword [byte ebp - 8] ; VA=006ACA4D
c3_at 0xba33, 3, dec dword [byte ebp - 0x10] ; VA=006ACA50
c3_at 0xba36, 2, jne short 0x6aca06 ; VA=006ACA53
c3_at 0xba38, 3, inc dword [byte ebp - 4] ; VA=006ACA55
c3_at 0xba3b, 3, dec dword [byte ebp - 0xc] ; VA=006ACA58
c3_at 0xba3e, 6, jne near 0x6ac9da ; VA=006ACA5B
c3_at 0xba44, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACA61
c3_at 0xba46, 1, pop edx ; VA=006ACA63
c3_at 0xba47, 1, pop ecx ; VA=006ACA64
c3_at 0xba48, 1, pop ecx ; VA=006ACA65
c3_at 0xba49, 3, mov dword fs:[eax], edx ; VA=006ACA66
c3_at 0xba4c, 5, push strict dword 0x6aca7e ; VA=006ACA69
c3_at 0xba51, 3, lea eax, [byte ebp - 0x14] ; VA=006ACA6E
c3_at 0xba54, 5, call near 0x405400 ; VA=006ACA71
c3_at 0xba59, 1, ret ; VA=006ACA76
opaque 0xba5a, 0x2abe77, 0x11
c3_at 0xba6b, 1, push ebp ; VA=006ACA88
c3_at 0xba6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACA89
c3_at 0xba6e, 5, call near 0x705944 ; VA=006ACA8B
c3_at 0xba73, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACA90
c3_at 0xba76, 3, mov eax, dword [byte eax + 0x50] ; VA=006ACA93
c3_at 0xba79, 3, mov eax, dword [byte eax + 0x5c] ; VA=006ACA96
c3_at 0xba7c, 3, mov eax, dword [byte eax + 0x1c] ; VA=006ACA99
c3_at 0xba7f, 3, mov edx, dword [byte ebp + 8] ; VA=006ACA9C
c3_at 0xba82, 5, call near 0x870b20 ; VA=006ACA9F
c3_at 0xba87, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACAA4
c3_at 0xba89, 2, je short 0x6acaaf ; VA=006ACAA6
c3_at 0xba8b, 2, mov dl, strict byte 1 ; VA=006ACAA8
c3_at 0xba8d, 5, call near 0x4f08f8 ; VA=006ACAAA
c3_at 0xba92, 1, pop ebp ; VA=006ACAAF
c3_at 0xba93, 3, ret 4 ; VA=006ACAB0
opaque 0xba96, 0x2abeb3, 0x1
c3_at 0xba97, 1, push ebp ; VA=006ACAB4
c3_at 0xba98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACAB5
c3_at 0xba9a, 1, push ebx ; VA=006ACAB7
c3_at 0xba9b, 1, push esi ; VA=006ACAB8
c3_at 0xba9c, 3, mov ebx, dword [byte ebp + 8] ; VA=006ACAB9
c3_at 0xba9f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006ACABC
c3_at 0xbaa1, 2, jne short 0x6acb0b ; VA=006ACABE
c3_at 0xbaa3, 5, call near 0x705944 ; VA=006ACAC0
c3_at 0xbaa8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACAC5
c3_at 0xbaab, 3, mov eax, dword [byte eax + 0x50] ; VA=006ACAC8
c3_at 0xbaae, 6, mov eax, dword [dword eax + 0x160] ; VA=006ACACB
c3_at 0xbab4, 5, call near 0x8712a8 ; VA=006ACAD1
c3_at 0xbab9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ACAD6
c3_at 0xbabb, 1, dec ebx ; VA=006ACAD8
c3_at 0xbabc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006ACAD9
c3_at 0xbabe, 2, jl short 0x6acb2e ; VA=006ACADB
c3_at 0xbac0, 1, inc ebx ; VA=006ACADD
c3_at 0xbac1, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006ACADE
c3_at 0xbac3, 5, call near 0x705944 ; VA=006ACAE0
c3_at 0xbac8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACAE5
c3_at 0xbacb, 3, mov eax, dword [byte eax + 0x50] ; VA=006ACAE8
c3_at 0xbace, 6, mov eax, dword [dword eax + 0x160] ; VA=006ACAEB
c3_at 0xbad4, 3, mov eax, dword [byte eax + 0x38] ; VA=006ACAF1
c3_at 0xbad7, 3, mov eax, dword [byte eax + 0x34] ; VA=006ACAF4
c3_at 0xbada, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006ACAF7
c3_at 0xbadc, 5, call near 0x4f0be4 ; VA=006ACAF9
c3_at 0xbae1, 2, mov dl, strict byte 1 ; VA=006ACAFE
c3_at 0xbae3, 5, call near 0x4f08f8 ; VA=006ACB00
c3_at 0xbae8, 1, inc esi ; VA=006ACB05
c3_at 0xbae9, 1, dec ebx ; VA=006ACB06
c3_at 0xbaea, 2, jne short 0x6acae0 ; VA=006ACB07
c3_at 0xbaec, 2, jmp short 0x6acb2e ; VA=006ACB09
c3_at 0xbaee, 5, call near 0x705944 ; VA=006ACB0B
c3_at 0xbaf3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACB10
c3_at 0xbaf6, 3, mov eax, dword [byte eax + 0x50] ; VA=006ACB13
c3_at 0xbaf9, 6, mov eax, dword [dword eax + 0x160] ; VA=006ACB16
c3_at 0xbaff, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ACB1C
c3_at 0xbb01, 5, call near 0x870b20 ; VA=006ACB1E
c3_at 0xbb06, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACB23
c3_at 0xbb08, 2, je short 0x6acb2e ; VA=006ACB25
c3_at 0xbb0a, 2, mov dl, strict byte 1 ; VA=006ACB27
c3_at 0xbb0c, 5, call near 0x4f08f8 ; VA=006ACB29
c3_at 0xbb11, 1, pop esi ; VA=006ACB2E
c3_at 0xbb12, 1, pop ebx ; VA=006ACB2F
c3_at 0xbb13, 1, pop ebp ; VA=006ACB30
c3_at 0xbb14, 3, ret 4 ; VA=006ACB31
c3_at 0xbb17, 1, push ebp ; VA=006ACB34
c3_at 0xbb18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACB35
c3_at 0xbb1a, 5, call near 0x705944 ; VA=006ACB37
c3_at 0xbb1f, 5, call near 0x705dbc ; VA=006ACB3C
c3_at 0xbb24, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACB41
c3_at 0xbb26, 2, je short 0x6acb5a ; VA=006ACB43
c3_at 0xbb28, 5, call near 0x705944 ; VA=006ACB45
c3_at 0xbb2d, 5, call near 0x705dbc ; VA=006ACB4A
c3_at 0xbb32, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACB4F
c3_at 0xbb35, 3, mov edx, dword [byte ebp + 8] ; VA=006ACB52
c3_at 0xbb38, 5, call near 0x7a4c00 ; VA=006ACB55
c3_at 0xbb3d, 1, pop ebp ; VA=006ACB5A
c3_at 0xbb3e, 3, ret 4 ; VA=006ACB5B
opaque 0xbb41, 0x2abf5e, 0x2
c3_at 0xbb43, 1, push ebp ; VA=006ACB60
c3_at 0xbb44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACB61
c3_at 0xbb46, 5, call near 0x705944 ; VA=006ACB63
c3_at 0xbb4b, 5, call near 0x705dbc ; VA=006ACB68
c3_at 0xbb50, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACB6D
c3_at 0xbb52, 2, je short 0x6acb86 ; VA=006ACB6F
c3_at 0xbb54, 5, call near 0x705944 ; VA=006ACB71
c3_at 0xbb59, 5, call near 0x705dbc ; VA=006ACB76
c3_at 0xbb5e, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACB7B
c3_at 0xbb61, 3, mov edx, dword [byte ebp + 8] ; VA=006ACB7E
c3_at 0xbb64, 5, call near 0x7a4bbc ; VA=006ACB81
c3_at 0xbb69, 1, pop ebp ; VA=006ACB86
c3_at 0xbb6a, 3, ret 4 ; VA=006ACB87
opaque 0xbb6d, 0x2abf8a, 0x2
c3_at 0xbb6f, 5, call near 0x705944 ; VA=006ACB8C
c3_at 0xbb74, 5, call near 0x705dbc ; VA=006ACB91
c3_at 0xbb79, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACB96
c3_at 0xbb7b, 2, je short 0x6acbc7 ; VA=006ACB98
c3_at 0xbb7d, 5, call near 0x705944 ; VA=006ACB9A
c3_at 0xbb82, 5, call near 0x705dbc ; VA=006ACB9F
c3_at 0xbb87, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACBA4
c3_at 0xbb8a, 5, call near 0x7a4b94 ; VA=006ACBA7
c3_at 0xbb8f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACBAC
c3_at 0xbb91, 2, je short 0x6acbc7 ; VA=006ACBAE
c3_at 0xbb93, 5, call near 0x705944 ; VA=006ACBB0
c3_at 0xbb98, 5, call near 0x705dbc ; VA=006ACBB5
c3_at 0xbb9d, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACBBA
c3_at 0xbba0, 5, call near 0x7a4b94 ; VA=006ACBBD
c3_at 0xbba5, 5, call near 0x7a4a74 ; VA=006ACBC2
c3_at 0xbbaa, 1, ret ; VA=006ACBC7
c3_at 0xbbab, 5, call near 0x705944 ; VA=006ACBC8
c3_at 0xbbb0, 5, call near 0x705dbc ; VA=006ACBCD
c3_at 0xbbb5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACBD2
c3_at 0xbbb7, 2, je short 0x6acc03 ; VA=006ACBD4
c3_at 0xbbb9, 5, call near 0x705944 ; VA=006ACBD6
c3_at 0xbbbe, 5, call near 0x705dbc ; VA=006ACBDB
c3_at 0xbbc3, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACBE0
c3_at 0xbbc6, 5, call near 0x7a4b94 ; VA=006ACBE3
c3_at 0xbbcb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACBE8
c3_at 0xbbcd, 2, je short 0x6acc03 ; VA=006ACBEA
c3_at 0xbbcf, 5, call near 0x705944 ; VA=006ACBEC
c3_at 0xbbd4, 5, call near 0x705dbc ; VA=006ACBF1
c3_at 0xbbd9, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACBF6
c3_at 0xbbdc, 5, call near 0x7a4b94 ; VA=006ACBF9
c3_at 0xbbe1, 5, call near 0x7a4a88 ; VA=006ACBFE
c3_at 0xbbe6, 1, ret ; VA=006ACC03
c3_at 0xbbe7, 5, call near 0x705944 ; VA=006ACC04
c3_at 0xbbec, 4, mov byte [byte eax + 0x6c], strict byte 1 ; VA=006ACC09
c3_at 0xbbf0, 5, call near 0x705944 ; VA=006ACC0D
c3_at 0xbbf5, 5, call near 0x705dbc ; VA=006ACC12
c3_at 0xbbfa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACC17
c3_at 0xbbfc, 2, je short 0x6acc48 ; VA=006ACC19
c3_at 0xbbfe, 5, call near 0x705944 ; VA=006ACC1B
c3_at 0xbc03, 5, call near 0x705dbc ; VA=006ACC20
c3_at 0xbc08, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACC25
c3_at 0xbc0b, 5, call near 0x7a4b94 ; VA=006ACC28
c3_at 0xbc10, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ACC2D
c3_at 0xbc12, 2, je short 0x6acc48 ; VA=006ACC2F
c3_at 0xbc14, 5, call near 0x705944 ; VA=006ACC31
c3_at 0xbc19, 5, call near 0x705dbc ; VA=006ACC36
c3_at 0xbc1e, 3, mov eax, dword [byte eax + 0x44] ; VA=006ACC3B
c3_at 0xbc21, 5, call near 0x7a4b94 ; VA=006ACC3E
c3_at 0xbc26, 5, call near 0x7a4a90 ; VA=006ACC43
c3_at 0xbc2b, 5, call near 0x705944 ; VA=006ACC48
c3_at 0xbc30, 4, mov byte [byte eax + 0x6c], strict byte 0 ; VA=006ACC4D
c3_at 0xbc34, 1, ret ; VA=006ACC51
opaque 0xbc35, 0x2ac052, 0x2
c3_at 0xbc37, 5, call near 0x705944 ; VA=006ACC54
c3_at 0xbc3c, 3, mov al, byte [byte eax + 0x6c] ; VA=006ACC59
c3_at 0xbc3f, 1, ret ; VA=006ACC5C
opaque 0xbc40, 0x2ac05d, 0x3
c3_at 0xbc43, 5, call near 0x705944 ; VA=006ACC60
c3_at 0xbc48, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACC65
c3_at 0xbc4b, 3, mov eax, dword [byte eax + 0x64] ; VA=006ACC68
c3_at 0xbc4e, 6, mov eax, dword [dword eax + 0x164] ; VA=006ACC6B
c3_at 0xbc54, 5, call near 0x75e49c ; VA=006ACC71
c3_at 0xbc59, 1, ret ; VA=006ACC76
opaque 0xbc5a, 0x2ac077, 0x1
c3_at 0xbc5b, 5, call near 0x705944 ; VA=006ACC78
c3_at 0xbc60, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACC7D
c3_at 0xbc63, 3, mov eax, dword [byte eax + 0x68] ; VA=006ACC80
c3_at 0xbc66, 6, mov eax, dword [dword eax + 0xf0] ; VA=006ACC83
c3_at 0xbc6c, 5, call near 0x75e49c ; VA=006ACC89
c3_at 0xbc71, 1, ret ; VA=006ACC8E
opaque 0xbc72, 0x2ac08f, 0x1
c3_at 0xbc73, 1, push ebp ; VA=006ACC90
c3_at 0xbc74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACC91
c3_at 0xbc76, 5, call near 0x705944 ; VA=006ACC93
c3_at 0xbc7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACC98
c3_at 0xbc7e, 3, mov dl, byte [byte ebp + 8] ; VA=006ACC9B
c3_at 0xbc81, 5, call near 0x7175d0 ; VA=006ACC9E
c3_at 0xbc86, 1, pop ebp ; VA=006ACCA3
c3_at 0xbc87, 3, ret 4 ; VA=006ACCA4
opaque 0xbc8a, 0x2ac0a7, 0x1
c3_at 0xbc8b, 5, call near 0x705944 ; VA=006ACCA8
c3_at 0xbc90, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACCAD
c3_at 0xbc93, 5, call near 0x7175c0 ; VA=006ACCB0
c3_at 0xbc98, 1, ret ; VA=006ACCB5
opaque 0xbc99, 0x2ac0b6, 0x2
c3_at 0xbc9b, 1, push ebp ; VA=006ACCB8
c3_at 0xbc9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACCB9
c3_at 0xbc9e, 2, push strict byte 0 ; VA=006ACCBB
c3_at 0xbca0, 1, push ebx ; VA=006ACCBD
c3_at 0xbca1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACCBE
c3_at 0xbca3, 1, push ebp ; VA=006ACCC0
c3_at 0xbca4, 5, push strict dword 0x6accfc ; VA=006ACCC1
c3_at 0xbca9, 3, push dword fs:[eax] ; VA=006ACCC6
c3_at 0xbcac, 3, mov dword fs:[eax], esp ; VA=006ACCC9
c3_at 0xbcaf, 3, lea edx, [byte ebp - 4] ; VA=006ACCCC
c3_at 0xbcb2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006ACCCF
c3_at 0xbcb5, 5, call near 0x40c758 ; VA=006ACCD2
c3_at 0xbcba, 3, mov eax, dword [byte ebp - 4] ; VA=006ACCD7
c3_at 0xbcbd, 1, push eax ; VA=006ACCDA
c3_at 0xbcbe, 3, mov eax, dword [byte ebp + 8] ; VA=006ACCDB
c3_at 0xbcc1, 1, push eax ; VA=006ACCDE
c3_at 0xbcc2, 5, call near 0x6acecc ; VA=006ACCDF
c3_at 0xbcc7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ACCE4
c3_at 0xbcc9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACCE6
c3_at 0xbccb, 1, pop edx ; VA=006ACCE8
c3_at 0xbccc, 1, pop ecx ; VA=006ACCE9
c3_at 0xbccd, 1, pop ecx ; VA=006ACCEA
c3_at 0xbcce, 3, mov dword fs:[eax], edx ; VA=006ACCEB
c3_at 0xbcd1, 5, push strict dword 0x6acd03 ; VA=006ACCEE
c3_at 0xbcd6, 3, lea eax, [byte ebp - 4] ; VA=006ACCF3
c3_at 0xbcd9, 5, call near 0x405400 ; VA=006ACCF6
c3_at 0xbcde, 1, ret ; VA=006ACCFB
opaque 0xbcdf, 0x2ac0fc, 0x10
c3_at 0xbcef, 1, push ebp ; VA=006ACD0C
c3_at 0xbcf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACD0D
c3_at 0xbcf2, 2, push strict byte 0 ; VA=006ACD0F
c3_at 0xbcf4, 1, push ebx ; VA=006ACD11
c3_at 0xbcf5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACD12
c3_at 0xbcf7, 1, push ebp ; VA=006ACD14
c3_at 0xbcf8, 5, push strict dword 0x6acd52 ; VA=006ACD15
c3_at 0xbcfd, 3, push dword fs:[eax] ; VA=006ACD1A
c3_at 0xbd00, 3, mov dword fs:[eax], esp ; VA=006ACD1D
c3_at 0xbd03, 3, lea ecx, [byte ebp - 4] ; VA=006ACD20
c3_at 0xbd06, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ACD23
c3_at 0xbd08, 3, mov al, byte [byte ebp + 0xc] ; VA=006ACD25
c3_at 0xbd0b, 5, call near 0x40cbfc ; VA=006ACD28
c3_at 0xbd10, 3, mov eax, dword [byte ebp - 4] ; VA=006ACD2D
c3_at 0xbd13, 1, push eax ; VA=006ACD30
c3_at 0xbd14, 3, mov eax, dword [byte ebp + 8] ; VA=006ACD31
c3_at 0xbd17, 1, push eax ; VA=006ACD34
c3_at 0xbd18, 5, call near 0x6acecc ; VA=006ACD35
c3_at 0xbd1d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ACD3A
c3_at 0xbd1f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACD3C
c3_at 0xbd21, 1, pop edx ; VA=006ACD3E
c3_at 0xbd22, 1, pop ecx ; VA=006ACD3F
c3_at 0xbd23, 1, pop ecx ; VA=006ACD40
c3_at 0xbd24, 3, mov dword fs:[eax], edx ; VA=006ACD41
c3_at 0xbd27, 5, push strict dword 0x6acd59 ; VA=006ACD44
c3_at 0xbd2c, 3, lea eax, [byte ebp - 4] ; VA=006ACD49
c3_at 0xbd2f, 5, call near 0x405400 ; VA=006ACD4C
c3_at 0xbd34, 1, ret ; VA=006ACD51
opaque 0xbd35, 0x2ac152, 0x12
c3_at 0xbd47, 1, push ebp ; VA=006ACD64
c3_at 0xbd48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACD65
c3_at 0xbd4a, 2, push strict byte 0 ; VA=006ACD67
c3_at 0xbd4c, 1, push ebx ; VA=006ACD69
c3_at 0xbd4d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACD6A
c3_at 0xbd4f, 1, push ebp ; VA=006ACD6C
c3_at 0xbd50, 5, push strict dword 0x6acdaf ; VA=006ACD6D
c3_at 0xbd55, 3, push dword fs:[eax] ; VA=006ACD72
c3_at 0xbd58, 3, mov dword fs:[eax], esp ; VA=006ACD75
c3_at 0xbd5b, 3, fld dword [byte ebp + 0xc] ; VA=006ACD78
c3_at 0xbd5e, 3, add esp, strict byte -0xc ; VA=006ACD7B
c3_at 0xbd61, 3, db 0xdb,0x3c,0x24 ; VA=006ACD7E OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xbd64, 1, wait ; VA=006ACD81
c3_at 0xbd65, 3, lea eax, [byte ebp - 4] ; VA=006ACD82
c3_at 0xbd68, 5, call near 0x89a60c ; VA=006ACD85
c3_at 0xbd6d, 3, mov eax, dword [byte ebp - 4] ; VA=006ACD8A
c3_at 0xbd70, 1, push eax ; VA=006ACD8D
c3_at 0xbd71, 3, mov eax, dword [byte ebp + 8] ; VA=006ACD8E
c3_at 0xbd74, 1, push eax ; VA=006ACD91
c3_at 0xbd75, 5, call near 0x6acecc ; VA=006ACD92
c3_at 0xbd7a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ACD97
c3_at 0xbd7c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACD99
c3_at 0xbd7e, 1, pop edx ; VA=006ACD9B
c3_at 0xbd7f, 1, pop ecx ; VA=006ACD9C
c3_at 0xbd80, 1, pop ecx ; VA=006ACD9D
c3_at 0xbd81, 3, mov dword fs:[eax], edx ; VA=006ACD9E
c3_at 0xbd84, 5, push strict dword 0x6acdb6 ; VA=006ACDA1
c3_at 0xbd89, 3, lea eax, [byte ebp - 4] ; VA=006ACDA6
c3_at 0xbd8c, 5, call near 0x405400 ; VA=006ACDA9
c3_at 0xbd91, 1, ret ; VA=006ACDAE
opaque 0xbd92, 0x2ac1af, 0x11
c3_at 0xbda3, 1, push ebp ; VA=006ACDC0
c3_at 0xbda4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACDC1
c3_at 0xbda6, 2, push strict byte 0 ; VA=006ACDC3
c3_at 0xbda8, 1, push ebx ; VA=006ACDC5
c3_at 0xbda9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACDC6
c3_at 0xbdab, 1, push ebp ; VA=006ACDC8
c3_at 0xbdac, 5, push strict dword 0x6ace04 ; VA=006ACDC9
c3_at 0xbdb1, 3, push dword fs:[eax] ; VA=006ACDCE
c3_at 0xbdb4, 3, mov dword fs:[eax], esp ; VA=006ACDD1
c3_at 0xbdb7, 3, mov eax, dword [byte ebp + 8] ; VA=006ACDD4
c3_at 0xbdba, 1, push eax ; VA=006ACDD7
c3_at 0xbdbb, 3, lea eax, [byte ebp - 4] ; VA=006ACDD8
c3_at 0xbdbe, 1, push eax ; VA=006ACDDB
c3_at 0xbdbf, 5, call near 0x6ada80 ; VA=006ACDDC
c3_at 0xbdc4, 3, mov eax, dword [byte ebp - 4] ; VA=006ACDE1
c3_at 0xbdc7, 3, or edx, strict byte 0xffffffff ; VA=006ACDE4
c3_at 0xbdca, 5, call near 0x40c9b4 ; VA=006ACDE7
c3_at 0xbdcf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ACDEC
c3_at 0xbdd1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACDEE
c3_at 0xbdd3, 1, pop edx ; VA=006ACDF0
c3_at 0xbdd4, 1, pop ecx ; VA=006ACDF1
c3_at 0xbdd5, 1, pop ecx ; VA=006ACDF2
c3_at 0xbdd6, 3, mov dword fs:[eax], edx ; VA=006ACDF3
c3_at 0xbdd9, 5, push strict dword 0x6ace0b ; VA=006ACDF6
c3_at 0xbdde, 3, lea eax, [byte ebp - 4] ; VA=006ACDFB
c3_at 0xbde1, 5, call near 0x405400 ; VA=006ACDFE
c3_at 0xbde6, 1, ret ; VA=006ACE03
opaque 0xbde7, 0x2ac204, 0x10
c3_at 0xbdf7, 1, push ebp ; VA=006ACE14
c3_at 0xbdf8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACE15
c3_at 0xbdfa, 2, push strict byte 0 ; VA=006ACE17
c3_at 0xbdfc, 1, push ebx ; VA=006ACE19
c3_at 0xbdfd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACE1A
c3_at 0xbdff, 1, push ebp ; VA=006ACE1C
c3_at 0xbe00, 5, push strict dword 0x6ace57 ; VA=006ACE1D
c3_at 0xbe05, 3, push dword fs:[eax] ; VA=006ACE22
c3_at 0xbe08, 3, mov dword fs:[eax], esp ; VA=006ACE25
c3_at 0xbe0b, 3, mov eax, dword [byte ebp + 8] ; VA=006ACE28
c3_at 0xbe0e, 1, push eax ; VA=006ACE2B
c3_at 0xbe0f, 3, lea eax, [byte ebp - 4] ; VA=006ACE2C
c3_at 0xbe12, 1, push eax ; VA=006ACE2F
c3_at 0xbe13, 5, call near 0x6ada80 ; VA=006ACE30
c3_at 0xbe18, 3, mov eax, dword [byte ebp - 4] ; VA=006ACE35
c3_at 0xbe1b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ACE38
c3_at 0xbe1d, 5, call near 0x40cb04 ; VA=006ACE3A
c3_at 0xbe22, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ACE3F
c3_at 0xbe24, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACE41
c3_at 0xbe26, 1, pop edx ; VA=006ACE43
c3_at 0xbe27, 1, pop ecx ; VA=006ACE44
c3_at 0xbe28, 1, pop ecx ; VA=006ACE45
c3_at 0xbe29, 3, mov dword fs:[eax], edx ; VA=006ACE46
c3_at 0xbe2c, 5, push strict dword 0x6ace5e ; VA=006ACE49
c3_at 0xbe31, 3, lea eax, [byte ebp - 4] ; VA=006ACE4E
c3_at 0xbe34, 5, call near 0x405400 ; VA=006ACE51
c3_at 0xbe39, 1, ret ; VA=006ACE56
opaque 0xbe3a, 0x2ac257, 0x11
c3_at 0xbe4b, 1, push ebp ; VA=006ACE68
c3_at 0xbe4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACE69
c3_at 0xbe4e, 3, add esp, strict byte -8 ; VA=006ACE6B
c3_at 0xbe51, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACE6E
c3_at 0xbe53, 3, mov dword [byte ebp - 8], eax ; VA=006ACE70
c3_at 0xbe56, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACE73
c3_at 0xbe58, 1, push ebp ; VA=006ACE75
c3_at 0xbe59, 5, push strict dword 0x6acebc ; VA=006ACE76
c3_at 0xbe5e, 3, push dword fs:[eax] ; VA=006ACE7B
c3_at 0xbe61, 3, mov dword fs:[eax], esp ; VA=006ACE7E
c3_at 0xbe64, 5, push strict dword 0xbfff ; VA=006ACE81
c3_at 0xbe69, 5, push strict dword 0x80000000 ; VA=006ACE86
c3_at 0xbe6e, 2, push strict byte 0 ; VA=006ACE8B
c3_at 0xbe70, 3, mov eax, dword [byte ebp + 8] ; VA=006ACE8D
c3_at 0xbe73, 1, push eax ; VA=006ACE90
c3_at 0xbe74, 3, lea eax, [byte ebp - 8] ; VA=006ACE91
c3_at 0xbe77, 1, push eax ; VA=006ACE94
c3_at 0xbe78, 5, call near 0x6ada80 ; VA=006ACE95
c3_at 0xbe7d, 3, mov eax, dword [byte ebp - 8] ; VA=006ACE9A
c3_at 0xbe80, 5, call near 0x89a5d4 ; VA=006ACE9D
c3_at 0xbe85, 3, fstp dword [byte ebp - 4] ; VA=006ACEA2
c3_at 0xbe88, 1, wait ; VA=006ACEA5
c3_at 0xbe89, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ACEA6
c3_at 0xbe8b, 1, pop edx ; VA=006ACEA8
c3_at 0xbe8c, 1, pop ecx ; VA=006ACEA9
c3_at 0xbe8d, 1, pop ecx ; VA=006ACEAA
c3_at 0xbe8e, 3, mov dword fs:[eax], edx ; VA=006ACEAB
c3_at 0xbe91, 5, push strict dword 0x6acec3 ; VA=006ACEAE
c3_at 0xbe96, 3, lea eax, [byte ebp - 8] ; VA=006ACEB3
c3_at 0xbe99, 5, call near 0x405400 ; VA=006ACEB6
c3_at 0xbe9e, 1, ret ; VA=006ACEBB
opaque 0xbe9f, 0x2ac2bc, 0x10
c3_at 0xbeaf, 1, push ebp ; VA=006ACECC
c3_at 0xbeb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ACECD
c3_at 0xbeb2, 1, push ecx ; VA=006ACECF
c3_at 0xbeb3, 1, push ebx ; VA=006ACED0
c3_at 0xbeb4, 1, push esi ; VA=006ACED1
c3_at 0xbeb5, 1, push edi ; VA=006ACED2
c3_at 0xbeb6, 3, mov esi, dword [byte ebp + 0xc] ; VA=006ACED3
c3_at 0xbeb9, 3, mov edi, dword [byte ebp + 8] ; VA=006ACED6
c3_at 0xbebc, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006ACED9
c3_at 0xbebe, 5, mov edx, strict dword 0x6ad7b8 ; VA=006ACEDB
c3_at 0xbec3, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ACEE0
c3_at 0xbec5, 5, call near 0x40be30 ; VA=006ACEE2
c3_at 0xbeca, 2, c3rr 0x84, al, al ; test al, al ; VA=006ACEE7
c3_at 0xbecc, 2, je short 0x6acf17 ; VA=006ACEE9
c3_at 0xbece, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ACEEB
c3_at 0xbed0, 5, call near 0x858a40 ; VA=006ACEED
c3_at 0xbed5, 1, push eax ; VA=006ACEF2
c3_at 0xbed6, 5, call near 0x705944 ; VA=006ACEF3
c3_at 0xbedb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACEF8
c3_at 0xbede, 5, call near 0x7101f0 ; VA=006ACEFB
c3_at 0xbee3, 6, mov eax, dword [dword eax + 0xc4] ; VA=006ACF00
c3_at 0xbee9, 6, mov eax, dword [dword eax + 0x190] ; VA=006ACF06
c3_at 0xbeef, 1, pop edx ; VA=006ACF0C
c3_at 0xbef0, 5, call near 0x85ab08 ; VA=006ACF0D
c3_at 0xbef5, 5, jmp near 0x6ad7a5 ; VA=006ACF12
c3_at 0xbefa, 5, mov edx, strict dword 0x6ad7cc ; VA=006ACF17
c3_at 0xbeff, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ACF1C
c3_at 0xbf01, 5, call near 0x40be30 ; VA=006ACF1E
c3_at 0xbf06, 2, c3rr 0x84, al, al ; test al, al ; VA=006ACF23
c3_at 0xbf08, 2, je short 0x6acf47 ; VA=006ACF25
c3_at 0xbf0a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ACF27
c3_at 0xbf0c, 5, call near 0x5da9fc ; VA=006ACF29
c3_at 0xbf11, 1, push eax ; VA=006ACF2E
c3_at 0xbf12, 5, call near 0x705944 ; VA=006ACF2F
c3_at 0xbf17, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACF34
c3_at 0xbf1a, 5, call near 0x7101f0 ; VA=006ACF37
c3_at 0xbf1f, 1, pop edx ; VA=006ACF3C
c3_at 0xbf20, 5, call near 0x5db274 ; VA=006ACF3D
c3_at 0xbf25, 5, jmp near 0x6ad7a5 ; VA=006ACF42
c3_at 0xbf2a, 5, mov edx, strict dword 0x6ad7dc ; VA=006ACF47
c3_at 0xbf2f, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ACF4C
c3_at 0xbf31, 5, call near 0x40be30 ; VA=006ACF4E
c3_at 0xbf36, 2, c3rr 0x84, al, al ; test al, al ; VA=006ACF53
c3_at 0xbf38, 2, je short 0x6acf7a ; VA=006ACF55
c3_at 0xbf3a, 2, mov dl, strict byte 1 ; VA=006ACF57
c3_at 0xbf3c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ACF59
c3_at 0xbf3e, 5, call near 0x40cb04 ; VA=006ACF5B
c3_at 0xbf43, 1, push eax ; VA=006ACF60
c3_at 0xbf44, 5, call near 0x705944 ; VA=006ACF61
c3_at 0xbf49, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACF66
c3_at 0xbf4c, 5, call near 0x7101f0 ; VA=006ACF69
c3_at 0xbf51, 1, pop edx ; VA=006ACF6E
c3_at 0xbf52, 6, mov byte [dword eax + 0x160], dl ; VA=006ACF6F
c3_at 0xbf58, 5, jmp near 0x6ad7a5 ; VA=006ACF75
c3_at 0xbf5d, 5, mov edx, strict dword 0x6ad7f0 ; VA=006ACF7A
c3_at 0xbf62, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ACF7F
c3_at 0xbf64, 5, call near 0x40be30 ; VA=006ACF81
c3_at 0xbf69, 2, c3rr 0x84, al, al ; test al, al ; VA=006ACF86
c3_at 0xbf6b, 2, je short 0x6acfad ; VA=006ACF88
c3_at 0xbf6d, 2, mov dl, strict byte 1 ; VA=006ACF8A
c3_at 0xbf6f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ACF8C
c3_at 0xbf71, 5, call near 0x40cb04 ; VA=006ACF8E
c3_at 0xbf76, 1, push eax ; VA=006ACF93
c3_at 0xbf77, 5, call near 0x705944 ; VA=006ACF94
c3_at 0xbf7c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACF99
c3_at 0xbf7f, 5, call near 0x7101f0 ; VA=006ACF9C
c3_at 0xbf84, 1, pop edx ; VA=006ACFA1
c3_at 0xbf85, 6, mov byte [dword eax + 0x161], dl ; VA=006ACFA2
c3_at 0xbf8b, 5, jmp near 0x6ad7a5 ; VA=006ACFA8
c3_at 0xbf90, 5, mov edx, strict dword 0x6ad804 ; VA=006ACFAD
c3_at 0xbf95, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ACFB2
c3_at 0xbf97, 5, call near 0x40be30 ; VA=006ACFB4
c3_at 0xbf9c, 2, c3rr 0x84, al, al ; test al, al ; VA=006ACFB9
c3_at 0xbf9e, 2, je short 0x6acfe0 ; VA=006ACFBB
c3_at 0xbfa0, 2, mov dl, strict byte 1 ; VA=006ACFBD
c3_at 0xbfa2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ACFBF
c3_at 0xbfa4, 5, call near 0x40cb04 ; VA=006ACFC1
c3_at 0xbfa9, 1, push eax ; VA=006ACFC6
c3_at 0xbfaa, 5, call near 0x705944 ; VA=006ACFC7
c3_at 0xbfaf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACFCC
c3_at 0xbfb2, 5, call near 0x7101f0 ; VA=006ACFCF
c3_at 0xbfb7, 1, pop edx ; VA=006ACFD4
c3_at 0xbfb8, 6, mov byte [dword eax + 0x162], dl ; VA=006ACFD5
c3_at 0xbfbe, 5, jmp near 0x6ad7a5 ; VA=006ACFDB
c3_at 0xbfc3, 5, mov edx, strict dword 0x6ad818 ; VA=006ACFE0
c3_at 0xbfc8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ACFE5
c3_at 0xbfca, 5, call near 0x40be30 ; VA=006ACFE7
c3_at 0xbfcf, 2, c3rr 0x84, al, al ; test al, al ; VA=006ACFEC
c3_at 0xbfd1, 2, je short 0x6ad026 ; VA=006ACFEE
c3_at 0xbfd3, 5, call near 0x705944 ; VA=006ACFF0
c3_at 0xbfd8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ACFF5
c3_at 0xbfdb, 5, call near 0x717998 ; VA=006ACFF8
c3_at 0xbfe0, 3, and eax, strict byte 0x7f ; VA=006ACFFD
c3_at 0xbfe3, 1, push eax ; VA=006AD000
c3_at 0xbfe4, 5, mov eax, dword [dword 0x8fbbdc] ; VA=006AD001
c3_at 0xbfe9, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006AD006
c3_at 0xbfeb, 5, mov edx, strict dword 5 ; VA=006AD008
c3_at 0xbff0, 5, call near 0x895358 ; VA=006AD00D
c3_at 0xbff5, 1, push eax ; VA=006AD012
c3_at 0xbff6, 5, call near 0x705944 ; VA=006AD013
c3_at 0xbffb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD018
c3_at 0xbffe, 1, pop edx ; VA=006AD01B
c3_at 0xbfff, 5, call near 0x717968 ; VA=006AD01C
c3_at 0xc004, 5, jmp near 0x6ad7a5 ; VA=006AD021
c3_at 0xc009, 5, mov edx, strict dword 0x6ad830 ; VA=006AD026
c3_at 0xc00e, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD02B
c3_at 0xc010, 5, call near 0x40be30 ; VA=006AD02D
c3_at 0xc015, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD032
c3_at 0xc017, 2, je short 0x6ad072 ; VA=006AD034
c3_at 0xc019, 5, call near 0x705944 ; VA=006AD036
c3_at 0xc01e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD03B
c3_at 0xc021, 3, mov eax, dword [byte eax + 0x54] ; VA=006AD03E
c3_at 0xc024, 5, call near 0x57c9ec ; VA=006AD041
c3_at 0xc029, 3, and eax, strict byte 0x7f ; VA=006AD046
c3_at 0xc02c, 1, push eax ; VA=006AD049
c3_at 0xc02d, 5, mov eax, dword [dword 0x8fc400] ; VA=006AD04A
c3_at 0xc032, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006AD04F
c3_at 0xc034, 5, mov edx, strict dword 1 ; VA=006AD051
c3_at 0xc039, 5, call near 0x895358 ; VA=006AD056
c3_at 0xc03e, 1, push eax ; VA=006AD05B
c3_at 0xc03f, 5, call near 0x705944 ; VA=006AD05C
c3_at 0xc044, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD061
c3_at 0xc047, 3, mov eax, dword [byte eax + 0x54] ; VA=006AD064
c3_at 0xc04a, 1, pop edx ; VA=006AD067
c3_at 0xc04b, 5, call near 0x57c9f4 ; VA=006AD068
c3_at 0xc050, 5, jmp near 0x6ad7a5 ; VA=006AD06D
c3_at 0xc055, 5, mov edx, strict dword 0x6ad844 ; VA=006AD072
c3_at 0xc05a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD077
c3_at 0xc05c, 5, call near 0x40be30 ; VA=006AD079
c3_at 0xc061, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD07E
c3_at 0xc063, 2, je short 0x6ad0e0 ; VA=006AD080
c3_at 0xc065, 5, call near 0x705944 ; VA=006AD082
c3_at 0xc06a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD087
c3_at 0xc06d, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AD08A
c3_at 0xc070, 3, mov eax, dword [byte eax + 0x28] ; VA=006AD08D
c3_at 0xc073, 4, movzx eax, byte [byte eax + 4] ; VA=006AD090
c3_at 0xc077, 1, push eax ; VA=006AD094
c3_at 0xc078, 5, mov eax, dword [dword 0x8fbdec] ; VA=006AD095
c3_at 0xc07d, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006AD09A
c3_at 0xc07f, 5, mov edx, strict dword 3 ; VA=006AD09C
c3_at 0xc084, 5, call near 0x895358 ; VA=006AD0A1
c3_at 0xc089, 1, push eax ; VA=006AD0A6
c3_at 0xc08a, 5, call near 0x705944 ; VA=006AD0A7
c3_at 0xc08f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD0AC
c3_at 0xc092, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AD0AF
c3_at 0xc095, 3, mov eax, dword [byte eax + 0x28] ; VA=006AD0B2
c3_at 0xc098, 1, pop edx ; VA=006AD0B5
c3_at 0xc099, 5, call near 0x851d04 ; VA=006AD0B6
c3_at 0xc09e, 5, call near 0x705944 ; VA=006AD0BB
c3_at 0xc0a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD0C0
c3_at 0xc0a6, 5, call near 0x7101f0 ; VA=006AD0C3
c3_at 0xc0ab, 6, mov eax, dword [dword eax + 0xb4] ; VA=006AD0C8
c3_at 0xc0b1, 6, mov eax, dword [dword eax + 0xcc] ; VA=006AD0CE
c3_at 0xc0b7, 7, mov byte [dword eax + 0x169], strict byte 1 ; VA=006AD0D4
c3_at 0xc0be, 5, jmp near 0x6ad7a5 ; VA=006AD0DB
c3_at 0xc0c3, 5, mov edx, strict dword 0x6ad85c ; VA=006AD0E0
c3_at 0xc0c8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD0E5
c3_at 0xc0ca, 5, call near 0x40be30 ; VA=006AD0E7
c3_at 0xc0cf, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD0EC
c3_at 0xc0d1, 2, je short 0x6ad15b ; VA=006AD0EE
c3_at 0xc0d3, 5, call near 0x705944 ; VA=006AD0F0
c3_at 0xc0d8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD0F5
c3_at 0xc0db, 3, mov eax, dword [byte eax + 0x54] ; VA=006AD0F8
c3_at 0xc0de, 5, call near 0x57d3a0 ; VA=006AD0FB
c3_at 0xc0e3, 3, and eax, strict byte 0x7f ; VA=006AD100
c3_at 0xc0e6, 1, push eax ; VA=006AD103
c3_at 0xc0e7, 5, mov eax, dword [dword 0x8fc2a4] ; VA=006AD104
c3_at 0xc0ec, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006AD109
c3_at 0xc0ee, 5, mov edx, strict dword 5 ; VA=006AD10B
c3_at 0xc0f3, 5, call near 0x895358 ; VA=006AD110
c3_at 0xc0f8, 3, mov byte [byte ebp - 2], al ; VA=006AD115
c3_at 0xc0fb, 5, call near 0x705944 ; VA=006AD118
c3_at 0xc100, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD11D
c3_at 0xc103, 3, mov eax, dword [byte eax + 0x54] ; VA=006AD120
c3_at 0xc106, 5, call near 0x57d3a0 ; VA=006AD123
c3_at 0xc10b, 3, cmp al, byte [byte ebp - 2] ; VA=006AD128
c3_at 0xc10e, 6, je near 0x6ad7a5 ; VA=006AD12B
c3_at 0xc114, 5, call near 0x705944 ; VA=006AD131
c3_at 0xc119, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD136
c3_at 0xc11c, 3, mov eax, dword [byte eax + 0x54] ; VA=006AD139
c3_at 0xc11f, 3, mov dl, byte [byte ebp - 2] ; VA=006AD13C
c3_at 0xc122, 5, call near 0x57d328 ; VA=006AD13F
c3_at 0xc127, 5, call near 0x705944 ; VA=006AD144
c3_at 0xc12c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD149
c3_at 0xc12f, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD14C
c3_at 0xc132, 2, mov dl, strict byte 1 ; VA=006AD14F
c3_at 0xc134, 5, call near 0x754088 ; VA=006AD151
c3_at 0xc139, 5, jmp near 0x6ad7a5 ; VA=006AD156
c3_at 0xc13e, 5, mov edx, strict dword 0x6ad87c ; VA=006AD15B
c3_at 0xc143, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD160
c3_at 0xc145, 5, call near 0x40be30 ; VA=006AD162
c3_at 0xc14a, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD167
c3_at 0xc14c, 2, je short 0x6ad1ab ; VA=006AD169
c3_at 0xc14e, 5, call near 0x88d8f0 ; VA=006AD16B
c3_at 0xc153, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AD170
c3_at 0xc155, 2, c3rr 0x8a, dl, al ; mov dl, al ; VA=006AD172
c3_at 0xc157, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD174
c3_at 0xc159, 5, call near 0x40c9b4 ; VA=006AD176
c3_at 0xc15e, 3, mov byte [byte ebp - 1], al ; VA=006AD17B
c3_at 0xc161, 5, call near 0x88d8f0 ; VA=006AD17E
c3_at 0xc166, 3, cmp al, byte [byte ebp - 1] ; VA=006AD183
c3_at 0xc169, 6, je near 0x6ad7a5 ; VA=006AD186
c3_at 0xc16f, 3, mov al, byte [byte ebp - 1] ; VA=006AD18C
c3_at 0xc172, 5, call near 0x88d8e8 ; VA=006AD18F
c3_at 0xc177, 5, call near 0x705944 ; VA=006AD194
c3_at 0xc17c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD199
c3_at 0xc17f, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD19C
c3_at 0xc182, 2, mov dl, strict byte 1 ; VA=006AD19F
c3_at 0xc184, 5, call near 0x754088 ; VA=006AD1A1
c3_at 0xc189, 5, jmp near 0x6ad7a5 ; VA=006AD1A6
c3_at 0xc18e, 5, mov edx, strict dword 0x6ad894 ; VA=006AD1AB
c3_at 0xc193, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD1B0
c3_at 0xc195, 5, call near 0x40be30 ; VA=006AD1B2
c3_at 0xc19a, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD1B7
c3_at 0xc19c, 2, je short 0x6ad1dd ; VA=006AD1B9
c3_at 0xc19e, 2, mov dl, strict byte 1 ; VA=006AD1BB
c3_at 0xc1a0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD1BD
c3_at 0xc1a2, 5, call near 0x40cb04 ; VA=006AD1BF
c3_at 0xc1a7, 1, push eax ; VA=006AD1C4
c3_at 0xc1a8, 5, call near 0x705944 ; VA=006AD1C5
c3_at 0xc1ad, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD1CA
c3_at 0xc1b0, 5, call near 0x7101f0 ; VA=006AD1CD
c3_at 0xc1b5, 1, pop edx ; VA=006AD1D2
c3_at 0xc1b6, 5, call near 0x5dc58c ; VA=006AD1D3
c3_at 0xc1bb, 5, jmp near 0x6ad7a5 ; VA=006AD1D8
c3_at 0xc1c0, 5, mov edx, strict dword 0x6ad8b0 ; VA=006AD1DD
c3_at 0xc1c5, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD1E2
c3_at 0xc1c7, 5, call near 0x40be30 ; VA=006AD1E4
c3_at 0xc1cc, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD1E9
c3_at 0xc1ce, 2, je short 0x6ad23e ; VA=006AD1EB
c3_at 0xc1d0, 5, mov edx, strict dword 0x400 ; VA=006AD1ED
c3_at 0xc1d5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD1F2
c3_at 0xc1d7, 5, call near 0x40c9b4 ; VA=006AD1F4
c3_at 0xc1dc, 1, push eax ; VA=006AD1F9
c3_at 0xc1dd, 5, call near 0x705944 ; VA=006AD1FA
c3_at 0xc1e2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD1FF
c3_at 0xc1e5, 5, call near 0x7101f0 ; VA=006AD202
c3_at 0xc1ea, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AD207
c3_at 0xc1f0, 1, pop edx ; VA=006AD20D
c3_at 0xc1f1, 5, call near 0x81c438 ; VA=006AD20E
c3_at 0xc1f6, 5, mov edx, strict dword 0x400 ; VA=006AD213
c3_at 0xc1fb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD218
c3_at 0xc1fd, 5, call near 0x40c9b4 ; VA=006AD21A
c3_at 0xc202, 1, push eax ; VA=006AD21F
c3_at 0xc203, 5, call near 0x705944 ; VA=006AD220
c3_at 0xc208, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD225
c3_at 0xc20b, 5, call near 0x7101f0 ; VA=006AD228
c3_at 0xc210, 6, mov eax, dword [dword eax + 0xc4] ; VA=006AD22D
c3_at 0xc216, 1, pop edx ; VA=006AD233
c3_at 0xc217, 5, call near 0x81c4a8 ; VA=006AD234
c3_at 0xc21c, 5, jmp near 0x6ad7a5 ; VA=006AD239
c3_at 0xc221, 5, mov edx, strict dword 0x6ad8c4 ; VA=006AD23E
c3_at 0xc226, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD243
c3_at 0xc228, 5, call near 0x40be30 ; VA=006AD245
c3_at 0xc22d, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD24A
c3_at 0xc22f, 2, je short 0x6ad2af ; VA=006AD24C
c3_at 0xc231, 2, mov dl, strict byte 1 ; VA=006AD24E
c3_at 0xc233, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD250
c3_at 0xc235, 5, call near 0x40cb04 ; VA=006AD252
c3_at 0xc23a, 1, push eax ; VA=006AD257
c3_at 0xc23b, 5, call near 0x705944 ; VA=006AD258
c3_at 0xc240, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD25D
c3_at 0xc243, 5, call near 0x7101f0 ; VA=006AD260
c3_at 0xc248, 6, mov eax, dword [dword eax + 0x144] ; VA=006AD265
c3_at 0xc24e, 1, pop edx ; VA=006AD26B
c3_at 0xc24f, 6, mov byte [dword eax + 0x104], dl ; VA=006AD26C
c3_at 0xc255, 5, call near 0x705944 ; VA=006AD272
c3_at 0xc25a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD277
c3_at 0xc25d, 5, call near 0x7101f0 ; VA=006AD27A
c3_at 0xc262, 6, mov eax, dword [dword eax + 0x144] ; VA=006AD27F
c3_at 0xc268, 7, cmp byte [dword eax + 0x104], strict byte 0 ; VA=006AD285
c3_at 0xc26f, 6, je near 0x6ad7a5 ; VA=006AD28C
c3_at 0xc275, 5, call near 0x705944 ; VA=006AD292
c3_at 0xc27a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD297
c3_at 0xc27d, 5, call near 0x7101f0 ; VA=006AD29A
c3_at 0xc282, 6, mov eax, dword [dword eax + 0x144] ; VA=006AD29F
c3_at 0xc288, 5, call near 0x778268 ; VA=006AD2A5
c3_at 0xc28d, 5, jmp near 0x6ad7a5 ; VA=006AD2AA
c3_at 0xc292, 5, mov edx, strict dword 0x6ad8e4 ; VA=006AD2AF
c3_at 0xc297, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD2B4
c3_at 0xc299, 5, call near 0x40be30 ; VA=006AD2B6
c3_at 0xc29e, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD2BB
c3_at 0xc2a0, 2, je short 0x6ad2e7 ; VA=006AD2BD
c3_at 0xc2a2, 2, mov dl, strict byte 1 ; VA=006AD2BF
c3_at 0xc2a4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD2C1
c3_at 0xc2a6, 5, call near 0x40cb04 ; VA=006AD2C3
c3_at 0xc2ab, 1, push eax ; VA=006AD2C8
c3_at 0xc2ac, 5, call near 0x705944 ; VA=006AD2C9
c3_at 0xc2b1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD2CE
c3_at 0xc2b4, 5, call near 0x7101f0 ; VA=006AD2D1
c3_at 0xc2b9, 6, mov eax, dword [dword eax + 0x150] ; VA=006AD2D6
c3_at 0xc2bf, 1, pop edx ; VA=006AD2DC
c3_at 0xc2c0, 5, call near 0x7790e4 ; VA=006AD2DD
c3_at 0xc2c5, 5, jmp near 0x6ad7a5 ; VA=006AD2E2
c3_at 0xc2ca, 5, mov edx, strict dword 0x6ad904 ; VA=006AD2E7
c3_at 0xc2cf, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD2EC
c3_at 0xc2d1, 5, call near 0x40be30 ; VA=006AD2EE
c3_at 0xc2d6, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD2F3
c3_at 0xc2d8, 2, je short 0x6ad31f ; VA=006AD2F5
c3_at 0xc2da, 2, mov dl, strict byte 1 ; VA=006AD2F7
c3_at 0xc2dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD2F9
c3_at 0xc2de, 5, call near 0x40cb04 ; VA=006AD2FB
c3_at 0xc2e3, 1, push eax ; VA=006AD300
c3_at 0xc2e4, 5, call near 0x705944 ; VA=006AD301
c3_at 0xc2e9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD306
c3_at 0xc2ec, 5, call near 0x7101f0 ; VA=006AD309
c3_at 0xc2f1, 6, mov eax, dword [dword eax + 0x150] ; VA=006AD30E
c3_at 0xc2f7, 1, pop edx ; VA=006AD314
c3_at 0xc2f8, 2, mov ecx, dword [eax] ; VA=006AD315
c3_at 0xc2fa, 3, call dword [byte ecx + 0x38] ; VA=006AD317
c3_at 0xc2fd, 5, jmp near 0x6ad7a5 ; VA=006AD31A
c3_at 0xc302, 5, mov edx, strict dword 0x6ad924 ; VA=006AD31F
c3_at 0xc307, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD324
c3_at 0xc309, 5, call near 0x40be30 ; VA=006AD326
c3_at 0xc30e, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD32B
c3_at 0xc310, 2, je short 0x6ad353 ; VA=006AD32D
c3_at 0xc312, 2, mov dl, strict byte 1 ; VA=006AD32F
c3_at 0xc314, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD331
c3_at 0xc316, 5, call near 0x40cb04 ; VA=006AD333
c3_at 0xc31b, 1, push eax ; VA=006AD338
c3_at 0xc31c, 5, call near 0x705944 ; VA=006AD339
c3_at 0xc321, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD33E
c3_at 0xc324, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD341
c3_at 0xc327, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD344
c3_at 0xc32d, 1, pop edx ; VA=006AD34A
c3_at 0xc32e, 3, mov byte [byte eax + 0x18], dl ; VA=006AD34B
c3_at 0xc331, 5, jmp near 0x6ad7a5 ; VA=006AD34E
c3_at 0xc336, 5, mov edx, strict dword 0x6ad930 ; VA=006AD353
c3_at 0xc33b, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD358
c3_at 0xc33d, 5, call near 0x40be30 ; VA=006AD35A
c3_at 0xc342, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD35F
c3_at 0xc344, 2, je short 0x6ad392 ; VA=006AD361
c3_at 0xc346, 2, mov dl, strict byte 1 ; VA=006AD363
c3_at 0xc348, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD365
c3_at 0xc34a, 5, call near 0x40cb04 ; VA=006AD367
c3_at 0xc34f, 1, push eax ; VA=006AD36C
c3_at 0xc350, 5, call near 0x705944 ; VA=006AD36D
c3_at 0xc355, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD372
c3_at 0xc358, 5, call near 0x7101f0 ; VA=006AD375
c3_at 0xc35d, 6, mov eax, dword [dword eax + 0xb4] ; VA=006AD37A
c3_at 0xc363, 6, mov eax, dword [dword eax + 0xcc] ; VA=006AD380
c3_at 0xc369, 1, pop edx ; VA=006AD386
c3_at 0xc36a, 6, mov byte [dword eax + 0x180], dl ; VA=006AD387
c3_at 0xc370, 5, jmp near 0x6ad7a5 ; VA=006AD38D
c3_at 0xc375, 5, mov edx, strict dword 0x6ad948 ; VA=006AD392
c3_at 0xc37a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD397
c3_at 0xc37c, 5, call near 0x40be30 ; VA=006AD399
c3_at 0xc381, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD39E
c3_at 0xc383, 2, je short 0x6ad3d1 ; VA=006AD3A0
c3_at 0xc385, 2, mov dl, strict byte 1 ; VA=006AD3A2
c3_at 0xc387, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD3A4
c3_at 0xc389, 5, call near 0x40cb04 ; VA=006AD3A6
c3_at 0xc38e, 1, push eax ; VA=006AD3AB
c3_at 0xc38f, 5, call near 0x705944 ; VA=006AD3AC
c3_at 0xc394, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD3B1
c3_at 0xc397, 5, call near 0x7101f0 ; VA=006AD3B4
c3_at 0xc39c, 6, mov eax, dword [dword eax + 0xb4] ; VA=006AD3B9
c3_at 0xc3a2, 6, mov eax, dword [dword eax + 0xcc] ; VA=006AD3BF
c3_at 0xc3a8, 1, pop edx ; VA=006AD3C5
c3_at 0xc3a9, 6, mov byte [dword eax + 0x181], dl ; VA=006AD3C6
c3_at 0xc3af, 5, jmp near 0x6ad7a5 ; VA=006AD3CC
c3_at 0xc3b4, 5, mov edx, strict dword 0x6ad960 ; VA=006AD3D1
c3_at 0xc3b9, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD3D6
c3_at 0xc3bb, 5, call near 0x40be30 ; VA=006AD3D8
c3_at 0xc3c0, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD3DD
c3_at 0xc3c2, 2, je short 0x6ad410 ; VA=006AD3DF
c3_at 0xc3c4, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AD3E1
c3_at 0xc3c6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD3E3
c3_at 0xc3c8, 5, call near 0x40cb04 ; VA=006AD3E5
c3_at 0xc3cd, 1, push eax ; VA=006AD3EA
c3_at 0xc3ce, 5, call near 0x705944 ; VA=006AD3EB
c3_at 0xc3d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD3F0
c3_at 0xc3d6, 5, call near 0x7101f0 ; VA=006AD3F3
c3_at 0xc3db, 6, mov eax, dword [dword eax + 0xb4] ; VA=006AD3F8
c3_at 0xc3e1, 6, mov eax, dword [dword eax + 0xcc] ; VA=006AD3FE
c3_at 0xc3e7, 1, pop edx ; VA=006AD404
c3_at 0xc3e8, 6, mov byte [dword eax + 0x184], dl ; VA=006AD405
c3_at 0xc3ee, 5, jmp near 0x6ad7a5 ; VA=006AD40B
c3_at 0xc3f3, 5, mov edx, strict dword 0x6ad980 ; VA=006AD410
c3_at 0xc3f8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD415
c3_at 0xc3fa, 5, call near 0x40be30 ; VA=006AD417
c3_at 0xc3ff, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD41C
c3_at 0xc401, 2, je short 0x6ad46c ; VA=006AD41E
c3_at 0xc403, 5, call near 0x705944 ; VA=006AD420
c3_at 0xc408, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD425
c3_at 0xc40b, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD428
c3_at 0xc411, 5, call near 0x8351cc ; VA=006AD42E
c3_at 0xc416, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AD433
c3_at 0xc418, 6, je near 0x6ad7a5 ; VA=006AD435
c3_at 0xc41e, 2, push strict byte 0 ; VA=006AD43B
c3_at 0xc420, 2, push strict byte 0 ; VA=006AD43D
c3_at 0xc422, 2, push strict byte 0 ; VA=006AD43F
c3_at 0xc424, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD441
c3_at 0xc426, 5, call near 0x89a5d4 ; VA=006AD443
c3_at 0xc42b, 3, add esp, strict byte -4 ; VA=006AD448
c3_at 0xc42e, 3, fstp dword [esp] ; VA=006AD44B
c3_at 0xc431, 1, wait ; VA=006AD44E
c3_at 0xc432, 5, call near 0x705944 ; VA=006AD44F
c3_at 0xc437, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD454
c3_at 0xc43a, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD457
c3_at 0xc440, 5, call near 0x8351cc ; VA=006AD45D
c3_at 0xc445, 5, call near 0x5157e4 ; VA=006AD462
c3_at 0xc44a, 5, jmp near 0x6ad7a5 ; VA=006AD467
c3_at 0xc44f, 5, mov edx, strict dword 0x6ad994 ; VA=006AD46C
c3_at 0xc454, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD471
c3_at 0xc456, 5, call near 0x40be30 ; VA=006AD473
c3_at 0xc45b, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD478
c3_at 0xc45d, 2, je short 0x6ad4c8 ; VA=006AD47A
c3_at 0xc45f, 5, call near 0x705944 ; VA=006AD47C
c3_at 0xc464, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD481
c3_at 0xc467, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD484
c3_at 0xc46d, 5, call near 0x8351cc ; VA=006AD48A
c3_at 0xc472, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AD48F
c3_at 0xc474, 6, je near 0x6ad7a5 ; VA=006AD491
c3_at 0xc47a, 2, push strict byte 0 ; VA=006AD497
c3_at 0xc47c, 2, push strict byte 0 ; VA=006AD499
c3_at 0xc47e, 2, push strict byte 0 ; VA=006AD49B
c3_at 0xc480, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD49D
c3_at 0xc482, 5, call near 0x89a5d4 ; VA=006AD49F
c3_at 0xc487, 3, add esp, strict byte -4 ; VA=006AD4A4
c3_at 0xc48a, 3, fstp dword [esp] ; VA=006AD4A7
c3_at 0xc48d, 1, wait ; VA=006AD4AA
c3_at 0xc48e, 5, call near 0x705944 ; VA=006AD4AB
c3_at 0xc493, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD4B0
c3_at 0xc496, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD4B3
c3_at 0xc49c, 5, call near 0x8351cc ; VA=006AD4B9
c3_at 0xc4a1, 5, call near 0x5157a0 ; VA=006AD4BE
c3_at 0xc4a6, 5, jmp near 0x6ad7a5 ; VA=006AD4C3
c3_at 0xc4ab, 5, mov edx, strict dword 0x6ad9a8 ; VA=006AD4C8
c3_at 0xc4b0, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD4CD
c3_at 0xc4b2, 5, call near 0x40be30 ; VA=006AD4CF
c3_at 0xc4b7, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD4D4
c3_at 0xc4b9, 2, je short 0x6ad524 ; VA=006AD4D6
c3_at 0xc4bb, 5, call near 0x705944 ; VA=006AD4D8
c3_at 0xc4c0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD4DD
c3_at 0xc4c3, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD4E0
c3_at 0xc4c9, 5, call near 0x8351cc ; VA=006AD4E6
c3_at 0xc4ce, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AD4EB
c3_at 0xc4d0, 6, je near 0x6ad7a5 ; VA=006AD4ED
c3_at 0xc4d6, 2, push strict byte 0 ; VA=006AD4F3
c3_at 0xc4d8, 2, push strict byte 0 ; VA=006AD4F5
c3_at 0xc4da, 2, push strict byte 0 ; VA=006AD4F7
c3_at 0xc4dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD4F9
c3_at 0xc4de, 5, call near 0x89a5d4 ; VA=006AD4FB
c3_at 0xc4e3, 3, add esp, strict byte -4 ; VA=006AD500
c3_at 0xc4e6, 3, fstp dword [esp] ; VA=006AD503
c3_at 0xc4e9, 1, wait ; VA=006AD506
c3_at 0xc4ea, 5, call near 0x705944 ; VA=006AD507
c3_at 0xc4ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD50C
c3_at 0xc4f2, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD50F
c3_at 0xc4f8, 5, call near 0x8351cc ; VA=006AD515
c3_at 0xc4fd, 5, call near 0x515828 ; VA=006AD51A
c3_at 0xc502, 5, jmp near 0x6ad7a5 ; VA=006AD51F
c3_at 0xc507, 5, mov edx, strict dword 0x6ad9b8 ; VA=006AD524
c3_at 0xc50c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD529
c3_at 0xc50e, 5, call near 0x40be30 ; VA=006AD52B
c3_at 0xc513, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD530
c3_at 0xc515, 2, je short 0x6ad580 ; VA=006AD532
c3_at 0xc517, 5, call near 0x705944 ; VA=006AD534
c3_at 0xc51c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD539
c3_at 0xc51f, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD53C
c3_at 0xc525, 5, call near 0x8351cc ; VA=006AD542
c3_at 0xc52a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AD547
c3_at 0xc52c, 6, je near 0x6ad7a5 ; VA=006AD549
c3_at 0xc532, 2, push strict byte 0 ; VA=006AD54F
c3_at 0xc534, 2, push strict byte 0 ; VA=006AD551
c3_at 0xc536, 2, push strict byte 0 ; VA=006AD553
c3_at 0xc538, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD555
c3_at 0xc53a, 5, call near 0x89a5d4 ; VA=006AD557
c3_at 0xc53f, 3, add esp, strict byte -4 ; VA=006AD55C
c3_at 0xc542, 3, fstp dword [esp] ; VA=006AD55F
c3_at 0xc545, 1, wait ; VA=006AD562
c3_at 0xc546, 5, call near 0x705944 ; VA=006AD563
c3_at 0xc54b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD568
c3_at 0xc54e, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD56B
c3_at 0xc554, 5, call near 0x8351cc ; VA=006AD571
c3_at 0xc559, 5, call near 0x51586c ; VA=006AD576
c3_at 0xc55e, 5, jmp near 0x6ad7a5 ; VA=006AD57B
c3_at 0xc563, 5, mov edx, strict dword 0x6ad9cc ; VA=006AD580
c3_at 0xc568, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD585
c3_at 0xc56a, 5, call near 0x40be30 ; VA=006AD587
c3_at 0xc56f, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD58C
c3_at 0xc571, 2, je short 0x6ad5dc ; VA=006AD58E
c3_at 0xc573, 5, call near 0x705944 ; VA=006AD590
c3_at 0xc578, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD595
c3_at 0xc57b, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD598
c3_at 0xc581, 5, call near 0x8351cc ; VA=006AD59E
c3_at 0xc586, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AD5A3
c3_at 0xc588, 6, je near 0x6ad7a5 ; VA=006AD5A5
c3_at 0xc58e, 2, push strict byte 0 ; VA=006AD5AB
c3_at 0xc590, 2, push strict byte 0 ; VA=006AD5AD
c3_at 0xc592, 2, push strict byte 0 ; VA=006AD5AF
c3_at 0xc594, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD5B1
c3_at 0xc596, 5, call near 0x89a5d4 ; VA=006AD5B3
c3_at 0xc59b, 3, add esp, strict byte -4 ; VA=006AD5B8
c3_at 0xc59e, 3, fstp dword [esp] ; VA=006AD5BB
c3_at 0xc5a1, 1, wait ; VA=006AD5BE
c3_at 0xc5a2, 5, call near 0x705944 ; VA=006AD5BF
c3_at 0xc5a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD5C4
c3_at 0xc5aa, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD5C7
c3_at 0xc5b0, 5, call near 0x8351cc ; VA=006AD5CD
c3_at 0xc5b5, 5, call near 0x51572c ; VA=006AD5D2
c3_at 0xc5ba, 5, jmp near 0x6ad7a5 ; VA=006AD5D7
c3_at 0xc5bf, 5, mov edx, strict dword 0x6ad9e4 ; VA=006AD5DC
c3_at 0xc5c4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD5E1
c3_at 0xc5c6, 5, call near 0x40be30 ; VA=006AD5E3
c3_at 0xc5cb, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD5E8
c3_at 0xc5cd, 2, je short 0x6ad638 ; VA=006AD5EA
c3_at 0xc5cf, 5, call near 0x705944 ; VA=006AD5EC
c3_at 0xc5d4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD5F1
c3_at 0xc5d7, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD5F4
c3_at 0xc5dd, 5, call near 0x8351cc ; VA=006AD5FA
c3_at 0xc5e2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AD5FF
c3_at 0xc5e4, 6, je near 0x6ad7a5 ; VA=006AD601
c3_at 0xc5ea, 2, push strict byte 0 ; VA=006AD607
c3_at 0xc5ec, 2, push strict byte 0 ; VA=006AD609
c3_at 0xc5ee, 2, push strict byte 0 ; VA=006AD60B
c3_at 0xc5f0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD60D
c3_at 0xc5f2, 5, call near 0x89a5d4 ; VA=006AD60F
c3_at 0xc5f7, 3, add esp, strict byte -4 ; VA=006AD614
c3_at 0xc5fa, 3, fstp dword [esp] ; VA=006AD617
c3_at 0xc5fd, 1, wait ; VA=006AD61A
c3_at 0xc5fe, 5, call near 0x705944 ; VA=006AD61B
c3_at 0xc603, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD620
c3_at 0xc606, 6, mov eax, dword [dword eax + 0x88] ; VA=006AD623
c3_at 0xc60c, 5, call near 0x8351cc ; VA=006AD629
c3_at 0xc611, 5, call near 0x515cb4 ; VA=006AD62E
c3_at 0xc616, 5, jmp near 0x6ad7a5 ; VA=006AD633
c3_at 0xc61b, 5, mov edx, strict dword 0x6ad9fc ; VA=006AD638
c3_at 0xc620, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD63D
c3_at 0xc622, 5, call near 0x40be30 ; VA=006AD63F
c3_at 0xc627, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD644
c3_at 0xc629, 2, je short 0x6ad679 ; VA=006AD646
c3_at 0xc62b, 5, call near 0x705944 ; VA=006AD648
c3_at 0xc630, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD64D
c3_at 0xc633, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD650
c3_at 0xc636, 3, mov eax, dword [byte eax + 0x24] ; VA=006AD653
c3_at 0xc639, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD656
c3_at 0xc63b, 5, call near 0x40be30 ; VA=006AD658
c3_at 0xc640, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AD65D
c3_at 0xc642, 3, xor bl, strict byte 1 ; VA=006AD65F
c3_at 0xc645, 5, call near 0x705944 ; VA=006AD662
c3_at 0xc64a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD667
c3_at 0xc64d, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD66A
c3_at 0xc650, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD66D
c3_at 0xc652, 5, call near 0x74da28 ; VA=006AD66F
c3_at 0xc657, 5, jmp near 0x6ad7a5 ; VA=006AD674
c3_at 0xc65c, 5, mov edx, strict dword 0x6ada10 ; VA=006AD679
c3_at 0xc661, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD67E
c3_at 0xc663, 5, call near 0x40be30 ; VA=006AD680
c3_at 0xc668, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD685
c3_at 0xc66a, 2, je short 0x6ad6ba ; VA=006AD687
c3_at 0xc66c, 5, call near 0x705944 ; VA=006AD689
c3_at 0xc671, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD68E
c3_at 0xc674, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD691
c3_at 0xc677, 3, mov eax, dword [byte eax + 0x64] ; VA=006AD694
c3_at 0xc67a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD697
c3_at 0xc67c, 5, call near 0x40be30 ; VA=006AD699
c3_at 0xc681, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AD69E
c3_at 0xc683, 3, xor bl, strict byte 1 ; VA=006AD6A0
c3_at 0xc686, 5, call near 0x705944 ; VA=006AD6A3
c3_at 0xc68b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD6A8
c3_at 0xc68e, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD6AB
c3_at 0xc691, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD6AE
c3_at 0xc693, 5, call near 0x74d828 ; VA=006AD6B0
c3_at 0xc698, 5, jmp near 0x6ad7a5 ; VA=006AD6B5
c3_at 0xc69d, 5, mov edx, strict dword 0x6ada24 ; VA=006AD6BA
c3_at 0xc6a2, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD6BF
c3_at 0xc6a4, 5, call near 0x40be30 ; VA=006AD6C1
c3_at 0xc6a9, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD6C6
c3_at 0xc6ab, 2, je short 0x6ad6fe ; VA=006AD6C8
c3_at 0xc6ad, 5, call near 0x705944 ; VA=006AD6CA
c3_at 0xc6b2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD6CF
c3_at 0xc6b5, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD6D2
c3_at 0xc6b8, 6, mov eax, dword [dword eax + 0x9c] ; VA=006AD6D5
c3_at 0xc6be, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD6DB
c3_at 0xc6c0, 5, call near 0x40be30 ; VA=006AD6DD
c3_at 0xc6c5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AD6E2
c3_at 0xc6c7, 3, xor bl, strict byte 1 ; VA=006AD6E4
c3_at 0xc6ca, 5, call near 0x705944 ; VA=006AD6E7
c3_at 0xc6cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD6EC
c3_at 0xc6d2, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD6EF
c3_at 0xc6d5, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD6F2
c3_at 0xc6d7, 5, call near 0x74d5c4 ; VA=006AD6F4
c3_at 0xc6dc, 5, jmp near 0x6ad7a5 ; VA=006AD6F9
c3_at 0xc6e1, 5, mov edx, strict dword 0x6ada3c ; VA=006AD6FE
c3_at 0xc6e6, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD703
c3_at 0xc6e8, 5, call near 0x40be30 ; VA=006AD705
c3_at 0xc6ed, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD70A
c3_at 0xc6ef, 2, je short 0x6ad73f ; VA=006AD70C
c3_at 0xc6f1, 5, call near 0x705944 ; VA=006AD70E
c3_at 0xc6f6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD713
c3_at 0xc6f9, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD716
c3_at 0xc6fc, 6, mov eax, dword [dword eax + 0xa4] ; VA=006AD719
c3_at 0xc702, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD71F
c3_at 0xc704, 5, call near 0x40be30 ; VA=006AD721
c3_at 0xc709, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AD726
c3_at 0xc70b, 3, xor bl, strict byte 1 ; VA=006AD728
c3_at 0xc70e, 5, call near 0x705944 ; VA=006AD72B
c3_at 0xc713, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD730
c3_at 0xc716, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD733
c3_at 0xc719, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD736
c3_at 0xc71b, 5, call near 0x74d634 ; VA=006AD738
c3_at 0xc720, 2, jmp short 0x6ad7a5 ; VA=006AD73D
c3_at 0xc722, 5, mov edx, strict dword 0x6ada54 ; VA=006AD73F
c3_at 0xc727, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD744
c3_at 0xc729, 5, call near 0x40be30 ; VA=006AD746
c3_at 0xc72e, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD74B
c3_at 0xc730, 2, je short 0x6ad77d ; VA=006AD74D
c3_at 0xc732, 5, call near 0x705944 ; VA=006AD74F
c3_at 0xc737, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD754
c3_at 0xc73a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD757
c3_at 0xc73d, 3, mov eax, dword [byte eax + 0x3c] ; VA=006AD75A
c3_at 0xc740, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD75D
c3_at 0xc742, 5, call near 0x40be30 ; VA=006AD75F
c3_at 0xc747, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AD764
c3_at 0xc749, 3, xor bl, strict byte 1 ; VA=006AD766
c3_at 0xc74c, 5, call near 0x705944 ; VA=006AD769
c3_at 0xc751, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD76E
c3_at 0xc754, 3, mov eax, dword [byte eax + 0x50] ; VA=006AD771
c3_at 0xc757, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AD774
c3_at 0xc759, 5, call near 0x74dcc4 ; VA=006AD776
c3_at 0xc75e, 2, jmp short 0x6ad7a5 ; VA=006AD77B
c3_at 0xc760, 5, mov edx, strict dword 0x6ada68 ; VA=006AD77D
c3_at 0xc765, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006AD782
c3_at 0xc767, 5, call near 0x40be30 ; VA=006AD784
c3_at 0xc76c, 2, c3rr 0x84, al, al ; test al, al ; VA=006AD789
c3_at 0xc76e, 2, je short 0x6ad7a5 ; VA=006AD78B
c3_at 0xc770, 2, mov dl, strict byte 1 ; VA=006AD78D
c3_at 0xc772, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AD78F
c3_at 0xc774, 5, call near 0x40cb04 ; VA=006AD791
c3_at 0xc779, 1, push eax ; VA=006AD796
c3_at 0xc77a, 5, call near 0x705944 ; VA=006AD797
c3_at 0xc77f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AD79C
c3_at 0xc782, 1, pop edx ; VA=006AD79F
c3_at 0xc783, 5, call near 0x717ab0 ; VA=006AD7A0
c3_at 0xc788, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AD7A5
c3_at 0xc78a, 1, pop edi ; VA=006AD7A7
c3_at 0xc78b, 1, pop esi ; VA=006AD7A8
c3_at 0xc78c, 1, pop ebx ; VA=006AD7A9
c3_at 0xc78d, 1, pop ecx ; VA=006AD7AA
c3_at 0xc78e, 1, pop ebp ; VA=006AD7AB
c3_at 0xc78f, 3, ret 8 ; VA=006AD7AC
opaque 0xc792, 0x2acbaf, 0x2ce
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006ACECC before GetProjectOptionAsString
c3_at 0xca63, 1, push ebp ; VA=006ADA80
c3_at 0xca64, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ADA81
c3_at 0xca66, 1, push ebx ; VA=006ADA83
c3_at 0xca67, 1, push esi ; VA=006ADA84
c3_at 0xca68, 3, mov ebx, dword [byte ebp + 8] ; VA=006ADA85
c3_at 0xca6b, 3, mov esi, dword [byte ebp + 0xc] ; VA=006ADA88
c3_at 0xca6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADA8B
c3_at 0xca70, 5, call near 0x405400 ; VA=006ADA8D
c3_at 0xca75, 5, mov edx, strict dword 0x6ae188 ; VA=006ADA92
c3_at 0xca7a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADA97
c3_at 0xca7c, 5, call near 0x40be30 ; VA=006ADA99
c3_at 0xca81, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADA9E
c3_at 0xca83, 2, je short 0x6adacd ; VA=006ADAA0
c3_at 0xca85, 5, call near 0x705944 ; VA=006ADAA2
c3_at 0xca8a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADAA7
c3_at 0xca8d, 5, call near 0x7101f0 ; VA=006ADAAA
c3_at 0xca92, 6, mov eax, dword [dword eax + 0xc4] ; VA=006ADAAF
c3_at 0xca98, 6, mov eax, dword [dword eax + 0x190] ; VA=006ADAB5
c3_at 0xca9e, 6, mov al, byte [dword eax + 0x80] ; VA=006ADABB
c3_at 0xcaa4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ADAC1
c3_at 0xcaa6, 5, call near 0x858a24 ; VA=006ADAC3
c3_at 0xcaab, 5, jmp near 0x6ae178 ; VA=006ADAC8
c3_at 0xcab0, 5, mov edx, strict dword 0x6ae19c ; VA=006ADACD
c3_at 0xcab5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADAD2
c3_at 0xcab7, 5, call near 0x40be30 ; VA=006ADAD4
c3_at 0xcabc, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADAD9
c3_at 0xcabe, 2, je short 0x6adb04 ; VA=006ADADB
c3_at 0xcac0, 5, call near 0x705944 ; VA=006ADADD
c3_at 0xcac5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADAE2
c3_at 0xcac8, 5, call near 0x7101f0 ; VA=006ADAE5
c3_at 0xcacd, 6, mov eax, dword [dword eax + 0x144] ; VA=006ADAEA
c3_at 0xcad3, 6, mov al, byte [dword eax + 0x104] ; VA=006ADAF0
c3_at 0xcad9, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADAF6
c3_at 0xcadb, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADAF8
c3_at 0xcadd, 5, call near 0x40cbfc ; VA=006ADAFA
c3_at 0xcae2, 5, jmp near 0x6ae178 ; VA=006ADAFF
c3_at 0xcae7, 5, mov edx, strict dword 0x6ae1bc ; VA=006ADB04
c3_at 0xcaec, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADB09
c3_at 0xcaee, 5, call near 0x40be30 ; VA=006ADB0B
c3_at 0xcaf3, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADB10
c3_at 0xcaf5, 2, je short 0x6adb3b ; VA=006ADB12
c3_at 0xcaf7, 5, call near 0x705944 ; VA=006ADB14
c3_at 0xcafc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADB19
c3_at 0xcaff, 5, call near 0x7101f0 ; VA=006ADB1C
c3_at 0xcb04, 6, mov eax, dword [dword eax + 0x150] ; VA=006ADB21
c3_at 0xcb0a, 6, mov al, byte [dword eax + 0x15c] ; VA=006ADB27
c3_at 0xcb10, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADB2D
c3_at 0xcb12, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADB2F
c3_at 0xcb14, 5, call near 0x40cbfc ; VA=006ADB31
c3_at 0xcb19, 5, jmp near 0x6ae178 ; VA=006ADB36
c3_at 0xcb1e, 5, mov edx, strict dword 0x6ae1dc ; VA=006ADB3B
c3_at 0xcb23, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADB40
c3_at 0xcb25, 5, call near 0x40be30 ; VA=006ADB42
c3_at 0xcb2a, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADB47
c3_at 0xcb2c, 2, je short 0x6adb6f ; VA=006ADB49
c3_at 0xcb2e, 5, call near 0x705944 ; VA=006ADB4B
c3_at 0xcb33, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADB50
c3_at 0xcb36, 5, call near 0x7101f0 ; VA=006ADB53
c3_at 0xcb3b, 6, mov eax, dword [dword eax + 0x150] ; VA=006ADB58
c3_at 0xcb41, 3, mov al, byte [byte eax + 0x64] ; VA=006ADB5E
c3_at 0xcb44, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADB61
c3_at 0xcb46, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADB63
c3_at 0xcb48, 5, call near 0x40cbfc ; VA=006ADB65
c3_at 0xcb4d, 5, jmp near 0x6ae178 ; VA=006ADB6A
c3_at 0xcb52, 5, mov edx, strict dword 0x6ae1fc ; VA=006ADB6F
c3_at 0xcb57, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADB74
c3_at 0xcb59, 5, call near 0x40be30 ; VA=006ADB76
c3_at 0xcb5e, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADB7B
c3_at 0xcb60, 2, je short 0x6adb9e ; VA=006ADB7D
c3_at 0xcb62, 5, call near 0x705944 ; VA=006ADB7F
c3_at 0xcb67, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADB84
c3_at 0xcb6a, 5, call near 0x7101f0 ; VA=006ADB87
c3_at 0xcb6f, 6, mov al, byte [dword eax + 0x14d] ; VA=006ADB8C
c3_at 0xcb75, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ADB92
c3_at 0xcb77, 5, call near 0x5da9dc ; VA=006ADB94
c3_at 0xcb7c, 5, jmp near 0x6ae178 ; VA=006ADB99
c3_at 0xcb81, 5, mov edx, strict dword 0x6ae20c ; VA=006ADB9E
c3_at 0xcb86, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADBA3
c3_at 0xcb88, 5, call near 0x40be30 ; VA=006ADBA5
c3_at 0xcb8d, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADBAA
c3_at 0xcb8f, 2, je short 0x6adbcf ; VA=006ADBAC
c3_at 0xcb91, 5, call near 0x705944 ; VA=006ADBAE
c3_at 0xcb96, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADBB3
c3_at 0xcb99, 5, call near 0x7101f0 ; VA=006ADBB6
c3_at 0xcb9e, 6, mov al, byte [dword eax + 0x160] ; VA=006ADBBB
c3_at 0xcba4, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADBC1
c3_at 0xcba6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADBC3
c3_at 0xcba8, 5, call near 0x40cbfc ; VA=006ADBC5
c3_at 0xcbad, 5, jmp near 0x6ae178 ; VA=006ADBCA
c3_at 0xcbb2, 5, mov edx, strict dword 0x6ae220 ; VA=006ADBCF
c3_at 0xcbb7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADBD4
c3_at 0xcbb9, 5, call near 0x40be30 ; VA=006ADBD6
c3_at 0xcbbe, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADBDB
c3_at 0xcbc0, 2, je short 0x6adc00 ; VA=006ADBDD
c3_at 0xcbc2, 5, call near 0x705944 ; VA=006ADBDF
c3_at 0xcbc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADBE4
c3_at 0xcbca, 5, call near 0x7101f0 ; VA=006ADBE7
c3_at 0xcbcf, 6, mov al, byte [dword eax + 0x161] ; VA=006ADBEC
c3_at 0xcbd5, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADBF2
c3_at 0xcbd7, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADBF4
c3_at 0xcbd9, 5, call near 0x40cbfc ; VA=006ADBF6
c3_at 0xcbde, 5, jmp near 0x6ae178 ; VA=006ADBFB
c3_at 0xcbe3, 5, mov edx, strict dword 0x6ae234 ; VA=006ADC00
c3_at 0xcbe8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADC05
c3_at 0xcbea, 5, call near 0x40be30 ; VA=006ADC07
c3_at 0xcbef, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADC0C
c3_at 0xcbf1, 2, je short 0x6adc31 ; VA=006ADC0E
c3_at 0xcbf3, 5, call near 0x705944 ; VA=006ADC10
c3_at 0xcbf8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADC15
c3_at 0xcbfb, 5, call near 0x7101f0 ; VA=006ADC18
c3_at 0xcc00, 6, mov al, byte [dword eax + 0x162] ; VA=006ADC1D
c3_at 0xcc06, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADC23
c3_at 0xcc08, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADC25
c3_at 0xcc0a, 5, call near 0x40cbfc ; VA=006ADC27
c3_at 0xcc0f, 5, jmp near 0x6ae178 ; VA=006ADC2C
c3_at 0xcc14, 5, mov edx, strict dword 0x6ae248 ; VA=006ADC31
c3_at 0xcc19, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADC36
c3_at 0xcc1b, 5, call near 0x40be30 ; VA=006ADC38
c3_at 0xcc20, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADC3D
c3_at 0xcc22, 2, je short 0x6adc66 ; VA=006ADC3F
c3_at 0xcc24, 5, call near 0x705944 ; VA=006ADC41
c3_at 0xcc29, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADC46
c3_at 0xcc2c, 5, call near 0x717998 ; VA=006ADC49
c3_at 0xcc31, 3, and eax, strict byte 0x7f ; VA=006ADC4E
c3_at 0xcc34, 6, mov edx, dword [dword 0x8fbbdc] ; VA=006ADC51
c3_at 0xcc3a, 3, mov edx, dword [edx + eax*4] ; VA=006ADC57
c3_at 0xcc3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADC5A
c3_at 0xcc3f, 5, call near 0x405454 ; VA=006ADC5C
c3_at 0xcc44, 5, jmp near 0x6ae178 ; VA=006ADC61
c3_at 0xcc49, 5, mov edx, strict dword 0x6ae260 ; VA=006ADC66
c3_at 0xcc4e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADC6B
c3_at 0xcc50, 5, call near 0x40be30 ; VA=006ADC6D
c3_at 0xcc55, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADC72
c3_at 0xcc57, 2, je short 0x6adc9e ; VA=006ADC74
c3_at 0xcc59, 5, call near 0x705944 ; VA=006ADC76
c3_at 0xcc5e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADC7B
c3_at 0xcc61, 3, mov eax, dword [byte eax + 0x54] ; VA=006ADC7E
c3_at 0xcc64, 5, call near 0x57c9ec ; VA=006ADC81
c3_at 0xcc69, 3, and eax, strict byte 0x7f ; VA=006ADC86
c3_at 0xcc6c, 6, mov edx, dword [dword 0x8fc400] ; VA=006ADC89
c3_at 0xcc72, 3, mov edx, dword [edx + eax*4] ; VA=006ADC8F
c3_at 0xcc75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADC92
c3_at 0xcc77, 5, call near 0x405454 ; VA=006ADC94
c3_at 0xcc7c, 5, jmp near 0x6ae178 ; VA=006ADC99
c3_at 0xcc81, 5, mov edx, strict dword 0x6ae274 ; VA=006ADC9E
c3_at 0xcc86, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADCA3
c3_at 0xcc88, 5, call near 0x40be30 ; VA=006ADCA5
c3_at 0xcc8d, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADCAA
c3_at 0xcc8f, 2, je short 0x6adcd5 ; VA=006ADCAC
c3_at 0xcc91, 5, call near 0x705944 ; VA=006ADCAE
c3_at 0xcc96, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADCB3
c3_at 0xcc99, 3, mov eax, dword [byte eax + 0x5c] ; VA=006ADCB6
c3_at 0xcc9c, 3, mov eax, dword [byte eax + 0x28] ; VA=006ADCB9
c3_at 0xcc9f, 4, movzx eax, byte [byte eax + 4] ; VA=006ADCBC
c3_at 0xcca3, 6, mov edx, dword [dword 0x8fbdec] ; VA=006ADCC0
c3_at 0xcca9, 3, mov edx, dword [edx + eax*4] ; VA=006ADCC6
c3_at 0xccac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADCC9
c3_at 0xccae, 5, call near 0x405454 ; VA=006ADCCB
c3_at 0xccb3, 5, jmp near 0x6ae178 ; VA=006ADCD0
c3_at 0xccb8, 5, mov edx, strict dword 0x6ae28c ; VA=006ADCD5
c3_at 0xccbd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADCDA
c3_at 0xccbf, 5, call near 0x40be30 ; VA=006ADCDC
c3_at 0xccc4, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADCE1
c3_at 0xccc6, 2, je short 0x6add0d ; VA=006ADCE3
c3_at 0xccc8, 5, call near 0x705944 ; VA=006ADCE5
c3_at 0xcccd, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADCEA
c3_at 0xccd0, 3, mov eax, dword [byte eax + 0x54] ; VA=006ADCED
c3_at 0xccd3, 5, call near 0x57d3a0 ; VA=006ADCF0
c3_at 0xccd8, 3, and eax, strict byte 0x7f ; VA=006ADCF5
c3_at 0xccdb, 6, mov edx, dword [dword 0x8fc2a4] ; VA=006ADCF8
c3_at 0xcce1, 3, mov edx, dword [edx + eax*4] ; VA=006ADCFE
c3_at 0xcce4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADD01
c3_at 0xcce6, 5, call near 0x405454 ; VA=006ADD03
c3_at 0xcceb, 5, jmp near 0x6ae178 ; VA=006ADD08
c3_at 0xccf0, 5, mov edx, strict dword 0x6ae2ac ; VA=006ADD0D
c3_at 0xccf5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADD12
c3_at 0xccf7, 5, call near 0x40be30 ; VA=006ADD14
c3_at 0xccfc, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADD19
c3_at 0xccfe, 2, je short 0x6add31 ; VA=006ADD1B
c3_at 0xcd00, 5, call near 0x88d8f0 ; VA=006ADD1D
c3_at 0xcd05, 3, and eax, strict byte 0x7f ; VA=006ADD22
c3_at 0xcd08, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ADD25
c3_at 0xcd0a, 5, call near 0x40c758 ; VA=006ADD27
c3_at 0xcd0f, 5, jmp near 0x6ae178 ; VA=006ADD2C
c3_at 0xcd14, 5, mov edx, strict dword 0x6ae2c4 ; VA=006ADD31
c3_at 0xcd19, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADD36
c3_at 0xcd1b, 5, call near 0x40be30 ; VA=006ADD38
c3_at 0xcd20, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADD3D
c3_at 0xcd22, 2, je short 0x6add62 ; VA=006ADD3F
c3_at 0xcd24, 5, call near 0x705944 ; VA=006ADD41
c3_at 0xcd29, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADD46
c3_at 0xcd2c, 5, call near 0x7101f0 ; VA=006ADD49
c3_at 0xcd31, 6, mov al, byte [dword eax + 0xd3] ; VA=006ADD4E
c3_at 0xcd37, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADD54
c3_at 0xcd39, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADD56
c3_at 0xcd3b, 5, call near 0x40cbfc ; VA=006ADD58
c3_at 0xcd40, 5, jmp near 0x6ae178 ; VA=006ADD5D
c3_at 0xcd45, 5, mov edx, strict dword 0x6ae2e0 ; VA=006ADD62
c3_at 0xcd4a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADD67
c3_at 0xcd4c, 5, call near 0x40be30 ; VA=006ADD69
c3_at 0xcd51, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADD6E
c3_at 0xcd53, 2, je short 0x6add97 ; VA=006ADD70
c3_at 0xcd55, 5, call near 0x705944 ; VA=006ADD72
c3_at 0xcd5a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADD77
c3_at 0xcd5d, 5, call near 0x7101f0 ; VA=006ADD7A
c3_at 0xcd62, 6, mov eax, dword [dword eax + 0xc4] ; VA=006ADD7F
c3_at 0xcd68, 6, mov eax, dword [dword eax + 0xb4] ; VA=006ADD85
c3_at 0xcd6e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ADD8B
c3_at 0xcd70, 5, call near 0x40c758 ; VA=006ADD8D
c3_at 0xcd75, 5, jmp near 0x6ae178 ; VA=006ADD92
c3_at 0xcd7a, 5, mov edx, strict dword 0x6ae2f4 ; VA=006ADD97
c3_at 0xcd7f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADD9C
c3_at 0xcd81, 5, call near 0x40be30 ; VA=006ADD9E
c3_at 0xcd86, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADDA3
c3_at 0xcd88, 2, je short 0x6addc9 ; VA=006ADDA5
c3_at 0xcd8a, 5, call near 0x705944 ; VA=006ADDA7
c3_at 0xcd8f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADDAC
c3_at 0xcd92, 3, mov eax, dword [byte eax + 0x50] ; VA=006ADDAF
c3_at 0xcd95, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADDB2
c3_at 0xcd9b, 3, mov al, byte [byte eax + 0x18] ; VA=006ADDB8
c3_at 0xcd9e, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADDBB
c3_at 0xcda0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADDBD
c3_at 0xcda2, 5, call near 0x40cbfc ; VA=006ADDBF
c3_at 0xcda7, 5, jmp near 0x6ae178 ; VA=006ADDC4
c3_at 0xcdac, 5, mov edx, strict dword 0x6ae300 ; VA=006ADDC9
c3_at 0xcdb1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADDCE
c3_at 0xcdb3, 5, call near 0x40be30 ; VA=006ADDD0
c3_at 0xcdb8, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADDD5
c3_at 0xcdba, 2, je short 0x6ade06 ; VA=006ADDD7
c3_at 0xcdbc, 5, call near 0x705944 ; VA=006ADDD9
c3_at 0xcdc1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADDDE
c3_at 0xcdc4, 5, call near 0x7101f0 ; VA=006ADDE1
c3_at 0xcdc9, 6, mov eax, dword [dword eax + 0xb4] ; VA=006ADDE6
c3_at 0xcdcf, 6, mov eax, dword [dword eax + 0xcc] ; VA=006ADDEC
c3_at 0xcdd5, 6, mov al, byte [dword eax + 0x180] ; VA=006ADDF2
c3_at 0xcddb, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADDF8
c3_at 0xcddd, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADDFA
c3_at 0xcddf, 5, call near 0x40cbfc ; VA=006ADDFC
c3_at 0xcde4, 5, jmp near 0x6ae178 ; VA=006ADE01
c3_at 0xcde9, 5, mov edx, strict dword 0x6ae318 ; VA=006ADE06
c3_at 0xcdee, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADE0B
c3_at 0xcdf0, 5, call near 0x40be30 ; VA=006ADE0D
c3_at 0xcdf5, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADE12
c3_at 0xcdf7, 2, je short 0x6ade43 ; VA=006ADE14
c3_at 0xcdf9, 5, call near 0x705944 ; VA=006ADE16
c3_at 0xcdfe, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADE1B
c3_at 0xce01, 5, call near 0x7101f0 ; VA=006ADE1E
c3_at 0xce06, 6, mov eax, dword [dword eax + 0xb4] ; VA=006ADE23
c3_at 0xce0c, 6, mov eax, dword [dword eax + 0xcc] ; VA=006ADE29
c3_at 0xce12, 6, mov al, byte [dword eax + 0x181] ; VA=006ADE2F
c3_at 0xce18, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADE35
c3_at 0xce1a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADE37
c3_at 0xce1c, 5, call near 0x40cbfc ; VA=006ADE39
c3_at 0xce21, 5, jmp near 0x6ae178 ; VA=006ADE3E
c3_at 0xce26, 5, mov edx, strict dword 0x6ae330 ; VA=006ADE43
c3_at 0xce2b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADE48
c3_at 0xce2d, 5, call near 0x40be30 ; VA=006ADE4A
c3_at 0xce32, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADE4F
c3_at 0xce34, 2, je short 0x6ade80 ; VA=006ADE51
c3_at 0xce36, 5, call near 0x705944 ; VA=006ADE53
c3_at 0xce3b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADE58
c3_at 0xce3e, 5, call near 0x7101f0 ; VA=006ADE5B
c3_at 0xce43, 6, mov eax, dword [dword eax + 0xb4] ; VA=006ADE60
c3_at 0xce49, 6, mov eax, dword [dword eax + 0xcc] ; VA=006ADE66
c3_at 0xce4f, 6, mov al, byte [dword eax + 0x184] ; VA=006ADE6C
c3_at 0xce55, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006ADE72
c3_at 0xce57, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ADE74
c3_at 0xce59, 5, call near 0x40cbfc ; VA=006ADE76
c3_at 0xce5e, 5, jmp near 0x6ae178 ; VA=006ADE7B
c3_at 0xce63, 5, mov edx, strict dword 0x6ae350 ; VA=006ADE80
c3_at 0xce68, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADE85
c3_at 0xce6a, 5, call near 0x40be30 ; VA=006ADE87
c3_at 0xce6f, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADE8C
c3_at 0xce71, 2, je short 0x6aded6 ; VA=006ADE8E
c3_at 0xce73, 5, call near 0x705944 ; VA=006ADE90
c3_at 0xce78, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADE95
c3_at 0xce7b, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADE98
c3_at 0xce81, 5, call near 0x8351cc ; VA=006ADE9E
c3_at 0xce86, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ADEA3
c3_at 0xce88, 6, je near 0x6ae178 ; VA=006ADEA5
c3_at 0xce8e, 5, call near 0x705944 ; VA=006ADEAB
c3_at 0xce93, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADEB0
c3_at 0xce96, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADEB3
c3_at 0xce9c, 5, call near 0x8351cc ; VA=006ADEB9
c3_at 0xcea1, 5, call near 0x51577c ; VA=006ADEBE
c3_at 0xcea6, 3, add esp, strict byte -0xc ; VA=006ADEC3
c3_at 0xcea9, 3, db 0xdb,0x3c,0x24 ; VA=006ADEC6 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xceac, 1, wait ; VA=006ADEC9
c3_at 0xcead, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADECA
c3_at 0xceaf, 5, call near 0x89a60c ; VA=006ADECC
c3_at 0xceb4, 5, jmp near 0x6ae178 ; VA=006ADED1
c3_at 0xceb9, 5, mov edx, strict dword 0x6ae364 ; VA=006ADED6
c3_at 0xcebe, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADEDB
c3_at 0xcec0, 5, call near 0x40be30 ; VA=006ADEDD
c3_at 0xcec5, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADEE2
c3_at 0xcec7, 2, je short 0x6adf2c ; VA=006ADEE4
c3_at 0xcec9, 5, call near 0x705944 ; VA=006ADEE6
c3_at 0xcece, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADEEB
c3_at 0xced1, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADEEE
c3_at 0xced7, 5, call near 0x8351cc ; VA=006ADEF4
c3_at 0xcedc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ADEF9
c3_at 0xcede, 6, je near 0x6ae178 ; VA=006ADEFB
c3_at 0xcee4, 5, call near 0x705944 ; VA=006ADF01
c3_at 0xcee9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADF06
c3_at 0xceec, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADF09
c3_at 0xcef2, 5, call near 0x8351cc ; VA=006ADF0F
c3_at 0xcef7, 5, call near 0x515770 ; VA=006ADF14
c3_at 0xcefc, 3, add esp, strict byte -0xc ; VA=006ADF19
c3_at 0xceff, 3, db 0xdb,0x3c,0x24 ; VA=006ADF1C OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xcf02, 1, wait ; VA=006ADF1F
c3_at 0xcf03, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADF20
c3_at 0xcf05, 5, call near 0x89a60c ; VA=006ADF22
c3_at 0xcf0a, 5, jmp near 0x6ae178 ; VA=006ADF27
c3_at 0xcf0f, 5, mov edx, strict dword 0x6ae378 ; VA=006ADF2C
c3_at 0xcf14, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADF31
c3_at 0xcf16, 5, call near 0x40be30 ; VA=006ADF33
c3_at 0xcf1b, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADF38
c3_at 0xcf1d, 2, je short 0x6adf82 ; VA=006ADF3A
c3_at 0xcf1f, 5, call near 0x705944 ; VA=006ADF3C
c3_at 0xcf24, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADF41
c3_at 0xcf27, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADF44
c3_at 0xcf2d, 5, call near 0x8351cc ; VA=006ADF4A
c3_at 0xcf32, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ADF4F
c3_at 0xcf34, 6, je near 0x6ae178 ; VA=006ADF51
c3_at 0xcf3a, 5, call near 0x705944 ; VA=006ADF57
c3_at 0xcf3f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADF5C
c3_at 0xcf42, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADF5F
c3_at 0xcf48, 5, call near 0x8351cc ; VA=006ADF65
c3_at 0xcf4d, 5, call near 0x515788 ; VA=006ADF6A
c3_at 0xcf52, 3, add esp, strict byte -0xc ; VA=006ADF6F
c3_at 0xcf55, 3, db 0xdb,0x3c,0x24 ; VA=006ADF72 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xcf58, 1, wait ; VA=006ADF75
c3_at 0xcf59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADF76
c3_at 0xcf5b, 5, call near 0x89a60c ; VA=006ADF78
c3_at 0xcf60, 5, jmp near 0x6ae178 ; VA=006ADF7D
c3_at 0xcf65, 5, mov edx, strict dword 0x6ae388 ; VA=006ADF82
c3_at 0xcf6a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADF87
c3_at 0xcf6c, 5, call near 0x40be30 ; VA=006ADF89
c3_at 0xcf71, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADF8E
c3_at 0xcf73, 2, je short 0x6adfd8 ; VA=006ADF90
c3_at 0xcf75, 5, call near 0x705944 ; VA=006ADF92
c3_at 0xcf7a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADF97
c3_at 0xcf7d, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADF9A
c3_at 0xcf83, 5, call near 0x8351cc ; VA=006ADFA0
c3_at 0xcf88, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ADFA5
c3_at 0xcf8a, 6, je near 0x6ae178 ; VA=006ADFA7
c3_at 0xcf90, 5, call near 0x705944 ; VA=006ADFAD
c3_at 0xcf95, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADFB2
c3_at 0xcf98, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADFB5
c3_at 0xcf9e, 5, call near 0x8351cc ; VA=006ADFBB
c3_at 0xcfa3, 5, call near 0x515794 ; VA=006ADFC0
c3_at 0xcfa8, 3, add esp, strict byte -0xc ; VA=006ADFC5
c3_at 0xcfab, 3, db 0xdb,0x3c,0x24 ; VA=006ADFC8 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xcfae, 1, wait ; VA=006ADFCB
c3_at 0xcfaf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ADFCC
c3_at 0xcfb1, 5, call near 0x89a60c ; VA=006ADFCE
c3_at 0xcfb6, 5, jmp near 0x6ae178 ; VA=006ADFD3
c3_at 0xcfbb, 5, mov edx, strict dword 0x6ae39c ; VA=006ADFD8
c3_at 0xcfc0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006ADFDD
c3_at 0xcfc2, 5, call near 0x40be30 ; VA=006ADFDF
c3_at 0xcfc7, 2, c3rr 0x84, al, al ; test al, al ; VA=006ADFE4
c3_at 0xcfc9, 2, je short 0x6ae02e ; VA=006ADFE6
c3_at 0xcfcb, 5, call near 0x705944 ; VA=006ADFE8
c3_at 0xcfd0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ADFED
c3_at 0xcfd3, 6, mov eax, dword [dword eax + 0x88] ; VA=006ADFF0
c3_at 0xcfd9, 5, call near 0x8351cc ; VA=006ADFF6
c3_at 0xcfde, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ADFFB
c3_at 0xcfe0, 6, je near 0x6ae178 ; VA=006ADFFD
c3_at 0xcfe6, 5, call near 0x705944 ; VA=006AE003
c3_at 0xcfeb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE008
c3_at 0xcfee, 6, mov eax, dword [dword eax + 0x88] ; VA=006AE00B
c3_at 0xcff4, 5, call near 0x8351cc ; VA=006AE011
c3_at 0xcff9, 5, call near 0x515720 ; VA=006AE016
c3_at 0xcffe, 3, add esp, strict byte -0xc ; VA=006AE01B
c3_at 0xd001, 3, db 0xdb,0x3c,0x24 ; VA=006AE01E OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xd004, 1, wait ; VA=006AE021
c3_at 0xd005, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE022
c3_at 0xd007, 5, call near 0x89a60c ; VA=006AE024
c3_at 0xd00c, 5, jmp near 0x6ae178 ; VA=006AE029
c3_at 0xd011, 5, mov edx, strict dword 0x6ae3b4 ; VA=006AE02E
c3_at 0xd016, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE033
c3_at 0xd018, 5, call near 0x40be30 ; VA=006AE035
c3_at 0xd01d, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE03A
c3_at 0xd01f, 2, je short 0x6ae082 ; VA=006AE03C
c3_at 0xd021, 5, call near 0x705944 ; VA=006AE03E
c3_at 0xd026, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE043
c3_at 0xd029, 6, mov eax, dword [dword eax + 0x88] ; VA=006AE046
c3_at 0xd02f, 5, call near 0x8351cc ; VA=006AE04C
c3_at 0xd034, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AE051
c3_at 0xd036, 6, je near 0x6ae178 ; VA=006AE053
c3_at 0xd03c, 5, call near 0x705944 ; VA=006AE059
c3_at 0xd041, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE05E
c3_at 0xd044, 6, mov eax, dword [dword eax + 0x88] ; VA=006AE061
c3_at 0xd04a, 5, call near 0x8351cc ; VA=006AE067
c3_at 0xd04f, 3, fld dword [byte eax + 8] ; VA=006AE06C
c3_at 0xd052, 3, add esp, strict byte -0xc ; VA=006AE06F
c3_at 0xd055, 3, db 0xdb,0x3c,0x24 ; VA=006AE072 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xd058, 1, wait ; VA=006AE075
c3_at 0xd059, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE076
c3_at 0xd05b, 5, call near 0x89a60c ; VA=006AE078
c3_at 0xd060, 5, jmp near 0x6ae178 ; VA=006AE07D
c3_at 0xd065, 5, mov edx, strict dword 0x6ae3cc ; VA=006AE082
c3_at 0xd06a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE087
c3_at 0xd06c, 5, call near 0x40be30 ; VA=006AE089
c3_at 0xd071, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE08E
c3_at 0xd073, 2, je short 0x6ae0ac ; VA=006AE090
c3_at 0xd075, 5, call near 0x705944 ; VA=006AE092
c3_at 0xd07a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE097
c3_at 0xd07d, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE09A
c3_at 0xd080, 3, mov edx, dword [byte eax + 0x24] ; VA=006AE09D
c3_at 0xd083, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE0A0
c3_at 0xd085, 5, call near 0x405454 ; VA=006AE0A2
c3_at 0xd08a, 5, jmp near 0x6ae178 ; VA=006AE0A7
c3_at 0xd08f, 5, mov edx, strict dword 0x6ae3e0 ; VA=006AE0AC
c3_at 0xd094, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE0B1
c3_at 0xd096, 5, call near 0x40be30 ; VA=006AE0B3
c3_at 0xd09b, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE0B8
c3_at 0xd09d, 2, je short 0x6ae0d6 ; VA=006AE0BA
c3_at 0xd09f, 5, call near 0x705944 ; VA=006AE0BC
c3_at 0xd0a4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE0C1
c3_at 0xd0a7, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE0C4
c3_at 0xd0aa, 3, mov edx, dword [byte eax + 0x64] ; VA=006AE0C7
c3_at 0xd0ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE0CA
c3_at 0xd0af, 5, call near 0x405454 ; VA=006AE0CC
c3_at 0xd0b4, 5, jmp near 0x6ae178 ; VA=006AE0D1
c3_at 0xd0b9, 5, mov edx, strict dword 0x6ae3f4 ; VA=006AE0D6
c3_at 0xd0be, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE0DB
c3_at 0xd0c0, 5, call near 0x40be30 ; VA=006AE0DD
c3_at 0xd0c5, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE0E2
c3_at 0xd0c7, 2, je short 0x6ae100 ; VA=006AE0E4
c3_at 0xd0c9, 5, call near 0x705944 ; VA=006AE0E6
c3_at 0xd0ce, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE0EB
c3_at 0xd0d1, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE0EE
c3_at 0xd0d4, 6, mov edx, dword [dword eax + 0x9c] ; VA=006AE0F1
c3_at 0xd0da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE0F7
c3_at 0xd0dc, 5, call near 0x405454 ; VA=006AE0F9
c3_at 0xd0e1, 2, jmp short 0x6ae178 ; VA=006AE0FE
c3_at 0xd0e3, 5, mov edx, strict dword 0x6ae40c ; VA=006AE100
c3_at 0xd0e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE105
c3_at 0xd0ea, 5, call near 0x40be30 ; VA=006AE107
c3_at 0xd0ef, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE10C
c3_at 0xd0f1, 2, je short 0x6ae12a ; VA=006AE10E
c3_at 0xd0f3, 5, call near 0x705944 ; VA=006AE110
c3_at 0xd0f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE115
c3_at 0xd0fb, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE118
c3_at 0xd0fe, 6, mov edx, dword [dword eax + 0xa4] ; VA=006AE11B
c3_at 0xd104, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE121
c3_at 0xd106, 5, call near 0x405454 ; VA=006AE123
c3_at 0xd10b, 2, jmp short 0x6ae178 ; VA=006AE128
c3_at 0xd10d, 5, mov edx, strict dword 0x6ae424 ; VA=006AE12A
c3_at 0xd112, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE12F
c3_at 0xd114, 5, call near 0x40be30 ; VA=006AE131
c3_at 0xd119, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE136
c3_at 0xd11b, 2, je short 0x6ae151 ; VA=006AE138
c3_at 0xd11d, 5, call near 0x705944 ; VA=006AE13A
c3_at 0xd122, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE13F
c3_at 0xd125, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE142
c3_at 0xd128, 3, mov edx, dword [byte eax + 0x3c] ; VA=006AE145
c3_at 0xd12b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE148
c3_at 0xd12d, 5, call near 0x405454 ; VA=006AE14A
c3_at 0xd132, 2, jmp short 0x6ae178 ; VA=006AE14F
c3_at 0xd134, 5, mov edx, strict dword 0x6ae438 ; VA=006AE151
c3_at 0xd139, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AE156
c3_at 0xd13b, 5, call near 0x40be30 ; VA=006AE158
c3_at 0xd140, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE15D
c3_at 0xd142, 2, je short 0x6ae178 ; VA=006AE15F
c3_at 0xd144, 5, call near 0x705944 ; VA=006AE161
c3_at 0xd149, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE166
c3_at 0xd14c, 6, mov al, byte [dword eax + 0x1d1] ; VA=006AE169
c3_at 0xd152, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006AE16F
c3_at 0xd154, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AE171
c3_at 0xd156, 5, call near 0x40cbfc ; VA=006AE173
c3_at 0xd15b, 1, pop esi ; VA=006AE178
c3_at 0xd15c, 1, pop ebx ; VA=006AE179
c3_at 0xd15d, 1, pop ebp ; VA=006AE17A
c3_at 0xd15e, 3, ret 8 ; VA=006AE17B
opaque 0xd161, 0x2ad57e, 0x2cf
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006ADA80 before ProjectSaveOptions
c3_at 0xd433, 5, call near 0x705944 ; VA=006AE450
c3_at 0xd438, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE455
c3_at 0xd43b, 5, call near 0x7110d0 ; VA=006AE458
c3_at 0xd440, 1, ret ; VA=006AE45D
opaque 0xd441, 0x2ad85e, 0x2
c3_at 0xd443, 5, call near 0x6ae4c4 ; VA=006AE460
c3_at 0xd448, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE465
c3_at 0xd44a, 2, je short 0x6ae480 ; VA=006AE467
c3_at 0xd44c, 5, call near 0x705944 ; VA=006AE469
c3_at 0xd451, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE46E
c3_at 0xd454, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE471
c3_at 0xd457, 5, call near 0x742070 ; VA=006AE474
c3_at 0xd45c, 2, mov dl, strict byte 1 ; VA=006AE479
c3_at 0xd45e, 5, call near 0x795ccc ; VA=006AE47B
c3_at 0xd463, 5, call near 0x705944 ; VA=006AE480
c3_at 0xd468, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE485
c3_at 0xd46b, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE488
c3_at 0xd46e, 2, mov dl, strict byte 1 ; VA=006AE48B
c3_at 0xd470, 5, call near 0x742890 ; VA=006AE48D
c3_at 0xd475, 1, ret ; VA=006AE492
opaque 0xd476, 0x2ad893, 0x1
c3_at 0xd477, 5, call near 0x705944 ; VA=006AE494
c3_at 0xd47c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE499
c3_at 0xd47f, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE49C
c3_at 0xd482, 2, mov dl, strict byte 2 ; VA=006AE49F
c3_at 0xd484, 5, call near 0x7415a0 ; VA=006AE4A1
c3_at 0xd489, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE4A6
c3_at 0xd48b, 2, je short 0x6ae4be ; VA=006AE4A8
c3_at 0xd48d, 5, call near 0x705944 ; VA=006AE4AA
c3_at 0xd492, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE4AF
c3_at 0xd495, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE4B2
c3_at 0xd498, 5, call near 0x742a48 ; VA=006AE4B5
c3_at 0xd49d, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE4BA
c3_at 0xd49f, 2, jne short 0x6ae4c1 ; VA=006AE4BC
c3_at 0xd4a1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AE4BE
c3_at 0xd4a3, 1, ret ; VA=006AE4C0
c3_at 0xd4a4, 2, mov al, strict byte 1 ; VA=006AE4C1
c3_at 0xd4a6, 1, ret ; VA=006AE4C3
c3_at 0xd4a7, 5, call near 0x705944 ; VA=006AE4C4
c3_at 0xd4ac, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE4C9
c3_at 0xd4af, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE4CC
c3_at 0xd4b2, 2, mov dl, strict byte 2 ; VA=006AE4CF
c3_at 0xd4b4, 5, call near 0x7415a0 ; VA=006AE4D1
c3_at 0xd4b9, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE4D6
c3_at 0xd4bb, 2, jne short 0x6ae4f3 ; VA=006AE4D8
c3_at 0xd4bd, 5, call near 0x705944 ; VA=006AE4DA
c3_at 0xd4c2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE4DF
c3_at 0xd4c5, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE4E2
c3_at 0xd4c8, 2, mov dl, strict byte 1 ; VA=006AE4E5
c3_at 0xd4ca, 5, call near 0x7415a0 ; VA=006AE4E7
c3_at 0xd4cf, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE4EC
c3_at 0xd4d1, 2, jne short 0x6ae4f3 ; VA=006AE4EE
c3_at 0xd4d3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AE4F0
c3_at 0xd4d5, 1, ret ; VA=006AE4F2
c3_at 0xd4d6, 2, mov al, strict byte 1 ; VA=006AE4F3
c3_at 0xd4d8, 1, ret ; VA=006AE4F5
opaque 0xd4d9, 0x2ad8f6, 0x2
c3_at 0xd4db, 5, call near 0x705944 ; VA=006AE4F8
c3_at 0xd4e0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE4FD
c3_at 0xd4e3, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE500
c3_at 0xd4e6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AE503
c3_at 0xd4e8, 5, call near 0x742a2c ; VA=006AE505
c3_at 0xd4ed, 5, call near 0x705944 ; VA=006AE50A
c3_at 0xd4f2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE50F
c3_at 0xd4f5, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE512
c3_at 0xd4f8, 5, call near 0x742688 ; VA=006AE515
c3_at 0xd4fd, 1, ret ; VA=006AE51A
opaque 0xd4fe, 0x2ad91b, 0x1
c3_at 0xd4ff, 1, push ebp ; VA=006AE51C
c3_at 0xd500, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE51D
c3_at 0xd502, 5, call near 0x705944 ; VA=006AE51F
c3_at 0xd507, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE524
c3_at 0xd50a, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE527
c3_at 0xd50d, 3, mov dl, byte [byte ebp + 8] ; VA=006AE52A
c3_at 0xd510, 5, call near 0x742a2c ; VA=006AE52D
c3_at 0xd515, 1, pop ebp ; VA=006AE532
c3_at 0xd516, 3, ret 4 ; VA=006AE533
opaque 0xd519, 0x2ad936, 0x2
c3_at 0xd51b, 1, push ebp ; VA=006AE538
c3_at 0xd51c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE539
c3_at 0xd51e, 3, mov eax, dword [byte ebp + 8] ; VA=006AE53B
c3_at 0xd521, 5, call near 0x846f5c ; VA=006AE53E
c3_at 0xd526, 1, push eax ; VA=006AE543
c3_at 0xd527, 5, call near 0x705944 ; VA=006AE544
c3_at 0xd52c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE549
c3_at 0xd52f, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE54C
c3_at 0xd532, 1, pop edx ; VA=006AE54F
c3_at 0xd533, 5, call near 0x742518 ; VA=006AE550
c3_at 0xd538, 1, pop ebp ; VA=006AE555
c3_at 0xd539, 3, ret 4 ; VA=006AE556
opaque 0xd53c, 0x2ad959, 0x3
c3_at 0xd53f, 5, call near 0x705944 ; VA=006AE55C
c3_at 0xd544, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE561
c3_at 0xd547, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE564
c3_at 0xd54a, 2, mov dl, strict byte 1 ; VA=006AE567
c3_at 0xd54c, 5, call near 0x742628 ; VA=006AE569
c3_at 0xd551, 1, ret ; VA=006AE56E
opaque 0xd552, 0x2ad96f, 0x1
c3_at 0xd553, 5, call near 0x705944 ; VA=006AE570
c3_at 0xd558, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE575
c3_at 0xd55b, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE578
c3_at 0xd55e, 2, mov dl, strict byte 3 ; VA=006AE57B
c3_at 0xd560, 5, call near 0x7415a0 ; VA=006AE57D
c3_at 0xd565, 1, ret ; VA=006AE582
opaque 0xd566, 0x2ad983, 0x1
c3_at 0xd567, 5, call near 0x705944 ; VA=006AE584
c3_at 0xd56c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE589
c3_at 0xd56f, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE58C
c3_at 0xd572, 5, call near 0x7425e0 ; VA=006AE58F
c3_at 0xd577, 1, ret ; VA=006AE594
opaque 0xd578, 0x2ad995, 0x3
c3_at 0xd57b, 5, call near 0x705944 ; VA=006AE598
c3_at 0xd580, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE59D
c3_at 0xd583, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE5A0
c3_at 0xd586, 5, call near 0x742600 ; VA=006AE5A3
c3_at 0xd58b, 1, ret ; VA=006AE5A8
opaque 0xd58c, 0x2ad9a9, 0x3
c3_at 0xd58f, 1, push ebp ; VA=006AE5AC
c3_at 0xd590, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE5AD
c3_at 0xd592, 5, call near 0x705944 ; VA=006AE5AF
c3_at 0xd597, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE5B4
c3_at 0xd59a, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE5B7
c3_at 0xd59d, 6, mov al, byte [dword eax + 0x119] ; VA=006AE5BA
c3_at 0xd5a3, 3, mov edx, dword [byte ebp + 8] ; VA=006AE5C0
c3_at 0xd5a6, 5, call near 0x846f3c ; VA=006AE5C3
c3_at 0xd5ab, 1, pop ebp ; VA=006AE5C8
c3_at 0xd5ac, 3, ret 4 ; VA=006AE5C9
c3_at 0xd5af, 5, call near 0x705944 ; VA=006AE5CC
c3_at 0xd5b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE5D1
c3_at 0xd5b7, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE5D4
c3_at 0xd5ba, 6, mov al, byte [dword eax + 0x11b] ; VA=006AE5D7
c3_at 0xd5c0, 1, ret ; VA=006AE5DD
opaque 0xd5c1, 0x2ad9de, 0x2
c3_at 0xd5c3, 1, push ebp ; VA=006AE5E0
c3_at 0xd5c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE5E1
c3_at 0xd5c6, 5, call near 0x705944 ; VA=006AE5E3
c3_at 0xd5cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE5E8
c3_at 0xd5ce, 3, mov eax, dword [byte eax + 0x68] ; VA=006AE5EB
c3_at 0xd5d1, 3, mov dl, byte [byte ebp + 8] ; VA=006AE5EE
c3_at 0xd5d4, 6, mov byte [dword eax + 0x11b], dl ; VA=006AE5F1
c3_at 0xd5da, 1, pop ebp ; VA=006AE5F7
c3_at 0xd5db, 3, ret 4 ; VA=006AE5F8
opaque 0xd5de, 0x2ad9fb, 0x1
c3_at 0xd5df, 5, call near 0x705944 ; VA=006AE5FC
c3_at 0xd5e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE601
c3_at 0xd5e7, 5, call near 0x7101f0 ; VA=006AE604
c3_at 0xd5ec, 6, mov eax, dword [dword eax + 0xc8] ; VA=006AE609
c3_at 0xd5f2, 6, mov al, byte [dword eax + 0xd0] ; VA=006AE60F
c3_at 0xd5f8, 1, ret ; VA=006AE615
opaque 0xd5f9, 0x2ada16, 0x2
c3_at 0xd5fb, 1, push ebp ; VA=006AE618
c3_at 0xd5fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE619
c3_at 0xd5fe, 5, call near 0x705944 ; VA=006AE61B
c3_at 0xd603, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE620
c3_at 0xd606, 5, call near 0x7101f0 ; VA=006AE623
c3_at 0xd60b, 6, mov eax, dword [dword eax + 0xc8] ; VA=006AE628
c3_at 0xd611, 3, mov dl, byte [byte ebp + 8] ; VA=006AE62E
c3_at 0xd614, 6, mov byte [dword eax + 0xd0], dl ; VA=006AE631
c3_at 0xd61a, 1, pop ebp ; VA=006AE637
c3_at 0xd61b, 3, ret 4 ; VA=006AE638
opaque 0xd61e, 0x2ada3b, 0x1
c3_at 0xd61f, 1, push ebp ; VA=006AE63C
c3_at 0xd620, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE63D
c3_at 0xd622, 5, call near 0x705944 ; VA=006AE63F
c3_at 0xd627, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE644
c3_at 0xd62a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE647
c3_at 0xd62d, 3, mov edx, dword [byte ebp + 8] ; VA=006AE64A
c3_at 0xd630, 5, call near 0x753d44 ; VA=006AE64D
c3_at 0xd635, 1, pop ebp ; VA=006AE652
c3_at 0xd636, 3, ret 4 ; VA=006AE653
opaque 0xd639, 0x2ada56, 0x2
c3_at 0xd63b, 1, push ebp ; VA=006AE658
c3_at 0xd63c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE659
c3_at 0xd63e, 5, call near 0x705944 ; VA=006AE65B
c3_at 0xd643, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE660
c3_at 0xd646, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE663
c3_at 0xd649, 3, mov edx, dword [byte ebp + 8] ; VA=006AE666
c3_at 0xd64c, 5, call near 0x753cbc ; VA=006AE669
c3_at 0xd651, 1, pop ebp ; VA=006AE66E
c3_at 0xd652, 3, ret 4 ; VA=006AE66F
opaque 0xd655, 0x2ada72, 0x2
c3_at 0xd657, 1, push ebp ; VA=006AE674
c3_at 0xd658, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE675
c3_at 0xd65a, 5, call near 0x705944 ; VA=006AE677
c3_at 0xd65f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE67C
c3_at 0xd662, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE67F
c3_at 0xd665, 3, mov edx, dword [byte ebp + 8] ; VA=006AE682
c3_at 0xd668, 5, call near 0x753ca0 ; VA=006AE685
c3_at 0xd66d, 1, pop ebp ; VA=006AE68A
c3_at 0xd66e, 3, ret 4 ; VA=006AE68B
opaque 0xd671, 0x2ada8e, 0x2
c3_at 0xd673, 1, push ebp ; VA=006AE690
c3_at 0xd674, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE691
c3_at 0xd676, 5, call near 0x705944 ; VA=006AE693
c3_at 0xd67b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE698
c3_at 0xd67e, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE69B
c3_at 0xd681, 3, mov edx, dword [byte ebp + 8] ; VA=006AE69E
c3_at 0xd684, 5, call near 0x753c18 ; VA=006AE6A1
c3_at 0xd689, 1, pop ebp ; VA=006AE6A6
c3_at 0xd68a, 3, ret 4 ; VA=006AE6A7
opaque 0xd68d, 0x2adaaa, 0x2
c3_at 0xd68f, 1, push ebp ; VA=006AE6AC
c3_at 0xd690, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE6AD
c3_at 0xd692, 5, call near 0x705944 ; VA=006AE6AF
c3_at 0xd697, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE6B4
c3_at 0xd69a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE6B7
c3_at 0xd69d, 6, mov eax, dword [dword eax + 0x138] ; VA=006AE6BA
c3_at 0xd6a3, 3, mov ecx, dword [byte ebp + 8] ; VA=006AE6C0
c3_at 0xd6a6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AE6C3
c3_at 0xd6a9, 5, call near 0x5ddbe8 ; VA=006AE6C6
c3_at 0xd6ae, 1, pop ebp ; VA=006AE6CB
c3_at 0xd6af, 3, ret 8 ; VA=006AE6CC
opaque 0xd6b2, 0x2adacf, 0x1
c3_at 0xd6b3, 1, push ebp ; VA=006AE6D0
c3_at 0xd6b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE6D1
c3_at 0xd6b6, 5, call near 0x705944 ; VA=006AE6D3
c3_at 0xd6bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE6D8
c3_at 0xd6be, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE6DB
c3_at 0xd6c1, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE6DE
c3_at 0xd6c7, 3, mov al, byte [byte eax + 0x10] ; VA=006AE6E4
c3_at 0xd6ca, 1, push eax ; VA=006AE6E7
c3_at 0xd6cb, 3, mov eax, dword [byte ebp + 8] ; VA=006AE6E8
c3_at 0xd6ce, 1, push eax ; VA=006AE6EB
c3_at 0xd6cf, 5, call near 0x705944 ; VA=006AE6EC
c3_at 0xd6d4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE6F1
c3_at 0xd6d7, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE6F4
c3_at 0xd6da, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE6F7
c3_at 0xd6e0, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006AE6FD
c3_at 0xd6e3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AE700
c3_at 0xd6e6, 5, call near 0x5de18c ; VA=006AE703
c3_at 0xd6eb, 1, pop ebp ; VA=006AE708
c3_at 0xd6ec, 3, ret 0xc ; VA=006AE709
c3_at 0xd6ef, 1, push ebp ; VA=006AE70C
c3_at 0xd6f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE70D
c3_at 0xd6f2, 5, call near 0x705944 ; VA=006AE70F
c3_at 0xd6f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE714
c3_at 0xd6fa, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE717
c3_at 0xd6fd, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE71A
c3_at 0xd703, 3, mov al, byte [byte eax + 0x10] ; VA=006AE720
c3_at 0xd706, 1, push eax ; VA=006AE723
c3_at 0xd707, 3, mov eax, dword [byte ebp + 8] ; VA=006AE724
c3_at 0xd70a, 1, push eax ; VA=006AE727
c3_at 0xd70b, 5, call near 0x705944 ; VA=006AE728
c3_at 0xd710, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE72D
c3_at 0xd713, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE730
c3_at 0xd716, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE733
c3_at 0xd71c, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006AE739
c3_at 0xd71f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AE73C
c3_at 0xd722, 5, call near 0x5de22c ; VA=006AE73F
c3_at 0xd727, 1, pop ebp ; VA=006AE744
c3_at 0xd728, 3, ret 0xc ; VA=006AE745
c3_at 0xd72b, 5, call near 0x705944 ; VA=006AE748
c3_at 0xd730, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE74D
c3_at 0xd733, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE750
c3_at 0xd736, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE753
c3_at 0xd73c, 3, mov al, byte [byte eax + 0x10] ; VA=006AE759
c3_at 0xd73f, 1, ret ; VA=006AE75C
opaque 0xd740, 0x2adb5d, 0x3
c3_at 0xd743, 1, push ebp ; VA=006AE760
c3_at 0xd744, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE761
c3_at 0xd746, 5, call near 0x705944 ; VA=006AE763
c3_at 0xd74b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE768
c3_at 0xd74e, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE76B
c3_at 0xd751, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE76E
c3_at 0xd757, 3, mov dl, byte [byte ebp + 8] ; VA=006AE774
c3_at 0xd75a, 3, mov byte [byte eax + 0x10], dl ; VA=006AE777
c3_at 0xd75d, 1, pop ebp ; VA=006AE77A
c3_at 0xd75e, 3, ret 4 ; VA=006AE77B
opaque 0xd761, 0x2adb7e, 0x2
c3_at 0xd763, 5, call near 0x705944 ; VA=006AE780
c3_at 0xd768, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE785
c3_at 0xd76b, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE788
c3_at 0xd76e, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE78B
c3_at 0xd774, 5, call near 0x5de0bc ; VA=006AE791
c3_at 0xd779, 1, ret ; VA=006AE796
opaque 0xd77a, 0x2adb97, 0x1
c3_at 0xd77b, 1, push ebp ; VA=006AE798
c3_at 0xd77c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE799
c3_at 0xd77e, 1, push ebx ; VA=006AE79B
c3_at 0xd77f, 5, call near 0x705944 ; VA=006AE79C
c3_at 0xd784, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE7A1
c3_at 0xd787, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE7A4
c3_at 0xd78a, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE7A7
c3_at 0xd790, 5, call near 0x5de0bc ; VA=006AE7AD
c3_at 0xd795, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AE7B2
c3_at 0xd797, 5, call near 0x705944 ; VA=006AE7B4
c3_at 0xd79c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE7B9
c3_at 0xd79f, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE7BC
c3_at 0xd7a2, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE7BF
c3_at 0xd7a8, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006AE7C5
c3_at 0xd7ab, 3, mov edx, dword [byte ebp + 8] ; VA=006AE7C8
c3_at 0xd7ae, 5, call near 0x5ddfd0 ; VA=006AE7CB
c3_at 0xd7b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE7D0
c3_at 0xd7b5, 1, pop ebx ; VA=006AE7D2
c3_at 0xd7b6, 1, pop ebp ; VA=006AE7D3
c3_at 0xd7b7, 3, ret 8 ; VA=006AE7D4
opaque 0xd7ba, 0x2adbd7, 0x1
c3_at 0xd7bb, 1, push ebp ; VA=006AE7D8
c3_at 0xd7bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE7D9
c3_at 0xd7be, 1, push ebx ; VA=006AE7DB
c3_at 0xd7bf, 3, mov ebx, dword [byte ebp + 8] ; VA=006AE7DC
c3_at 0xd7c2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AE7DF
c3_at 0xd7c4, 2, jl short 0x6ae815 ; VA=006AE7E1
c3_at 0xd7c6, 5, call near 0x705944 ; VA=006AE7E3
c3_at 0xd7cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE7E8
c3_at 0xd7ce, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE7EB
c3_at 0xd7d1, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE7EE
c3_at 0xd7d7, 5, call near 0x5de0bc ; VA=006AE7F4
c3_at 0xd7dc, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006AE7F9
c3_at 0xd7de, 2, jge short 0x6ae815 ; VA=006AE7FB
c3_at 0xd7e0, 5, call near 0x705944 ; VA=006AE7FD
c3_at 0xd7e5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE802
c3_at 0xd7e8, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE805
c3_at 0xd7eb, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE808
c3_at 0xd7f1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AE80E
c3_at 0xd7f3, 5, call near 0x5de0b0 ; VA=006AE810
c3_at 0xd7f8, 1, pop ebx ; VA=006AE815
c3_at 0xd7f9, 1, pop ebp ; VA=006AE816
c3_at 0xd7fa, 3, ret 4 ; VA=006AE817
opaque 0xd7fd, 0x2adc1a, 0x2
c3_at 0xd7ff, 1, push ebp ; VA=006AE81C
c3_at 0xd800, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE81D
c3_at 0xd802, 5, call near 0x705944 ; VA=006AE81F
c3_at 0xd807, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE824
c3_at 0xd80a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE827
c3_at 0xd80d, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE82A
c3_at 0xd813, 3, mov edx, dword [byte ebp + 8] ; VA=006AE830
c3_at 0xd816, 5, call near 0x5de0d0 ; VA=006AE833
c3_at 0xd81b, 1, pop ebp ; VA=006AE838
c3_at 0xd81c, 3, ret 4 ; VA=006AE839
c3_at 0xd81f, 1, push ebp ; VA=006AE83C
c3_at 0xd820, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE83D
c3_at 0xd822, 5, call near 0x705944 ; VA=006AE83F
c3_at 0xd827, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE844
c3_at 0xd82a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE847
c3_at 0xd82d, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE84A
c3_at 0xd833, 3, mov edx, dword [byte ebp + 8] ; VA=006AE850
c3_at 0xd836, 5, call near 0x5de124 ; VA=006AE853
c3_at 0xd83b, 1, pop ebp ; VA=006AE858
c3_at 0xd83c, 3, ret 4 ; VA=006AE859
c3_at 0xd83f, 1, push ebp ; VA=006AE85C
c3_at 0xd840, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE85D
c3_at 0xd842, 2, push strict byte 0 ; VA=006AE85F
c3_at 0xd844, 2, push strict byte 0 ; VA=006AE861
c3_at 0xd846, 2, push strict byte 0 ; VA=006AE863
c3_at 0xd848, 1, push ebx ; VA=006AE865
c3_at 0xd849, 3, mov ebx, dword [byte ebp + 8] ; VA=006AE866
c3_at 0xd84c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AE869
c3_at 0xd84e, 1, push ebp ; VA=006AE86B
c3_at 0xd84f, 5, push strict dword 0x6ae996 ; VA=006AE86C
c3_at 0xd854, 3, push dword fs:[eax] ; VA=006AE871
c3_at 0xd857, 3, mov dword fs:[eax], esp ; VA=006AE874
c3_at 0xd85a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AE877
c3_at 0xd85c, 6, jl near 0x6ae97b ; VA=006AE879
c3_at 0xd862, 5, call near 0x705944 ; VA=006AE87F
c3_at 0xd867, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE884
c3_at 0xd86a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE887
c3_at 0xd86d, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE88A
c3_at 0xd873, 5, call near 0x5de0bc ; VA=006AE890
c3_at 0xd878, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006AE895
c3_at 0xd87a, 6, jge near 0x6ae97b ; VA=006AE897
c3_at 0xd880, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=006AE89D
c3_at 0xd884, 2, jne short 0x6ae8c8 ; VA=006AE8A1
c3_at 0xd886, 5, call near 0x705944 ; VA=006AE8A3
c3_at 0xd88b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE8A8
c3_at 0xd88e, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE8AB
c3_at 0xd891, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE8AE
c3_at 0xd897, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AE8B4
c3_at 0xd899, 5, call near 0x5de178 ; VA=006AE8B6
c3_at 0xd89e, 3, mov edx, dword [byte eax + 8] ; VA=006AE8BB
c3_at 0xd8a1, 3, lea eax, [byte ebp - 4] ; VA=006AE8BE
c3_at 0xd8a4, 5, call near 0x405498 ; VA=006AE8C1
c3_at 0xd8a9, 2, jmp short 0x6ae8d3 ; VA=006AE8C6
c3_at 0xd8ab, 3, lea eax, [byte ebp - 4] ; VA=006AE8C8
c3_at 0xd8ae, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AE8CB
c3_at 0xd8b1, 5, call near 0x405498 ; VA=006AE8CE
c3_at 0xd8b6, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006AE8D3
c3_at 0xd8ba, 6, je near 0x6ae97b ; VA=006AE8D7
c3_at 0xd8c0, 3, lea edx, [byte ebp - 8] ; VA=006AE8DD
c3_at 0xd8c3, 3, mov eax, dword [byte ebp - 4] ; VA=006AE8E0
c3_at 0xd8c6, 5, call near 0x8467ec ; VA=006AE8E3
c3_at 0xd8cb, 3, mov eax, dword [byte ebp - 8] ; VA=006AE8E8
c3_at 0xd8ce, 5, mov edx, strict dword 0x6ae9ac ; VA=006AE8EB
c3_at 0xd8d3, 5, call near 0x40be30 ; VA=006AE8F0
c3_at 0xd8d8, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE8F5
c3_at 0xd8da, 2, je short 0x6ae91b ; VA=006AE8F7
c3_at 0xd8dc, 5, call near 0x705944 ; VA=006AE8F9
c3_at 0xd8e1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE8FE
c3_at 0xd8e4, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE901
c3_at 0xd8e7, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE904
c3_at 0xd8ed, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AE90A
c3_at 0xd8ef, 5, call near 0x5de178 ; VA=006AE90C
c3_at 0xd8f4, 3, mov edx, dword [byte ebp - 4] ; VA=006AE911
c3_at 0xd8f7, 5, call near 0x5dddb0 ; VA=006AE914
c3_at 0xd8fc, 2, jmp short 0x6ae97b ; VA=006AE919
c3_at 0xd8fe, 3, lea edx, [byte ebp - 0xc] ; VA=006AE91B
c3_at 0xd901, 3, mov eax, dword [byte ebp - 4] ; VA=006AE91E
c3_at 0xd904, 5, call near 0x8467ec ; VA=006AE921
c3_at 0xd909, 3, mov eax, dword [byte ebp - 0xc] ; VA=006AE926
c3_at 0xd90c, 5, mov edx, strict dword 0x6ae9b8 ; VA=006AE929
c3_at 0xd911, 5, call near 0x40be30 ; VA=006AE92E
c3_at 0xd916, 2, c3rr 0x84, al, al ; test al, al ; VA=006AE933
c3_at 0xd918, 2, je short 0x6ae95b ; VA=006AE935
c3_at 0xd91a, 5, call near 0x705944 ; VA=006AE937
c3_at 0xd91f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE93C
c3_at 0xd922, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE93F
c3_at 0xd925, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE942
c3_at 0xd92b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AE948
c3_at 0xd92d, 5, call near 0x5de178 ; VA=006AE94A
c3_at 0xd932, 2, mov cl, strict byte 1 ; VA=006AE94F
c3_at 0xd934, 3, mov edx, dword [byte ebp - 4] ; VA=006AE951
c3_at 0xd937, 5, call near 0x5ddb8c ; VA=006AE954
c3_at 0xd93c, 2, jmp short 0x6ae97b ; VA=006AE959
c3_at 0xd93e, 5, call near 0x705944 ; VA=006AE95B
c3_at 0xd943, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE960
c3_at 0xd946, 3, mov eax, dword [byte eax + 0x50] ; VA=006AE963
c3_at 0xd949, 6, mov eax, dword [dword eax + 0x13c] ; VA=006AE966
c3_at 0xd94f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AE96C
c3_at 0xd951, 5, call near 0x5de178 ; VA=006AE96E
c3_at 0xd956, 3, mov edx, dword [byte ebp - 4] ; VA=006AE973
c3_at 0xd959, 5, call near 0x5ddac8 ; VA=006AE976
c3_at 0xd95e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AE97B
c3_at 0xd960, 1, pop edx ; VA=006AE97D
c3_at 0xd961, 1, pop ecx ; VA=006AE97E
c3_at 0xd962, 1, pop ecx ; VA=006AE97F
c3_at 0xd963, 3, mov dword fs:[eax], edx ; VA=006AE980
c3_at 0xd966, 5, push strict dword 0x6ae99d ; VA=006AE983
c3_at 0xd96b, 3, lea eax, [byte ebp - 0xc] ; VA=006AE988
c3_at 0xd96e, 5, mov edx, strict dword 3 ; VA=006AE98B
c3_at 0xd973, 5, call near 0x405424 ; VA=006AE990
c3_at 0xd978, 1, ret ; VA=006AE995
opaque 0xd979, 0x2add96, 0x26
c3_at 0xd99f, 5, call near 0x705944 ; VA=006AE9BC
c3_at 0xd9a4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE9C1
c3_at 0xd9a7, 7, movzx eax, byte [dword eax + 0x198] ; VA=006AE9C4
c3_at 0xd9ae, 1, ret ; VA=006AE9CB
c3_at 0xd9af, 1, push ebp ; VA=006AE9CC
c3_at 0xd9b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE9CD
c3_at 0xd9b2, 5, call near 0x705944 ; VA=006AE9CF
c3_at 0xd9b7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AE9D4
c3_at 0xd9ba, 3, mov dl, byte [byte ebp + 8] ; VA=006AE9D7
c3_at 0xd9bd, 6, mov byte [dword eax + 0x198], dl ; VA=006AE9DA
c3_at 0xd9c3, 1, pop ebp ; VA=006AE9E0
c3_at 0xd9c4, 3, ret 4 ; VA=006AE9E1
c3_at 0xd9c7, 1, push ebp ; VA=006AE9E4
c3_at 0xd9c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AE9E5
c3_at 0xd9ca, 1, push ebx ; VA=006AE9E7
c3_at 0xd9cb, 1, push esi ; VA=006AE9E8
c3_at 0xd9cc, 1, push edi ; VA=006AE9E9
c3_at 0xd9cd, 3, mov ebx, dword [byte ebp + 8] ; VA=006AE9EA
c3_at 0xd9d0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AE9ED
c3_at 0xd9d2, 1, push ebp ; VA=006AE9EF
c3_at 0xd9d3, 5, push strict dword 0x6aea25 ; VA=006AE9F0
c3_at 0xd9d8, 3, push dword fs:[eax] ; VA=006AE9F5
c3_at 0xd9db, 3, mov dword fs:[eax], esp ; VA=006AE9F8
c3_at 0xd9de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AE9FB
c3_at 0xd9e0, 5, call near 0x4c3618 ; VA=006AE9FD
c3_at 0xd9e5, 2, c3rr 0x84, al, al ; test al, al ; VA=006AEA02
c3_at 0xd9e7, 2, je short 0x6aea1b ; VA=006AEA04
c3_at 0xd9e9, 5, call near 0x705944 ; VA=006AEA06
c3_at 0xd9ee, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEA0B
c3_at 0xd9f1, 6, mov eax, dword [dword eax + 0x194] ; VA=006AEA0E
c3_at 0xd9f7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AEA14
c3_at 0xd9f9, 2, mov ecx, dword [eax] ; VA=006AEA16
c3_at 0xd9fb, 3, call dword [byte ecx + 0x4c] ; VA=006AEA18
c3_at 0xd9fe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEA1B
c3_at 0xda00, 1, pop edx ; VA=006AEA1D
c3_at 0xda01, 1, pop ecx ; VA=006AEA1E
c3_at 0xda02, 1, pop ecx ; VA=006AEA1F
c3_at 0xda03, 3, mov dword fs:[eax], edx ; VA=006AEA20
c3_at 0xda06, 2, jmp short 0x6aea2f ; VA=006AEA23
opaque 0xda08, 0x2ade25, 0xa
c3_at 0xda12, 1, pop edi ; VA=006AEA2F
c3_at 0xda13, 1, pop esi ; VA=006AEA30
c3_at 0xda14, 1, pop ebx ; VA=006AEA31
c3_at 0xda15, 1, pop ebp ; VA=006AEA32
c3_at 0xda16, 3, ret 4 ; VA=006AEA33
opaque 0xda19, 0x2ade36, 0x2
c3_at 0xda1b, 1, push ebp ; VA=006AEA38
c3_at 0xda1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEA39
c3_at 0xda1e, 2, push strict byte 0 ; VA=006AEA3B
c3_at 0xda20, 1, push ebx ; VA=006AEA3D
c3_at 0xda21, 1, push esi ; VA=006AEA3E
c3_at 0xda22, 1, push edi ; VA=006AEA3F
c3_at 0xda23, 3, mov ebx, dword [byte ebp + 8] ; VA=006AEA40
c3_at 0xda26, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEA43
c3_at 0xda28, 1, push ebp ; VA=006AEA45
c3_at 0xda29, 5, push strict dword 0x6aeab0 ; VA=006AEA46
c3_at 0xda2e, 3, push dword fs:[eax] ; VA=006AEA4B
c3_at 0xda31, 3, mov dword fs:[eax], esp ; VA=006AEA4E
c3_at 0xda34, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEA51
c3_at 0xda36, 1, push ebp ; VA=006AEA53
c3_at 0xda37, 5, push strict dword 0x6aea90 ; VA=006AEA54
c3_at 0xda3c, 3, push dword fs:[eax] ; VA=006AEA59
c3_at 0xda3f, 3, mov dword fs:[eax], esp ; VA=006AEA5C
c3_at 0xda42, 3, lea edx, [byte ebp - 4] ; VA=006AEA5F
c3_at 0xda45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AEA62
c3_at 0xda47, 5, call near 0x40d0a4 ; VA=006AEA64
c3_at 0xda4c, 3, mov eax, dword [byte ebp - 4] ; VA=006AEA69
c3_at 0xda4f, 5, call near 0x4c322c ; VA=006AEA6C
c3_at 0xda54, 5, call near 0x705944 ; VA=006AEA71
c3_at 0xda59, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEA76
c3_at 0xda5c, 6, mov eax, dword [dword eax + 0x194] ; VA=006AEA79
c3_at 0xda62, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AEA7F
c3_at 0xda64, 2, mov ecx, dword [eax] ; VA=006AEA81
c3_at 0xda66, 3, call dword [byte ecx + 0x50] ; VA=006AEA83
c3_at 0xda69, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEA86
c3_at 0xda6b, 1, pop edx ; VA=006AEA88
c3_at 0xda6c, 1, pop ecx ; VA=006AEA89
c3_at 0xda6d, 1, pop ecx ; VA=006AEA8A
c3_at 0xda6e, 3, mov dword fs:[eax], edx ; VA=006AEA8B
c3_at 0xda71, 2, jmp short 0x6aea9a ; VA=006AEA8E
opaque 0xda73, 0x2ade90, 0xa
c3_at 0xda7d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEA9A
c3_at 0xda7f, 1, pop edx ; VA=006AEA9C
c3_at 0xda80, 1, pop ecx ; VA=006AEA9D
c3_at 0xda81, 1, pop ecx ; VA=006AEA9E
c3_at 0xda82, 3, mov dword fs:[eax], edx ; VA=006AEA9F
c3_at 0xda85, 5, push strict dword 0x6aeab7 ; VA=006AEAA2
c3_at 0xda8a, 3, lea eax, [byte ebp - 4] ; VA=006AEAA7
c3_at 0xda8d, 5, call near 0x405400 ; VA=006AEAAA
c3_at 0xda92, 1, ret ; VA=006AEAAF
opaque 0xda93, 0x2adeb0, 0x10
c3_at 0xdaa3, 1, push ebp ; VA=006AEAC0
c3_at 0xdaa4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEAC1
c3_at 0xdaa6, 3, add esp, strict byte -0x14 ; VA=006AEAC3
c3_at 0xdaa9, 1, push ebx ; VA=006AEAC6
c3_at 0xdaaa, 1, push esi ; VA=006AEAC7
c3_at 0xdaab, 1, push edi ; VA=006AEAC8
c3_at 0xdaac, 6, mov edi, dword [dword 0x8fba08] ; VA=006AEAC9
c3_at 0xdab2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006AEACF
c3_at 0xdab4, 5, call near 0x705944 ; VA=006AEAD1
c3_at 0xdab9, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006AEAD6
c3_at 0xdabd, 6, je near 0x6aed08 ; VA=006AEADA
c3_at 0xdac3, 5, call near 0x705944 ; VA=006AEAE0
c3_at 0xdac8, 3, mov eax, dword [byte eax + 0x74] ; VA=006AEAE5
c3_at 0xdacb, 5, call near 0x895878 ; VA=006AEAE8
c3_at 0xdad0, 5, call near 0x57a700 ; VA=006AEAED
c3_at 0xdad5, 5, mov eax, dword [dword 0x8fbbfc] ; VA=006AEAF2
c3_at 0xdada, 2, mov eax, dword [eax] ; VA=006AEAF7
c3_at 0xdadc, 1, dec eax ; VA=006AEAF9
c3_at 0xdadd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AEAFA
c3_at 0xdadf, 6, jle near 0x6aed06 ; VA=006AEAFC
c3_at 0xdae5, 3, mov dword [byte ebp - 4], eax ; VA=006AEB02
c3_at 0xdae8, 5, mov ebx, strict dword 1 ; VA=006AEB05
c3_at 0xdaed, 3, lea eax, [ebx + ebx*4] ; VA=006AEB0A
c3_at 0xdaf0, 2, mov edx, dword [edi] ; VA=006AEB0D
c3_at 0xdaf2, 5, cmp byte [byte edx + eax*2 + 4], strict byte 0x20 ; VA=006AEB0F
c3_at 0xdaf7, 6, jne near 0x6aecfc ; VA=006AEB14
c3_at 0xdafd, 2, mov edx, dword [edi] ; VA=006AEB1A
c3_at 0xdaff, 4, movzx edx, word [edx + eax*2] ; VA=006AEB1C
c3_at 0xdb03, 3, cmp edx, dword [byte ebp + 0xc] ; VA=006AEB20
c3_at 0xdb06, 6, jl near 0x6aecfc ; VA=006AEB23
c3_at 0xdb0c, 2, mov edx, dword [edi] ; VA=006AEB29
c3_at 0xdb0e, 5, movzx eax, word [byte edx + eax*2 + 2] ; VA=006AEB2B
c3_at 0xdb13, 3, cmp eax, dword [byte ebp + 0x10] ; VA=006AEB30
c3_at 0xdb16, 6, jl near 0x6aecfc ; VA=006AEB33
c3_at 0xdb1c, 4, cmp byte [byte ebp + 8], strict byte 0 ; VA=006AEB39
c3_at 0xdb20, 2, je short 0x6aebb6 ; VA=006AEB3D
c3_at 0xdb22, 3, lea esi, [ebx + ebx*4] ; VA=006AEB3F
c3_at 0xdb25, 2, mov eax, dword [edi] ; VA=006AEB42
c3_at 0xdb27, 4, movzx eax, word [eax + esi*2] ; VA=006AEB44
c3_at 0xdb2b, 3, mov dword [byte ebp - 8], eax ; VA=006AEB48
c3_at 0xdb2e, 3, fild dword [byte ebp - 8] ; VA=006AEB4B
c3_at 0xdb31, 2, mov eax, dword [edi] ; VA=006AEB4E
c3_at 0xdb33, 5, movzx eax, word [byte eax + esi*2 + 2] ; VA=006AEB50
c3_at 0xdb38, 3, mov dword [byte ebp - 0xc], eax ; VA=006AEB55
c3_at 0xdb3b, 3, fild dword [byte ebp - 0xc] ; VA=006AEB58
c3_at 0xdb3e, 2, fdivp st1 ; VA=006AEB5B
c3_at 0xdb40, 6, db 0xdb,0x2d,0x14,0xed,0x6a,0x00 ; VA=006AEB5D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdb46, 2, fsubp st1 ; VA=006AEB63
c3_at 0xdb48, 2, fabs ; VA=006AEB65
c3_at 0xdb4a, 6, db 0xdb,0x2d,0x20,0xed,0x6a,0x00 ; VA=006AEB67 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdb50, 2, fcompp ; VA=006AEB6D
c3_at 0xdb52, 2, fnstsw ax ; VA=006AEB6F
c3_at 0xdb54, 1, sahf ; VA=006AEB71
c3_at 0xdb55, 6, jae near 0x6aec2b ; VA=006AEB72
c3_at 0xdb5b, 3, lea eax, [ebx + ebx*4] ; VA=006AEB78
c3_at 0xdb5e, 2, mov edx, dword [edi] ; VA=006AEB7B
c3_at 0xdb60, 4, movzx eax, word [edx + eax*2] ; VA=006AEB7D
c3_at 0xdb64, 3, mov dword [byte ebp - 0x10], eax ; VA=006AEB81
c3_at 0xdb67, 3, fild dword [byte ebp - 0x10] ; VA=006AEB84
c3_at 0xdb6a, 3, lea eax, [ebx + ebx*4] ; VA=006AEB87
c3_at 0xdb6d, 2, mov edx, dword [edi] ; VA=006AEB8A
c3_at 0xdb6f, 5, movzx eax, word [byte edx + eax*2 + 2] ; VA=006AEB8C
c3_at 0xdb74, 3, mov dword [byte ebp - 0x14], eax ; VA=006AEB91
c3_at 0xdb77, 3, fild dword [byte ebp - 0x14] ; VA=006AEB94
c3_at 0xdb7a, 2, fdivp st1 ; VA=006AEB97
c3_at 0xdb7c, 6, db 0xdb,0x2d,0x2c,0xed,0x6a,0x00 ; VA=006AEB99 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdb82, 2, fsubp st1 ; VA=006AEB9F
c3_at 0xdb84, 2, fabs ; VA=006AEBA1
c3_at 0xdb86, 6, db 0xdb,0x2d,0x20,0xed,0x6a,0x00 ; VA=006AEBA3 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdb8c, 2, fcompp ; VA=006AEBA9
c3_at 0xdb8e, 2, fnstsw ax ; VA=006AEBAB
c3_at 0xdb90, 1, sahf ; VA=006AEBAD
c3_at 0xdb91, 6, jb near 0x6aecfc ; VA=006AEBAE
c3_at 0xdb97, 2, jmp short 0x6aec2b ; VA=006AEBB4
c3_at 0xdb99, 3, lea esi, [ebx + ebx*4] ; VA=006AEBB6
c3_at 0xdb9c, 2, mov eax, dword [edi] ; VA=006AEBB9
c3_at 0xdb9e, 4, movzx eax, word [eax + esi*2] ; VA=006AEBBB
c3_at 0xdba2, 3, mov dword [byte ebp - 8], eax ; VA=006AEBBF
c3_at 0xdba5, 3, fild dword [byte ebp - 8] ; VA=006AEBC2
c3_at 0xdba8, 2, mov eax, dword [edi] ; VA=006AEBC5
c3_at 0xdbaa, 5, movzx eax, word [byte eax + esi*2 + 2] ; VA=006AEBC7
c3_at 0xdbaf, 3, mov dword [byte ebp - 0xc], eax ; VA=006AEBCC
c3_at 0xdbb2, 3, fild dword [byte ebp - 0xc] ; VA=006AEBCF
c3_at 0xdbb5, 2, fdivp st1 ; VA=006AEBD2
c3_at 0xdbb7, 6, db 0xdb,0x2d,0x14,0xed,0x6a,0x00 ; VA=006AEBD4 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdbbd, 2, fsubp st1 ; VA=006AEBDA
c3_at 0xdbbf, 2, fabs ; VA=006AEBDC
c3_at 0xdbc1, 6, db 0xdb,0x2d,0x20,0xed,0x6a,0x00 ; VA=006AEBDE OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdbc7, 2, fcompp ; VA=006AEBE4
c3_at 0xdbc9, 2, fnstsw ax ; VA=006AEBE6
c3_at 0xdbcb, 1, sahf ; VA=006AEBE8
c3_at 0xdbcc, 6, ja near 0x6aecfc ; VA=006AEBE9
c3_at 0xdbd2, 3, lea eax, [ebx + ebx*4] ; VA=006AEBEF
c3_at 0xdbd5, 2, mov edx, dword [edi] ; VA=006AEBF2
c3_at 0xdbd7, 4, movzx eax, word [edx + eax*2] ; VA=006AEBF4
c3_at 0xdbdb, 3, mov dword [byte ebp - 0x10], eax ; VA=006AEBF8
c3_at 0xdbde, 3, fild dword [byte ebp - 0x10] ; VA=006AEBFB
c3_at 0xdbe1, 3, lea eax, [ebx + ebx*4] ; VA=006AEBFE
c3_at 0xdbe4, 2, mov edx, dword [edi] ; VA=006AEC01
c3_at 0xdbe6, 5, movzx eax, word [byte edx + eax*2 + 2] ; VA=006AEC03
c3_at 0xdbeb, 3, mov dword [byte ebp - 0x14], eax ; VA=006AEC08
c3_at 0xdbee, 3, fild dword [byte ebp - 0x14] ; VA=006AEC0B
c3_at 0xdbf1, 2, fdivp st1 ; VA=006AEC0E
c3_at 0xdbf3, 6, db 0xdb,0x2d,0x2c,0xed,0x6a,0x00 ; VA=006AEC10 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdbf9, 2, fsubp st1 ; VA=006AEC16
c3_at 0xdbfb, 2, fabs ; VA=006AEC18
c3_at 0xdbfd, 6, db 0xdb,0x2d,0x20,0xed,0x6a,0x00 ; VA=006AEC1A OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xdc03, 2, fcompp ; VA=006AEC20
c3_at 0xdc05, 2, fnstsw ax ; VA=006AEC22
c3_at 0xdc07, 1, sahf ; VA=006AEC24
c3_at 0xdc08, 6, ja near 0x6aecfc ; VA=006AEC25
c3_at 0xdc0e, 5, call near 0x705944 ; VA=006AEC2B
c3_at 0xdc13, 3, mov eax, dword [byte eax + 0x74] ; VA=006AEC30
c3_at 0xdc16, 5, mov edx, strict dword 0x6aed40 ; VA=006AEC33
c3_at 0xdc1b, 5, call near 0x895430 ; VA=006AEC38
c3_at 0xdc20, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AEC3D
c3_at 0xdc22, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006AEC3F
c3_at 0xdc24, 5, mov edx, strict dword 0x6aed4c ; VA=006AEC41
c3_at 0xdc29, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEC46
c3_at 0xdc2b, 5, call near 0x8970b0 ; VA=006AEC48
c3_at 0xdc30, 3, lea eax, [ebx + ebx*4] ; VA=006AEC4D
c3_at 0xdc33, 2, mov edx, dword [edi] ; VA=006AEC50
c3_at 0xdc35, 4, movzx ecx, word [edx + eax*2] ; VA=006AEC52
c3_at 0xdc39, 5, mov edx, strict dword 0x6aed5c ; VA=006AEC56
c3_at 0xdc3e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEC5B
c3_at 0xdc40, 5, call near 0x8970b0 ; VA=006AEC5D
c3_at 0xdc45, 3, lea eax, [ebx + ebx*4] ; VA=006AEC62
c3_at 0xdc48, 2, mov edx, dword [edi] ; VA=006AEC65
c3_at 0xdc4a, 5, movzx ecx, word [byte edx + eax*2 + 2] ; VA=006AEC67
c3_at 0xdc4f, 5, mov edx, strict dword 0x6aed6c ; VA=006AEC6C
c3_at 0xdc54, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEC71
c3_at 0xdc56, 5, call near 0x8970b0 ; VA=006AEC73
c3_at 0xdc5b, 3, lea eax, [ebx + ebx*4] ; VA=006AEC78
c3_at 0xdc5e, 2, mov edx, dword [edi] ; VA=006AEC7B
c3_at 0xdc60, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006AEC7D
c3_at 0xdc62, 4, mov cl, byte [byte edx + eax*2 + 4] ; VA=006AEC7F
c3_at 0xdc66, 5, mov edx, strict dword 0x6aed7c ; VA=006AEC83
c3_at 0xdc6b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEC88
c3_at 0xdc6d, 5, call near 0x8970b0 ; VA=006AEC8A
c3_at 0xdc72, 3, lea eax, [ebx + ebx*4] ; VA=006AEC8F
c3_at 0xdc75, 2, mov edx, dword [edi] ; VA=006AEC92
c3_at 0xdc77, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006AEC94
c3_at 0xdc79, 4, mov cl, byte [byte edx + eax*2 + 5] ; VA=006AEC96
c3_at 0xdc7d, 5, mov edx, strict dword 0x6aed90 ; VA=006AEC9A
c3_at 0xdc82, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEC9F
c3_at 0xdc84, 5, call near 0x8970b0 ; VA=006AECA1
c3_at 0xdc89, 3, lea eax, [ebx + ebx*4] ; VA=006AECA6
c3_at 0xdc8c, 2, mov edx, dword [edi] ; VA=006AECA9
c3_at 0xdc8e, 4, mov ecx, dword [byte edx + eax*2 + 6] ; VA=006AECAB
c3_at 0xdc92, 5, mov edx, strict dword 0x6aeda8 ; VA=006AECAF
c3_at 0xdc97, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AECB4
c3_at 0xdc99, 5, call near 0x8971c4 ; VA=006AECB6
c3_at 0xdc9e, 5, mov eax, dword [dword 0x8fcd5c] ; VA=006AECBB
c3_at 0xdca3, 2, mov eax, dword [eax] ; VA=006AECC0
c3_at 0xdca5, 5, call near 0x47a1d0 ; VA=006AECC2
c3_at 0xdcaa, 3, lea edx, [ebx + ebx*4] ; VA=006AECC7
c3_at 0xdcad, 2, mov ecx, dword [edi] ; VA=006AECCA
c3_at 0xdcaf, 4, movzx edx, word [ecx + edx*2] ; VA=006AECCC
c3_at 0xdcb3, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=006AECD0
c3_at 0xdcb5, 2, jne short 0x6aecfc ; VA=006AECD2
c3_at 0xdcb7, 5, mov eax, dword [dword 0x8fcd5c] ; VA=006AECD4
c3_at 0xdcbc, 2, mov eax, dword [eax] ; VA=006AECD9
c3_at 0xdcbe, 5, call near 0x47a1c4 ; VA=006AECDB
c3_at 0xdcc3, 3, lea edx, [ebx + ebx*4] ; VA=006AECE0
c3_at 0xdcc6, 2, mov ecx, dword [edi] ; VA=006AECE3
c3_at 0xdcc8, 5, movzx edx, word [byte ecx + edx*2 + 2] ; VA=006AECE5
c3_at 0xdccd, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=006AECEA
c3_at 0xdccf, 2, jne short 0x6aecfc ; VA=006AECEC
c3_at 0xdcd1, 2, mov cl, strict byte 1 ; VA=006AECEE
c3_at 0xdcd3, 5, mov edx, strict dword 0x6aedbc ; VA=006AECF0
c3_at 0xdcd8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AECF5
c3_at 0xdcda, 5, call near 0x896e90 ; VA=006AECF7
c3_at 0xdcdf, 1, inc ebx ; VA=006AECFC
c3_at 0xdce0, 3, dec dword [byte ebp - 4] ; VA=006AECFD
c3_at 0xdce3, 6, jne near 0x6aeb0a ; VA=006AED00
c3_at 0xdce9, 2, mov bl, strict byte 1 ; VA=006AED06
c3_at 0xdceb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AED08
c3_at 0xdced, 1, pop edi ; VA=006AED0A
c3_at 0xdcee, 1, pop esi ; VA=006AED0B
c3_at 0xdcef, 1, pop ebx ; VA=006AED0C
c3_at 0xdcf0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AED0D
c3_at 0xdcf2, 1, pop ebp ; VA=006AED0F
c3_at 0xdcf3, 3, ret 0xc ; VA=006AED10
    db C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6aeac0+159 (game-template-bodies-236-20261123)
opaque 0xdcf7, 0x2ae114, 0xb
    db C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6aeac0+169 (game-template-bodies-236-20261123)
opaque 0xdd03, 0x2ae120, 0xb
    db C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6aeac0+219 (game-template-bodies-236-20261123)
opaque 0xdd0f, 0x2ae12c, 0xb
    db C3AlignZero30 ; zero alignment before AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6aeac0 at 0x6aec38 (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6aeac0 at 0x6aec38
    dd 0x6aed41 - 0x6aed40 ; payload extent ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6aeac0 at 0x6aec38
    db 0x2a ; DirectLiterals[334].payload
    db 0 ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6aeac0 at 0x6aec38
    dw C3AlignZero27 ; zero alignment before AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec48 (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec48
    dd 0x6aed51 - 0x6aed4c ; payload extent ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec48
    db 0x69, 0x6e, 0x64, 0x65, 0x78 ; DirectLiterals[335].payload
    db 0 ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec48
opaque 0xdd35, 0x2ae152, 0x21
    db C3AlignZero27 ; zero alignment before AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec8a (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec8a
    dd 0x6aed86 - 0x6aed7c ; payload extent ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec8a
    db 0x43, 0x6f, 0x6c, 0x6f, 0x72, 0x44, 0x65, 0x70, 0x74, 0x68 ; DirectLiterals[336].payload
    db 0 ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aec8a
    db C3AlignZero27 ; zero alignment before AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aeca1 (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aeca1
    dd 0x6aed9c - 0x6aed90 ; payload extent ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aeca1
    db 0x4d, 0x61, 0x78, 0x46, 0x72, 0x65, 0x71, 0x75, 0x65, 0x6e, 0x63, 0x79 ; DirectLiterals[337].payload
    db 0 ; AnsiString passed to C3OSWProperties.TNode.WriteInteger by 0x6aeac0 at 0x6aeca1
opaque 0xdd80, 0x2ae19d, 0x27
c3_at 0xdda7, 1, push ebp ; VA=006AEDC4
c3_at 0xdda8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEDC5
c3_at 0xddaa, 5, call near 0x705944 ; VA=006AEDC7
c3_at 0xddaf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEDCC
c3_at 0xddb2, 3, mov eax, dword [byte eax + 0x54] ; VA=006AEDCF
c3_at 0xddb5, 3, mov eax, dword [byte eax + 0x30] ; VA=006AEDD2
c3_at 0xddb8, 3, mov edx, dword [byte ebp + 8] ; VA=006AEDD5
c3_at 0xddbb, 5, call near 0x57b1c4 ; VA=006AEDD8
c3_at 0xddc0, 1, pop ebp ; VA=006AEDDD
c3_at 0xddc1, 3, ret 4 ; VA=006AEDDE
opaque 0xddc4, 0x2ae1e1, 0x3
c3_at 0xddc7, 5, call near 0x705944 ; VA=006AEDE4
c3_at 0xddcc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEDE9
c3_at 0xddcf, 3, mov eax, dword [byte eax + 0x54] ; VA=006AEDEC
c3_at 0xddd2, 3, mov eax, dword [byte eax + 0x30] ; VA=006AEDEF
c3_at 0xddd5, 6, mov eax, dword [dword eax + 0xf8] ; VA=006AEDF2
c3_at 0xdddb, 1, ret ; VA=006AEDF8
opaque 0xdddc, 0x2ae1f9, 0x3
c3_at 0xdddf, 1, push ebp ; VA=006AEDFC
c3_at 0xdde0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEDFD
c3_at 0xdde2, 1, push ebx ; VA=006AEDFF
c3_at 0xdde3, 5, call near 0x705944 ; VA=006AEE00
c3_at 0xdde8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEE05
c3_at 0xddeb, 3, mov eax, dword [byte eax + 0x50] ; VA=006AEE08
c3_at 0xddee, 7, movzx eax, byte [dword eax + 0x19c] ; VA=006AEE0B
c3_at 0xddf5, 1, push eax ; VA=006AEE12
c3_at 0xddf6, 5, mov eax, dword [dword 0x8fc354] ; VA=006AEE13
c3_at 0xddfb, 3, mov ecx, dword [byte ebp + 8] ; VA=006AEE18
c3_at 0xddfe, 5, mov edx, strict dword 3 ; VA=006AEE1B
c3_at 0xde03, 5, call near 0x895358 ; VA=006AEE20
c3_at 0xde08, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AEE25
c3_at 0xde0a, 5, call near 0x705944 ; VA=006AEE27
c3_at 0xde0f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEE2C
c3_at 0xde12, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AEE2F
c3_at 0xde14, 5, call near 0x717b9c ; VA=006AEE31
c3_at 0xde19, 1, pop ebx ; VA=006AEE36
c3_at 0xde1a, 1, pop ebp ; VA=006AEE37
c3_at 0xde1b, 3, ret 4 ; VA=006AEE38
opaque 0xde1e, 0x2ae23b, 0x1
c3_at 0xde1f, 1, push ebp ; VA=006AEE3C
c3_at 0xde20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEE3D
c3_at 0xde22, 5, call near 0x705944 ; VA=006AEE3F
c3_at 0xde27, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEE44
c3_at 0xde2a, 3, mov eax, dword [byte eax + 0x50] ; VA=006AEE47
c3_at 0xde2d, 7, movzx eax, byte [dword eax + 0x19c] ; VA=006AEE4A
c3_at 0xde34, 6, mov edx, dword [dword 0x8fc354] ; VA=006AEE51
c3_at 0xde3a, 3, mov edx, dword [edx + eax*4] ; VA=006AEE57
c3_at 0xde3d, 3, mov eax, dword [byte ebp + 8] ; VA=006AEE5A
c3_at 0xde40, 5, call near 0x405454 ; VA=006AEE5D
c3_at 0xde45, 1, pop ebp ; VA=006AEE62
c3_at 0xde46, 3, ret 4 ; VA=006AEE63
opaque 0xde49, 0x2ae266, 0x2
c3_at 0xde4b, 5, call near 0x705944 ; VA=006AEE68
c3_at 0xde50, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEE6D
c3_at 0xde53, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AEE70
c3_at 0xde56, 5, call near 0x735bf0 ; VA=006AEE73
c3_at 0xde5b, 1, ret ; VA=006AEE78
opaque 0xde5c, 0x2ae279, 0x3
c3_at 0xde5f, 5, call near 0x705944 ; VA=006AEE7C
c3_at 0xde64, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEE81
c3_at 0xde67, 3, mov eax, dword [byte eax + 0x6c] ; VA=006AEE84
c3_at 0xde6a, 6, mov eax, dword [dword eax + 0xfc] ; VA=006AEE87
c3_at 0xde70, 2, mov edx, dword [eax] ; VA=006AEE8D
c3_at 0xde72, 3, call dword [byte edx + 0x4c] ; VA=006AEE8F
c3_at 0xde75, 1, ret ; VA=006AEE92
opaque 0xde76, 0x2ae293, 0x1
c3_at 0xde77, 1, push ebp ; VA=006AEE94
c3_at 0xde78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEE95
c3_at 0xde7a, 5, call near 0x705944 ; VA=006AEE97
c3_at 0xde7f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEE9C
c3_at 0xde82, 5, call near 0x710228 ; VA=006AEE9F
c3_at 0xde87, 3, mov edx, dword [byte ebp + 8] ; VA=006AEEA4
c3_at 0xde8a, 5, call near 0x59ea68 ; VA=006AEEA7
c3_at 0xde8f, 1, pop ebp ; VA=006AEEAC
c3_at 0xde90, 3, ret 4 ; VA=006AEEAD
c3_at 0xde93, 1, push ebp ; VA=006AEEB0
c3_at 0xde94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEEB1
c3_at 0xde96, 5, call near 0x705944 ; VA=006AEEB3
c3_at 0xde9b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEEB8
c3_at 0xde9e, 5, call near 0x710228 ; VA=006AEEBB
c3_at 0xdea3, 6, mov eax, dword [dword eax + 0xac] ; VA=006AEEC0
c3_at 0xdea9, 6, mov eax, dword [dword eax + 0xa0] ; VA=006AEEC6
c3_at 0xdeaf, 3, mov edx, dword [byte ebp + 8] ; VA=006AEECC
c3_at 0xdeb2, 5, call near 0x4ef2c0 ; VA=006AEECF
c3_at 0xdeb7, 1, pop ebp ; VA=006AEED4
c3_at 0xdeb8, 3, ret 4 ; VA=006AEED5
c3_at 0xdebb, 1, push ebp ; VA=006AEED8
c3_at 0xdebc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEED9
c3_at 0xdebe, 5, call near 0x705944 ; VA=006AEEDB
c3_at 0xdec3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEEE0
c3_at 0xdec6, 5, call near 0x710228 ; VA=006AEEE3
c3_at 0xdecb, 6, mov eax, dword [dword eax + 0xac] ; VA=006AEEE8
c3_at 0xded1, 6, mov eax, dword [dword eax + 0xa0] ; VA=006AEEEE
c3_at 0xded7, 3, mov edx, dword [byte eax + 0x3c] ; VA=006AEEF4
c3_at 0xdeda, 3, mov eax, dword [byte ebp + 8] ; VA=006AEEF7
c3_at 0xdedd, 5, call near 0x405454 ; VA=006AEEFA
c3_at 0xdee2, 1, pop ebp ; VA=006AEEFF
c3_at 0xdee3, 3, ret 4 ; VA=006AEF00
opaque 0xdee6, 0x2ae303, 0x1
c3_at 0xdee7, 1, push ebp ; VA=006AEF04
c3_at 0xdee8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEF05
c3_at 0xdeea, 5, call near 0x705944 ; VA=006AEF07
c3_at 0xdeef, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AEF0C
c3_at 0xdef2, 5, call near 0x710228 ; VA=006AEF0F
c3_at 0xdef7, 6, mov eax, dword [dword eax + 0xb4] ; VA=006AEF14
c3_at 0xdefd, 3, mov edx, dword [byte ebp + 8] ; VA=006AEF1A
c3_at 0xdf00, 6, mov dword [dword eax + 0xac], edx ; VA=006AEF1D
c3_at 0xdf06, 1, pop ebp ; VA=006AEF23
c3_at 0xdf07, 3, ret 4 ; VA=006AEF24
opaque 0xdf0a, 0x2ae327, 0x1
c3_at 0xdf0b, 5, call near 0x705944 ; VA=006AEF28
c3_at 0xdf10, 5, call near 0x705de0 ; VA=006AEF2D
c3_at 0xdf15, 4, cmp dword [byte eax + 0x44], strict byte 0 ; VA=006AEF32
c3_at 0xdf19, 2, je short 0x6aef46 ; VA=006AEF36
c3_at 0xdf1b, 5, call near 0x705944 ; VA=006AEF38
c3_at 0xdf20, 5, call near 0x705de0 ; VA=006AEF3D
c3_at 0xdf25, 3, mov eax, dword [byte eax + 0x44] ; VA=006AEF42
c3_at 0xdf28, 1, ret ; VA=006AEF45
c3_at 0xdf29, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEF46
c3_at 0xdf2b, 1, ret ; VA=006AEF48
opaque 0xdf2c, 0x2ae349, 0x3
c3_at 0xdf2f, 1, push ebp ; VA=006AEF4C
c3_at 0xdf30, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEF4D
c3_at 0xdf32, 1, push ebx ; VA=006AEF4F
c3_at 0xdf33, 3, mov eax, dword [byte ebp + 0xc] ; VA=006AEF50
c3_at 0xdf36, 5, call near 0x4058b0 ; VA=006AEF53
c3_at 0xdf3b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEF58
c3_at 0xdf3d, 1, push ebp ; VA=006AEF5A
c3_at 0xdf3e, 5, push strict dword 0x6aef9a ; VA=006AEF5B
c3_at 0xdf43, 3, push dword fs:[eax] ; VA=006AEF60
c3_at 0xdf46, 3, mov dword fs:[eax], esp ; VA=006AEF63
c3_at 0xdf49, 5, call near 0x705944 ; VA=006AEF66
c3_at 0xdf4e, 3, mov edx, dword [byte ebp + 8] ; VA=006AEF6B
c3_at 0xdf51, 5, call near 0x70631c ; VA=006AEF6E
c3_at 0xdf56, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AEF73
c3_at 0xdf58, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AEF75
c3_at 0xdf5a, 2, je short 0x6aef84 ; VA=006AEF77
c3_at 0xdf5c, 3, lea eax, [byte ebx + 0xc] ; VA=006AEF79
c3_at 0xdf5f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AEF7C
c3_at 0xdf62, 5, call near 0x405454 ; VA=006AEF7F
c3_at 0xdf67, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AEF84
c3_at 0xdf69, 1, pop edx ; VA=006AEF86
c3_at 0xdf6a, 1, pop ecx ; VA=006AEF87
c3_at 0xdf6b, 1, pop ecx ; VA=006AEF88
c3_at 0xdf6c, 3, mov dword fs:[eax], edx ; VA=006AEF89
c3_at 0xdf6f, 5, push strict dword 0x6aefa1 ; VA=006AEF8C
c3_at 0xdf74, 3, lea eax, [byte ebp + 0xc] ; VA=006AEF91
c3_at 0xdf77, 5, call near 0x405400 ; VA=006AEF94
c3_at 0xdf7c, 1, ret ; VA=006AEF99
c3_at 0xdf7d, 5, jmp near 0x404d1c ; VA=006AEF9A
c3_at 0xdf82, 2, jmp short 0x6aef91 ; VA=006AEF9F
c3_at 0xdf84, 1, pop ebx ; VA=006AEFA1
c3_at 0xdf85, 1, pop ebp ; VA=006AEFA2
c3_at 0xdf86, 3, ret 8 ; VA=006AEFA3
opaque 0xdf89, 0x2ae3a6, 0x2
c3_at 0xdf8b, 1, push ebp ; VA=006AEFA8
c3_at 0xdf8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEFA9
c3_at 0xdf8e, 1, push ebx ; VA=006AEFAB
c3_at 0xdf8f, 1, push esi ; VA=006AEFAC
c3_at 0xdf90, 3, mov esi, dword [byte ebp + 8] ; VA=006AEFAD
c3_at 0xdf93, 5, call near 0x705944 ; VA=006AEFB0
c3_at 0xdf98, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AEFB5
c3_at 0xdf9b, 5, call near 0x70631c ; VA=006AEFB8
c3_at 0xdfa0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AEFBD
c3_at 0xdfa2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AEFBF
c3_at 0xdfa4, 2, je short 0x6aefcf ; VA=006AEFC1
c3_at 0xdfa6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEFC3
c3_at 0xdfa8, 3, mov edx, dword [byte ebx + 0xc] ; VA=006AEFC5
c3_at 0xdfab, 5, call near 0x405454 ; VA=006AEFC8
c3_at 0xdfb0, 2, jmp short 0x6aefd6 ; VA=006AEFCD
c3_at 0xdfb2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AEFCF
c3_at 0xdfb4, 5, call near 0x405400 ; VA=006AEFD1
c3_at 0xdfb9, 1, pop esi ; VA=006AEFD6
c3_at 0xdfba, 1, pop ebx ; VA=006AEFD7
c3_at 0xdfbb, 1, pop ebp ; VA=006AEFD8
c3_at 0xdfbc, 3, ret 8 ; VA=006AEFD9
c3_at 0xdfbf, 1, push ebp ; VA=006AEFDC
c3_at 0xdfc0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEFDD
c3_at 0xdfc2, 5, call near 0x705944 ; VA=006AEFDF
c3_at 0xdfc7, 5, call near 0x705de0 ; VA=006AEFE4
c3_at 0xdfcc, 3, mov eax, dword [byte eax + 0x34] ; VA=006AEFE9
c3_at 0xdfcf, 3, mov edx, dword [byte ebp + 8] ; VA=006AEFEC
c3_at 0xdfd2, 5, call near 0x768e04 ; VA=006AEFEF
c3_at 0xdfd7, 1, pop ebp ; VA=006AEFF4
c3_at 0xdfd8, 3, ret 4 ; VA=006AEFF5
c3_at 0xdfdb, 1, push ebp ; VA=006AEFF8
c3_at 0xdfdc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AEFF9
c3_at 0xdfde, 5, call near 0x705944 ; VA=006AEFFB
c3_at 0xdfe3, 5, call near 0x705de0 ; VA=006AF000
c3_at 0xdfe8, 3, mov eax, dword [byte eax + 0x34] ; VA=006AF005
c3_at 0xdfeb, 3, mov edx, dword [byte ebp + 8] ; VA=006AF008
c3_at 0xdfee, 5, call near 0x768d30 ; VA=006AF00B
c3_at 0xdff3, 1, pop ebp ; VA=006AF010
c3_at 0xdff4, 3, ret 4 ; VA=006AF011
c3_at 0xdff7, 1, push ebp ; VA=006AF014
c3_at 0xdff8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF015
c3_at 0xdffa, 5, call near 0x705944 ; VA=006AF017
c3_at 0xdfff, 3, mov edx, dword [byte ebp + 8] ; VA=006AF01C
c3_at 0xe002, 5, call near 0x70631c ; VA=006AF01F
c3_at 0xe007, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF024
c3_at 0xe009, 2, je short 0x6af02f ; VA=006AF026
c3_at 0xe00b, 5, call near 0x425a7c ; VA=006AF028
c3_at 0xe010, 2, jmp short 0x6af032 ; VA=006AF02D
c3_at 0xe012, 3, or eax, strict byte 0xffffffff ; VA=006AF02F
c3_at 0xe015, 1, pop ebp ; VA=006AF032
c3_at 0xe016, 3, ret 4 ; VA=006AF033
opaque 0xe019, 0x2ae436, 0x2
c3_at 0xe01b, 1, push ebp ; VA=006AF038
c3_at 0xe01c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF039
c3_at 0xe01e, 1, push ebx ; VA=006AF03B
c3_at 0xe01f, 5, call near 0x705944 ; VA=006AF03C
c3_at 0xe024, 5, call near 0x705de0 ; VA=006AF041
c3_at 0xe029, 3, mov eax, dword [byte eax + 0x34] ; VA=006AF046
c3_at 0xe02c, 5, call near 0x768dec ; VA=006AF049
c3_at 0xe031, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF04E
c3_at 0xe033, 3, lea eax, [byte ebx + 0xc] ; VA=006AF050
c3_at 0xe036, 3, mov edx, dword [byte ebp + 8] ; VA=006AF053
c3_at 0xe039, 5, call near 0x405454 ; VA=006AF056
c3_at 0xe03e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF05B
c3_at 0xe040, 1, pop ebx ; VA=006AF05D
c3_at 0xe041, 1, pop ebp ; VA=006AF05E
c3_at 0xe042, 3, ret 4 ; VA=006AF05F
opaque 0xe045, 0x2ae462, 0x2
c3_at 0xe047, 1, push ebp ; VA=006AF064
c3_at 0xe048, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF065
c3_at 0xe04a, 5, call near 0x705944 ; VA=006AF067
c3_at 0xe04f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF06C
c3_at 0xe052, 5, call near 0x70631c ; VA=006AF06F
c3_at 0xe057, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF074
c3_at 0xe059, 2, je short 0x6af07d ; VA=006AF076
c3_at 0xe05b, 3, mov al, byte [byte eax + 0x10] ; VA=006AF078
c3_at 0xe05e, 2, jmp short 0x6af07f ; VA=006AF07B
c3_at 0xe060, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF07D
c3_at 0xe062, 1, pop ebp ; VA=006AF07F
c3_at 0xe063, 3, ret 4 ; VA=006AF080
opaque 0xe066, 0x2ae483, 0x1
c3_at 0xe067, 1, push ebp ; VA=006AF084
c3_at 0xe068, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF085
c3_at 0xe06a, 5, call near 0x705944 ; VA=006AF087
c3_at 0xe06f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF08C
c3_at 0xe072, 5, call near 0x70631c ; VA=006AF08F
c3_at 0xe077, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF094
c3_at 0xe079, 2, je short 0x6af09e ; VA=006AF096
c3_at 0xe07b, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF098
c3_at 0xe07e, 3, mov byte [byte eax + 0x10], dl ; VA=006AF09B
c3_at 0xe081, 1, pop ebp ; VA=006AF09E
c3_at 0xe082, 3, ret 8 ; VA=006AF09F
opaque 0xe085, 0x2ae4a2, 0x2
c3_at 0xe087, 1, push ebp ; VA=006AF0A4
c3_at 0xe088, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF0A5
c3_at 0xe08a, 5, call near 0x705944 ; VA=006AF0A7
c3_at 0xe08f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF0AC
c3_at 0xe092, 5, call near 0x70631c ; VA=006AF0AF
c3_at 0xe097, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF0B4
c3_at 0xe099, 2, je short 0x6af0bf ; VA=006AF0B6
c3_at 0xe09b, 5, call near 0x7680cc ; VA=006AF0B8
c3_at 0xe0a0, 2, jmp short 0x6af0c1 ; VA=006AF0BD
c3_at 0xe0a2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF0BF
c3_at 0xe0a4, 1, pop ebp ; VA=006AF0C1
c3_at 0xe0a5, 3, ret 4 ; VA=006AF0C2
opaque 0xe0a8, 0x2ae4c5, 0x3
c3_at 0xe0ab, 1, push ebp ; VA=006AF0C8
c3_at 0xe0ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF0C9
c3_at 0xe0ae, 5, call near 0x705944 ; VA=006AF0CB
c3_at 0xe0b3, 3, mov edx, dword [byte ebp + 8] ; VA=006AF0D0
c3_at 0xe0b6, 5, call near 0x70631c ; VA=006AF0D3
c3_at 0xe0bb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF0D8
c3_at 0xe0bd, 2, je short 0x6af0e6 ; VA=006AF0DA
c3_at 0xe0bf, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF0DC
c3_at 0xe0c2, 5, call near 0x766cfc ; VA=006AF0DF
c3_at 0xe0c7, 2, jmp short 0x6af0e8 ; VA=006AF0E4
c3_at 0xe0c9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF0E6
c3_at 0xe0cb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF0E8
c3_at 0xe0cd, 2, je short 0x6af0f3 ; VA=006AF0EA
c3_at 0xe0cf, 5, call near 0x7b03c0 ; VA=006AF0EC
c3_at 0xe0d4, 2, jmp short 0x6af0f5 ; VA=006AF0F1
c3_at 0xe0d6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF0F3
c3_at 0xe0d8, 1, pop ebp ; VA=006AF0F5
c3_at 0xe0d9, 3, ret 8 ; VA=006AF0F6
opaque 0xe0dc, 0x2ae4f9, 0x3
c3_at 0xe0df, 1, push ebp ; VA=006AF0FC
c3_at 0xe0e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF0FD
c3_at 0xe0e2, 5, call near 0x705944 ; VA=006AF0FF
c3_at 0xe0e7, 3, mov edx, dword [byte ebp + 8] ; VA=006AF104
c3_at 0xe0ea, 5, call near 0x70631c ; VA=006AF107
c3_at 0xe0ef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF10C
c3_at 0xe0f1, 2, je short 0x6af117 ; VA=006AF10E
c3_at 0xe0f3, 5, call near 0x767ff0 ; VA=006AF110
c3_at 0xe0f8, 2, jmp short 0x6af119 ; VA=006AF115
c3_at 0xe0fa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF117
c3_at 0xe0fc, 1, pop ebp ; VA=006AF119
c3_at 0xe0fd, 3, ret 4 ; VA=006AF11A
opaque 0xe100, 0x2ae51d, 0x3
c3_at 0xe103, 1, push ebp ; VA=006AF120
c3_at 0xe104, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF121
c3_at 0xe106, 1, push ebx ; VA=006AF123
c3_at 0xe107, 5, call near 0x705944 ; VA=006AF124
c3_at 0xe10c, 3, mov edx, dword [byte ebp + 8] ; VA=006AF129
c3_at 0xe10f, 5, call near 0x70631c ; VA=006AF12C
c3_at 0xe114, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF131
c3_at 0xe116, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF133
c3_at 0xe118, 2, je short 0x6af143 ; VA=006AF135
c3_at 0xe11a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF137
c3_at 0xe11d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF13A
c3_at 0xe11f, 5, call near 0x766ce0 ; VA=006AF13C
c3_at 0xe124, 2, jmp short 0x6af145 ; VA=006AF141
c3_at 0xe126, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF143
c3_at 0xe128, 1, pop ebx ; VA=006AF145
c3_at 0xe129, 1, pop ebp ; VA=006AF146
c3_at 0xe12a, 3, ret 8 ; VA=006AF147
opaque 0xe12d, 0x2ae54a, 0x2
c3_at 0xe12f, 1, push ebp ; VA=006AF14C
c3_at 0xe130, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF14D
c3_at 0xe132, 1, push ebx ; VA=006AF14F
c3_at 0xe133, 5, call near 0x705944 ; VA=006AF150
c3_at 0xe138, 3, mov edx, dword [byte ebp + 8] ; VA=006AF155
c3_at 0xe13b, 5, call near 0x70631c ; VA=006AF158
c3_at 0xe140, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF15D
c3_at 0xe142, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF15F
c3_at 0xe144, 2, je short 0x6af177 ; VA=006AF161
c3_at 0xe146, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006AF163
c3_at 0xe148, 2, mov dl, strict byte 1 ; VA=006AF165
c3_at 0xe14a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF167
c3_at 0xe14c, 5, call near 0x768824 ; VA=006AF169
c3_at 0xe151, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF16E
c3_at 0xe153, 5, call near 0x767ff0 ; VA=006AF170
c3_at 0xe158, 2, jmp short 0x6af179 ; VA=006AF175
c3_at 0xe15a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF177
c3_at 0xe15c, 1, pop ebx ; VA=006AF179
c3_at 0xe15d, 1, pop ebp ; VA=006AF17A
c3_at 0xe15e, 3, ret 4 ; VA=006AF17B
opaque 0xe161, 0x2ae57e, 0x2
c3_at 0xe163, 1, push ebp ; VA=006AF180
c3_at 0xe164, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF181
c3_at 0xe166, 1, push ebx ; VA=006AF183
c3_at 0xe167, 5, call near 0x705944 ; VA=006AF184
c3_at 0xe16c, 3, mov edx, dword [byte ebp + 8] ; VA=006AF189
c3_at 0xe16f, 5, call near 0x70631c ; VA=006AF18C
c3_at 0xe174, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF191
c3_at 0xe176, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF193
c3_at 0xe178, 2, je short 0x6af1ad ; VA=006AF195
c3_at 0xe17a, 3, mov cl, byte [byte ebp + 0x10] ; VA=006AF197
c3_at 0xe17d, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF19A
c3_at 0xe180, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF19D
c3_at 0xe182, 5, call near 0x768824 ; VA=006AF19F
c3_at 0xe187, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF1A4
c3_at 0xe189, 5, call near 0x767ff0 ; VA=006AF1A6
c3_at 0xe18e, 2, jmp short 0x6af1af ; VA=006AF1AB
c3_at 0xe190, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF1AD
c3_at 0xe192, 1, pop ebx ; VA=006AF1AF
c3_at 0xe193, 1, pop ebp ; VA=006AF1B0
c3_at 0xe194, 3, ret 0xc ; VA=006AF1B1
c3_at 0xe197, 1, push ebp ; VA=006AF1B4
c3_at 0xe198, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF1B5
c3_at 0xe19a, 1, push ebx ; VA=006AF1B7
c3_at 0xe19b, 1, push esi ; VA=006AF1B8
c3_at 0xe19c, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006AF1B9
c3_at 0xe19f, 5, call near 0x705944 ; VA=006AF1BC
c3_at 0xe1a4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF1C1
c3_at 0xe1a7, 5, call near 0x706090 ; VA=006AF1C4
c3_at 0xe1ac, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006AF1C9
c3_at 0xe1ae, 5, call near 0x705944 ; VA=006AF1CB
c3_at 0xe1b3, 3, mov edx, dword [byte ebp + 8] ; VA=006AF1D0
c3_at 0xe1b6, 5, call near 0x70631c ; VA=006AF1D3
c3_at 0xe1bb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF1D8
c3_at 0xe1bd, 2, je short 0x6af1e7 ; VA=006AF1DA
c3_at 0xe1bf, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006AF1DC
c3_at 0xe1c1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AF1DE
c3_at 0xe1c3, 5, call near 0x76857c ; VA=006AF1E0
c3_at 0xe1c8, 2, jmp short 0x6af1fa ; VA=006AF1E5
c3_at 0xe1ca, 5, call near 0x705944 ; VA=006AF1E7
c3_at 0xe1cf, 5, call near 0x705de0 ; VA=006AF1EC
c3_at 0xe1d4, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006AF1F1
c3_at 0xe1d6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AF1F3
c3_at 0xe1d8, 5, call near 0x7693ac ; VA=006AF1F5
c3_at 0xe1dd, 1, pop esi ; VA=006AF1FA
c3_at 0xe1de, 1, pop ebx ; VA=006AF1FB
c3_at 0xe1df, 1, pop ebp ; VA=006AF1FC
c3_at 0xe1e0, 3, ret 0xc ; VA=006AF1FD
c3_at 0xe1e3, 1, push ebp ; VA=006AF200
c3_at 0xe1e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF201
c3_at 0xe1e6, 5, call near 0x705944 ; VA=006AF203
c3_at 0xe1eb, 3, mov edx, dword [byte ebp + 8] ; VA=006AF208
c3_at 0xe1ee, 5, call near 0x70631c ; VA=006AF20B
c3_at 0xe1f3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF210
c3_at 0xe1f5, 2, je short 0x6af219 ; VA=006AF212
c3_at 0xe1f7, 5, call near 0x767fdc ; VA=006AF214
c3_at 0xe1fc, 1, pop ebp ; VA=006AF219
c3_at 0xe1fd, 3, ret 4 ; VA=006AF21A
opaque 0xe200, 0x2ae61d, 0x3
c3_at 0xe203, 1, push ebp ; VA=006AF220
c3_at 0xe204, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF221
c3_at 0xe206, 1, push ebx ; VA=006AF223
c3_at 0xe207, 1, push esi ; VA=006AF224
c3_at 0xe208, 3, mov esi, dword [byte ebp + 8] ; VA=006AF225
c3_at 0xe20b, 5, call near 0x705944 ; VA=006AF228
c3_at 0xe210, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF22D
c3_at 0xe213, 5, call near 0x70631c ; VA=006AF230
c3_at 0xe218, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF235
c3_at 0xe21a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF237
c3_at 0xe21c, 2, je short 0x6af247 ; VA=006AF239
c3_at 0xe21e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF23B
c3_at 0xe220, 3, mov edx, dword [byte ebx + 0x60] ; VA=006AF23D
c3_at 0xe223, 5, call near 0x405454 ; VA=006AF240
c3_at 0xe228, 2, jmp short 0x6af24e ; VA=006AF245
c3_at 0xe22a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF247
c3_at 0xe22c, 5, call near 0x405400 ; VA=006AF249
c3_at 0xe231, 1, pop esi ; VA=006AF24E
c3_at 0xe232, 1, pop ebx ; VA=006AF24F
c3_at 0xe233, 1, pop ebp ; VA=006AF250
c3_at 0xe234, 3, ret 8 ; VA=006AF251
c3_at 0xe237, 1, push ebp ; VA=006AF254
c3_at 0xe238, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF255
c3_at 0xe23a, 1, push ebx ; VA=006AF257
c3_at 0xe23b, 3, mov eax, dword [byte ebp + 0xc] ; VA=006AF258
c3_at 0xe23e, 5, call near 0x4058b0 ; VA=006AF25B
c3_at 0xe243, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF260
c3_at 0xe245, 1, push ebp ; VA=006AF262
c3_at 0xe246, 5, push strict dword 0x6af2a2 ; VA=006AF263
c3_at 0xe24b, 3, push dword fs:[eax] ; VA=006AF268
c3_at 0xe24e, 3, mov dword fs:[eax], esp ; VA=006AF26B
c3_at 0xe251, 5, call near 0x705944 ; VA=006AF26E
c3_at 0xe256, 3, mov edx, dword [byte ebp + 8] ; VA=006AF273
c3_at 0xe259, 5, call near 0x70631c ; VA=006AF276
c3_at 0xe25e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF27B
c3_at 0xe260, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF27D
c3_at 0xe262, 2, je short 0x6af28c ; VA=006AF27F
c3_at 0xe264, 3, lea eax, [byte ebx + 0x60] ; VA=006AF281
c3_at 0xe267, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF284
c3_at 0xe26a, 5, call near 0x405454 ; VA=006AF287
c3_at 0xe26f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF28C
c3_at 0xe271, 1, pop edx ; VA=006AF28E
c3_at 0xe272, 1, pop ecx ; VA=006AF28F
c3_at 0xe273, 1, pop ecx ; VA=006AF290
c3_at 0xe274, 3, mov dword fs:[eax], edx ; VA=006AF291
c3_at 0xe277, 5, push strict dword 0x6af2a9 ; VA=006AF294
c3_at 0xe27c, 3, lea eax, [byte ebp + 0xc] ; VA=006AF299
c3_at 0xe27f, 5, call near 0x405400 ; VA=006AF29C
c3_at 0xe284, 1, ret ; VA=006AF2A1
c3_at 0xe285, 5, jmp near 0x404d1c ; VA=006AF2A2
c3_at 0xe28a, 2, jmp short 0x6af299 ; VA=006AF2A7
c3_at 0xe28c, 1, pop ebx ; VA=006AF2A9
c3_at 0xe28d, 1, pop ebp ; VA=006AF2AA
c3_at 0xe28e, 3, ret 8 ; VA=006AF2AB
opaque 0xe291, 0x2ae6ae, 0x2
c3_at 0xe293, 1, push ebp ; VA=006AF2B0
c3_at 0xe294, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF2B1
c3_at 0xe296, 1, push ebx ; VA=006AF2B3
c3_at 0xe297, 1, push esi ; VA=006AF2B4
c3_at 0xe298, 1, push edi ; VA=006AF2B5
c3_at 0xe299, 3, mov edi, dword [byte ebp + 0x14] ; VA=006AF2B6
c3_at 0xe29c, 3, mov esi, dword [byte ebp + 0x10] ; VA=006AF2B9
c3_at 0xe29f, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006AF2BC
c3_at 0xe2a2, 5, call near 0x705944 ; VA=006AF2BF
c3_at 0xe2a7, 3, mov edx, dword [byte ebp + 8] ; VA=006AF2C4
c3_at 0xe2aa, 5, call near 0x70631c ; VA=006AF2C7
c3_at 0xe2af, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF2CC
c3_at 0xe2b1, 2, je short 0x6af2e9 ; VA=006AF2CE
c3_at 0xe2b3, 3, mov edx, dword [byte eax + 0x14] ; VA=006AF2D0
c3_at 0xe2b6, 2, mov dword [ebx], edx ; VA=006AF2D3
c3_at 0xe2b8, 3, mov edx, dword [byte eax + 0x18] ; VA=006AF2D5
c3_at 0xe2bb, 2, mov dword [esi], edx ; VA=006AF2D8
c3_at 0xe2bd, 3, mov edx, dword [byte eax + 0x1c] ; VA=006AF2DA
c3_at 0xe2c0, 2, mov dword [edi], edx ; VA=006AF2DD
c3_at 0xe2c2, 3, mov edx, dword [byte ebp + 0x18] ; VA=006AF2DF
c3_at 0xe2c5, 3, mov eax, dword [byte eax + 0x20] ; VA=006AF2E2
c3_at 0xe2c8, 2, mov dword [edx], eax ; VA=006AF2E5
c3_at 0xe2ca, 2, jmp short 0x6af2fc ; VA=006AF2E7
c3_at 0xe2cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF2E9
c3_at 0xe2ce, 2, mov dword [ebx], eax ; VA=006AF2EB
c3_at 0xe2d0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF2ED
c3_at 0xe2d2, 2, mov dword [esi], eax ; VA=006AF2EF
c3_at 0xe2d4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF2F1
c3_at 0xe2d6, 2, mov dword [edi], eax ; VA=006AF2F3
c3_at 0xe2d8, 3, mov eax, dword [byte ebp + 0x18] ; VA=006AF2F5
c3_at 0xe2db, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AF2F8
c3_at 0xe2dd, 2, mov dword [eax], edx ; VA=006AF2FA
c3_at 0xe2df, 1, pop edi ; VA=006AF2FC
c3_at 0xe2e0, 1, pop esi ; VA=006AF2FD
c3_at 0xe2e1, 1, pop ebx ; VA=006AF2FE
c3_at 0xe2e2, 1, pop ebp ; VA=006AF2FF
c3_at 0xe2e3, 3, ret 0x14 ; VA=006AF300
opaque 0xe2e6, 0x2ae703, 0x1
c3_at 0xe2e7, 1, push ebp ; VA=006AF304
c3_at 0xe2e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF305
c3_at 0xe2ea, 1, push ebx ; VA=006AF307
c3_at 0xe2eb, 5, call near 0x705944 ; VA=006AF308
c3_at 0xe2f0, 3, mov edx, dword [byte ebp + 8] ; VA=006AF30D
c3_at 0xe2f3, 5, call near 0x70631c ; VA=006AF310
c3_at 0xe2f8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF315
c3_at 0xe2fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF317
c3_at 0xe2fc, 2, je short 0x6af343 ; VA=006AF319
c3_at 0xe2fe, 3, push dword [byte ebp + 0xc] ; VA=006AF31B
c3_at 0xe301, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF31E
c3_at 0xe303, 5, call near 0x767e64 ; VA=006AF320
c3_at 0xe308, 3, push dword [byte ebp + 0x10] ; VA=006AF325
c3_at 0xe30b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF328
c3_at 0xe30d, 5, call near 0x767e84 ; VA=006AF32A
c3_at 0xe312, 3, push dword [byte ebp + 0x14] ; VA=006AF32F
c3_at 0xe315, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF332
c3_at 0xe317, 5, call near 0x767e24 ; VA=006AF334
c3_at 0xe31c, 3, push dword [byte ebp + 0x18] ; VA=006AF339
c3_at 0xe31f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF33C
c3_at 0xe321, 5, call near 0x767e44 ; VA=006AF33E
c3_at 0xe326, 1, pop ebx ; VA=006AF343
c3_at 0xe327, 1, pop ebp ; VA=006AF344
c3_at 0xe328, 3, ret 0x14 ; VA=006AF345
c3_at 0xe32b, 1, push ebp ; VA=006AF348
c3_at 0xe32c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF349
c3_at 0xe32e, 1, push ebx ; VA=006AF34B
c3_at 0xe32f, 5, call near 0x705944 ; VA=006AF34C
c3_at 0xe334, 3, mov edx, dword [byte ebp + 8] ; VA=006AF351
c3_at 0xe337, 5, call near 0x70631c ; VA=006AF354
c3_at 0xe33c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF359
c3_at 0xe33e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF35B
c3_at 0xe340, 2, je short 0x6af37a ; VA=006AF35D
c3_at 0xe342, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF35F
c3_at 0xe344, 5, call near 0x425a7c ; VA=006AF361
c3_at 0xe349, 1, push eax ; VA=006AF366
c3_at 0xe34a, 5, call near 0x705944 ; VA=006AF367
c3_at 0xe34f, 5, call near 0x705de0 ; VA=006AF36C
c3_at 0xe354, 3, mov eax, dword [byte eax + 0x34] ; VA=006AF371
c3_at 0xe357, 1, pop edx ; VA=006AF374
c3_at 0xe358, 5, call near 0x4260dc ; VA=006AF375
c3_at 0xe35d, 1, pop ebx ; VA=006AF37A
c3_at 0xe35e, 1, pop ebp ; VA=006AF37B
c3_at 0xe35f, 3, ret 4 ; VA=006AF37C
opaque 0xe362, 0x2ae77f, 0x1
c3_at 0xe363, 1, push ebp ; VA=006AF380
c3_at 0xe364, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF381
c3_at 0xe366, 5, call near 0x705944 ; VA=006AF383
c3_at 0xe36b, 5, call near 0x705de0 ; VA=006AF388
c3_at 0xe370, 3, mov eax, dword [byte eax + 0x34] ; VA=006AF38D
c3_at 0xe373, 3, mov edx, dword [byte ebp + 8] ; VA=006AF390
c3_at 0xe376, 5, call near 0x4260dc ; VA=006AF393
c3_at 0xe37b, 1, pop ebp ; VA=006AF398
c3_at 0xe37c, 3, ret 4 ; VA=006AF399
c3_at 0xe37f, 1, push ebp ; VA=006AF39C
c3_at 0xe380, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF39D
c3_at 0xe382, 5, call near 0x705944 ; VA=006AF39F
c3_at 0xe387, 5, call near 0x705de0 ; VA=006AF3A4
c3_at 0xe38c, 3, mov edx, dword [byte ebp + 8] ; VA=006AF3A9
c3_at 0xe38f, 5, call near 0x769188 ; VA=006AF3AC
c3_at 0xe394, 1, pop ebp ; VA=006AF3B1
c3_at 0xe395, 3, ret 4 ; VA=006AF3B2
opaque 0xe398, 0x2ae7b5, 0x3
c3_at 0xe39b, 1, push ebp ; VA=006AF3B8
c3_at 0xe39c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF3B9
c3_at 0xe39e, 5, call near 0x705944 ; VA=006AF3BB
c3_at 0xe3a3, 5, call near 0x705de0 ; VA=006AF3C0
c3_at 0xe3a8, 3, mov edx, dword [byte ebp + 8] ; VA=006AF3C5
c3_at 0xe3ab, 5, call near 0x7691d0 ; VA=006AF3C8
c3_at 0xe3b0, 1, pop ebp ; VA=006AF3CD
c3_at 0xe3b1, 3, ret 4 ; VA=006AF3CE
opaque 0xe3b4, 0x2ae7d1, 0x3
c3_at 0xe3b7, 1, push ebp ; VA=006AF3D4
c3_at 0xe3b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF3D5
c3_at 0xe3ba, 5, call near 0x705944 ; VA=006AF3D7
c3_at 0xe3bf, 5, call near 0x705de0 ; VA=006AF3DC
c3_at 0xe3c4, 3, mov edx, dword [byte ebp + 8] ; VA=006AF3E1
c3_at 0xe3c7, 5, call near 0x769228 ; VA=006AF3E4
c3_at 0xe3cc, 1, pop ebp ; VA=006AF3E9
c3_at 0xe3cd, 3, ret 4 ; VA=006AF3EA
opaque 0xe3d0, 0x2ae7ed, 0x3
c3_at 0xe3d3, 1, push ebp ; VA=006AF3F0
c3_at 0xe3d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF3F1
c3_at 0xe3d6, 5, call near 0x705944 ; VA=006AF3F3
c3_at 0xe3db, 5, call near 0x705de0 ; VA=006AF3F8
c3_at 0xe3e0, 3, mov edx, dword [byte ebp + 8] ; VA=006AF3FD
c3_at 0xe3e3, 5, call near 0x769284 ; VA=006AF400
c3_at 0xe3e8, 1, pop ebp ; VA=006AF405
c3_at 0xe3e9, 3, ret 4 ; VA=006AF406
opaque 0xe3ec, 0x2ae809, 0x3
c3_at 0xe3ef, 1, push ebp ; VA=006AF40C
c3_at 0xe3f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF40D
c3_at 0xe3f2, 5, call near 0x705944 ; VA=006AF40F
c3_at 0xe3f7, 3, mov edx, dword [byte ebp + 8] ; VA=006AF414
c3_at 0xe3fa, 5, call near 0x70631c ; VA=006AF417
c3_at 0xe3ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF41C
c3_at 0xe401, 2, je short 0x6af425 ; VA=006AF41E
c3_at 0xe403, 3, mov eax, dword [byte eax + 0x40] ; VA=006AF420
c3_at 0xe406, 2, jmp short 0x6af427 ; VA=006AF423
c3_at 0xe408, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF425
c3_at 0xe40a, 1, pop ebp ; VA=006AF427
c3_at 0xe40b, 3, ret 4 ; VA=006AF428
opaque 0xe40e, 0x2ae82b, 0x1
c3_at 0xe40f, 1, push ebp ; VA=006AF42C
c3_at 0xe410, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF42D
c3_at 0xe412, 5, call near 0x705944 ; VA=006AF42F
c3_at 0xe417, 5, call near 0x705de0 ; VA=006AF434
c3_at 0xe41c, 3, mov eax, dword [byte eax + 0x34] ; VA=006AF439
c3_at 0xe41f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF43C
c3_at 0xe422, 5, call near 0x768e04 ; VA=006AF43F
c3_at 0xe427, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF444
c3_at 0xe429, 2, je short 0x6af44d ; VA=006AF446
c3_at 0xe42b, 3, mov eax, dword [byte eax + 0x40] ; VA=006AF448
c3_at 0xe42e, 2, jmp short 0x6af44f ; VA=006AF44B
c3_at 0xe430, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF44D
c3_at 0xe432, 1, pop ebp ; VA=006AF44F
c3_at 0xe433, 3, ret 4 ; VA=006AF450
opaque 0xe436, 0x2ae853, 0x1
c3_at 0xe437, 1, push ebp ; VA=006AF454
c3_at 0xe438, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF455
c3_at 0xe43a, 5, call near 0x705944 ; VA=006AF457
c3_at 0xe43f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF45C
c3_at 0xe442, 5, call near 0x70631c ; VA=006AF45F
c3_at 0xe447, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF464
c3_at 0xe449, 2, je short 0x6af46d ; VA=006AF466
c3_at 0xe44b, 3, mov al, byte [byte eax + 0x44] ; VA=006AF468
c3_at 0xe44e, 2, jmp short 0x6af46f ; VA=006AF46B
c3_at 0xe450, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF46D
c3_at 0xe452, 1, pop ebp ; VA=006AF46F
c3_at 0xe453, 3, ret 4 ; VA=006AF470
opaque 0xe456, 0x2ae873, 0x1
c3_at 0xe457, 1, push ebp ; VA=006AF474
c3_at 0xe458, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF475
c3_at 0xe45a, 5, call near 0x705944 ; VA=006AF477
c3_at 0xe45f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF47C
c3_at 0xe462, 5, call near 0x70631c ; VA=006AF47F
c3_at 0xe467, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF484
c3_at 0xe469, 2, je short 0x6af48e ; VA=006AF486
c3_at 0xe46b, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF488
c3_at 0xe46e, 3, mov byte [byte eax + 0x44], dl ; VA=006AF48B
c3_at 0xe471, 1, pop ebp ; VA=006AF48E
c3_at 0xe472, 3, ret 8 ; VA=006AF48F
opaque 0xe475, 0x2ae892, 0x2
c3_at 0xe477, 1, push ebp ; VA=006AF494
c3_at 0xe478, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF495
c3_at 0xe47a, 1, push ebx ; VA=006AF497
c3_at 0xe47b, 1, push esi ; VA=006AF498
c3_at 0xe47c, 3, mov esi, dword [byte ebp + 8] ; VA=006AF499
c3_at 0xe47f, 5, call near 0x705944 ; VA=006AF49C
c3_at 0xe484, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF4A1
c3_at 0xe487, 5, call near 0x70631c ; VA=006AF4A4
c3_at 0xe48c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF4A9
c3_at 0xe48e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF4AB
c3_at 0xe490, 2, je short 0x6af4ba ; VA=006AF4AD
c3_at 0xe492, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006AF4AF
c3_at 0xe494, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF4B1
c3_at 0xe496, 5, call near 0x766d6c ; VA=006AF4B3
c3_at 0xe49b, 2, jmp short 0x6af4c1 ; VA=006AF4B8
c3_at 0xe49d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF4BA
c3_at 0xe49f, 5, call near 0x405400 ; VA=006AF4BC
c3_at 0xe4a4, 1, pop esi ; VA=006AF4C1
c3_at 0xe4a5, 1, pop ebx ; VA=006AF4C2
c3_at 0xe4a6, 1, pop ebp ; VA=006AF4C3
c3_at 0xe4a7, 3, ret 8 ; VA=006AF4C4
opaque 0xe4aa, 0x2ae8c7, 0x1
c3_at 0xe4ab, 1, push ebp ; VA=006AF4C8
c3_at 0xe4ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF4C9
c3_at 0xe4ae, 5, call near 0x705944 ; VA=006AF4CB
c3_at 0xe4b3, 3, mov edx, dword [byte ebp + 8] ; VA=006AF4D0
c3_at 0xe4b6, 5, call near 0x70631c ; VA=006AF4D3
c3_at 0xe4bb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF4D8
c3_at 0xe4bd, 2, je short 0x6af4e4 ; VA=006AF4DA
c3_at 0xe4bf, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF4DC
c3_at 0xe4c2, 5, call near 0x766d80 ; VA=006AF4DF
c3_at 0xe4c7, 1, pop ebp ; VA=006AF4E4
c3_at 0xe4c8, 3, ret 8 ; VA=006AF4E5
c3_at 0xe4cb, 1, push ebp ; VA=006AF4E8
c3_at 0xe4cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF4E9
c3_at 0xe4ce, 5, call near 0x705944 ; VA=006AF4EB
c3_at 0xe4d3, 3, mov edx, dword [byte ebp + 8] ; VA=006AF4F0
c3_at 0xe4d6, 5, call near 0x70631c ; VA=006AF4F3
c3_at 0xe4db, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF4F8
c3_at 0xe4dd, 2, je short 0x6af501 ; VA=006AF4FA
c3_at 0xe4df, 3, mov eax, dword [byte eax + 0x48] ; VA=006AF4FC
c3_at 0xe4e2, 2, jmp short 0x6af503 ; VA=006AF4FF
c3_at 0xe4e4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF501
c3_at 0xe4e6, 1, pop ebp ; VA=006AF503
c3_at 0xe4e7, 3, ret 4 ; VA=006AF504
opaque 0xe4ea, 0x2ae907, 0x1
c3_at 0xe4eb, 1, push ebp ; VA=006AF508
c3_at 0xe4ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF509
c3_at 0xe4ee, 5, call near 0x705944 ; VA=006AF50B
c3_at 0xe4f3, 3, mov edx, dword [byte ebp + 8] ; VA=006AF510
c3_at 0xe4f6, 5, call near 0x70631c ; VA=006AF513
c3_at 0xe4fb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF518
c3_at 0xe4fd, 2, je short 0x6af522 ; VA=006AF51A
c3_at 0xe4ff, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF51C
c3_at 0xe502, 3, mov dword [byte eax + 0x48], edx ; VA=006AF51F
c3_at 0xe505, 1, pop ebp ; VA=006AF522
c3_at 0xe506, 3, ret 8 ; VA=006AF523
opaque 0xe509, 0x2ae926, 0x2
c3_at 0xe50b, 1, push ebp ; VA=006AF528
c3_at 0xe50c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF529
c3_at 0xe50e, 5, call near 0x705944 ; VA=006AF52B
c3_at 0xe513, 3, mov edx, dword [byte ebp + 8] ; VA=006AF530
c3_at 0xe516, 5, call near 0x70631c ; VA=006AF533
c3_at 0xe51b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF538
c3_at 0xe51d, 2, je short 0x6af541 ; VA=006AF53A
c3_at 0xe51f, 3, mov eax, dword [byte eax + 0x50] ; VA=006AF53C
c3_at 0xe522, 2, jmp short 0x6af543 ; VA=006AF53F
c3_at 0xe524, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF541
c3_at 0xe526, 1, pop ebp ; VA=006AF543
c3_at 0xe527, 3, ret 4 ; VA=006AF544
opaque 0xe52a, 0x2ae947, 0x1
c3_at 0xe52b, 1, push ebp ; VA=006AF548
c3_at 0xe52c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF549
c3_at 0xe52e, 1, push ebx ; VA=006AF54B
c3_at 0xe52f, 5, call near 0x705944 ; VA=006AF54C
c3_at 0xe534, 3, mov edx, dword [byte ebp + 8] ; VA=006AF551
c3_at 0xe537, 5, call near 0x70631c ; VA=006AF554
c3_at 0xe53c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF559
c3_at 0xe53e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF55B
c3_at 0xe540, 2, je short 0x6af575 ; VA=006AF55D
c3_at 0xe542, 5, call near 0x705944 ; VA=006AF55F
c3_at 0xe547, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF564
c3_at 0xe54a, 5, call near 0x706180 ; VA=006AF567
c3_at 0xe54f, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006AF56C
c3_at 0xe551, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AF56E
c3_at 0xe553, 5, call near 0x766dc8 ; VA=006AF570
c3_at 0xe558, 1, pop ebx ; VA=006AF575
c3_at 0xe559, 1, pop ebp ; VA=006AF576
c3_at 0xe55a, 3, ret 8 ; VA=006AF577
opaque 0xe55d, 0x2ae97a, 0x2
c3_at 0xe55f, 1, push ebp ; VA=006AF57C
c3_at 0xe560, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF57D
c3_at 0xe562, 5, call near 0x705944 ; VA=006AF57F
c3_at 0xe567, 3, mov edx, dword [byte ebp + 8] ; VA=006AF584
c3_at 0xe56a, 5, call near 0x70631c ; VA=006AF587
c3_at 0xe56f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF58C
c3_at 0xe571, 2, je short 0x6af596 ; VA=006AF58E
c3_at 0xe573, 4, movzx eax, byte [byte eax + 0x6d] ; VA=006AF590
c3_at 0xe577, 2, jmp short 0x6af598 ; VA=006AF594
c3_at 0xe579, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF596
c3_at 0xe57b, 1, pop ebp ; VA=006AF598
c3_at 0xe57c, 3, ret 4 ; VA=006AF599
c3_at 0xe57f, 1, push ebp ; VA=006AF59C
c3_at 0xe580, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF59D
c3_at 0xe582, 5, call near 0x705944 ; VA=006AF59F
c3_at 0xe587, 3, mov edx, dword [byte ebp + 8] ; VA=006AF5A4
c3_at 0xe58a, 5, call near 0x70631c ; VA=006AF5A7
c3_at 0xe58f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF5AC
c3_at 0xe591, 2, je short 0x6af5b6 ; VA=006AF5AE
c3_at 0xe593, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF5B0
c3_at 0xe596, 3, mov byte [byte eax + 0x6d], dl ; VA=006AF5B3
c3_at 0xe599, 1, pop ebp ; VA=006AF5B6
c3_at 0xe59a, 3, ret 8 ; VA=006AF5B7
opaque 0xe59d, 0x2ae9ba, 0x2
c3_at 0xe59f, 1, push ebp ; VA=006AF5BC
c3_at 0xe5a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF5BD
c3_at 0xe5a2, 1, push ebx ; VA=006AF5BF
c3_at 0xe5a3, 1, push esi ; VA=006AF5C0
c3_at 0xe5a4, 3, mov esi, dword [byte ebp + 8] ; VA=006AF5C1
c3_at 0xe5a7, 5, call near 0x705944 ; VA=006AF5C4
c3_at 0xe5ac, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF5C9
c3_at 0xe5af, 5, call near 0x70631c ; VA=006AF5CC
c3_at 0xe5b4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF5D1
c3_at 0xe5b6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF5D3
c3_at 0xe5b8, 2, je short 0x6af5e3 ; VA=006AF5D5
c3_at 0xe5ba, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF5D7
c3_at 0xe5bc, 3, mov edx, dword [byte ebx + 0x58] ; VA=006AF5D9
c3_at 0xe5bf, 5, call near 0x405454 ; VA=006AF5DC
c3_at 0xe5c4, 2, jmp short 0x6af5ea ; VA=006AF5E1
c3_at 0xe5c6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF5E3
c3_at 0xe5c8, 5, call near 0x405400 ; VA=006AF5E5
c3_at 0xe5cd, 1, pop esi ; VA=006AF5EA
c3_at 0xe5ce, 1, pop ebx ; VA=006AF5EB
c3_at 0xe5cf, 1, pop ebp ; VA=006AF5EC
c3_at 0xe5d0, 3, ret 8 ; VA=006AF5ED
c3_at 0xe5d3, 1, push ebp ; VA=006AF5F0
c3_at 0xe5d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF5F1
c3_at 0xe5d6, 5, call near 0x705944 ; VA=006AF5F3
c3_at 0xe5db, 3, mov edx, dword [byte ebp + 8] ; VA=006AF5F8
c3_at 0xe5de, 5, call near 0x70631c ; VA=006AF5FB
c3_at 0xe5e3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF600
c3_at 0xe5e5, 2, je short 0x6af60c ; VA=006AF602
c3_at 0xe5e7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF604
c3_at 0xe5ea, 5, call near 0x767dbc ; VA=006AF607
c3_at 0xe5ef, 1, pop ebp ; VA=006AF60C
c3_at 0xe5f0, 3, ret 8 ; VA=006AF60D
c3_at 0xe5f3, 1, push ebp ; VA=006AF610
c3_at 0xe5f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF611
c3_at 0xe5f6, 1, push ebx ; VA=006AF613
c3_at 0xe5f7, 1, push esi ; VA=006AF614
c3_at 0xe5f8, 3, mov esi, dword [byte ebp + 8] ; VA=006AF615
c3_at 0xe5fb, 5, call near 0x705944 ; VA=006AF618
c3_at 0xe600, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF61D
c3_at 0xe603, 5, call near 0x70631c ; VA=006AF620
c3_at 0xe608, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF625
c3_at 0xe60a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF627
c3_at 0xe60c, 2, je short 0x6af637 ; VA=006AF629
c3_at 0xe60e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF62B
c3_at 0xe610, 3, mov edx, dword [byte ebx + 0x5c] ; VA=006AF62D
c3_at 0xe613, 5, call near 0x405454 ; VA=006AF630
c3_at 0xe618, 2, jmp short 0x6af63e ; VA=006AF635
c3_at 0xe61a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF637
c3_at 0xe61c, 5, call near 0x405400 ; VA=006AF639
c3_at 0xe621, 1, pop esi ; VA=006AF63E
c3_at 0xe622, 1, pop ebx ; VA=006AF63F
c3_at 0xe623, 1, pop ebp ; VA=006AF640
c3_at 0xe624, 3, ret 8 ; VA=006AF641
c3_at 0xe627, 1, push ebp ; VA=006AF644
c3_at 0xe628, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF645
c3_at 0xe62a, 5, call near 0x705944 ; VA=006AF647
c3_at 0xe62f, 3, mov edx, dword [byte ebp + 8] ; VA=006AF64C
c3_at 0xe632, 5, call near 0x70631c ; VA=006AF64F
c3_at 0xe637, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF654
c3_at 0xe639, 2, je short 0x6af660 ; VA=006AF656
c3_at 0xe63b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF658
c3_at 0xe63e, 5, call near 0x767df0 ; VA=006AF65B
c3_at 0xe643, 1, pop ebp ; VA=006AF660
c3_at 0xe644, 3, ret 8 ; VA=006AF661
c3_at 0xe647, 1, push ebp ; VA=006AF664
c3_at 0xe648, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF665
c3_at 0xe64a, 1, push ebx ; VA=006AF667
c3_at 0xe64b, 1, push esi ; VA=006AF668
c3_at 0xe64c, 3, mov esi, dword [byte ebp + 8] ; VA=006AF669
c3_at 0xe64f, 5, call near 0x705944 ; VA=006AF66C
c3_at 0xe654, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF671
c3_at 0xe657, 5, call near 0x70631c ; VA=006AF674
c3_at 0xe65c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF679
c3_at 0xe65e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF67B
c3_at 0xe660, 2, je short 0x6af68b ; VA=006AF67D
c3_at 0xe662, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF67F
c3_at 0xe664, 3, mov edx, dword [byte ebx + 0x60] ; VA=006AF681
c3_at 0xe667, 5, call near 0x405454 ; VA=006AF684
c3_at 0xe66c, 2, jmp short 0x6af692 ; VA=006AF689
c3_at 0xe66e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006AF68B
c3_at 0xe670, 5, call near 0x405400 ; VA=006AF68D
c3_at 0xe675, 1, pop esi ; VA=006AF692
c3_at 0xe676, 1, pop ebx ; VA=006AF693
c3_at 0xe677, 1, pop ebp ; VA=006AF694
c3_at 0xe678, 3, ret 8 ; VA=006AF695
c3_at 0xe67b, 1, push ebp ; VA=006AF698
c3_at 0xe67c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF699
c3_at 0xe67e, 1, push ebx ; VA=006AF69B
c3_at 0xe67f, 5, call near 0x705944 ; VA=006AF69C
c3_at 0xe684, 3, mov edx, dword [byte ebp + 8] ; VA=006AF6A1
c3_at 0xe687, 5, call near 0x70631c ; VA=006AF6A4
c3_at 0xe68c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AF6A9
c3_at 0xe68e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006AF6AB
c3_at 0xe690, 2, je short 0x6af6ba ; VA=006AF6AD
c3_at 0xe692, 3, lea eax, [byte ebx + 0x60] ; VA=006AF6AF
c3_at 0xe695, 3, mov edx, dword [byte ebp + 0xc] ; VA=006AF6B2
c3_at 0xe698, 5, call near 0x405454 ; VA=006AF6B5
c3_at 0xe69d, 1, pop ebx ; VA=006AF6BA
c3_at 0xe69e, 1, pop ebp ; VA=006AF6BB
c3_at 0xe69f, 3, ret 8 ; VA=006AF6BC
opaque 0xe6a2, 0x2aeabf, 0x1
c3_at 0xe6a3, 1, push ebp ; VA=006AF6C0
c3_at 0xe6a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF6C1
c3_at 0xe6a6, 5, call near 0x705944 ; VA=006AF6C3
c3_at 0xe6ab, 3, mov edx, dword [byte ebp + 8] ; VA=006AF6C8
c3_at 0xe6ae, 5, call near 0x70631c ; VA=006AF6CB
c3_at 0xe6b3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF6D0
c3_at 0xe6b5, 2, je short 0x6af6d9 ; VA=006AF6D2
c3_at 0xe6b7, 3, mov al, byte [byte eax + 0x6c] ; VA=006AF6D4
c3_at 0xe6ba, 2, jmp short 0x6af6db ; VA=006AF6D7
c3_at 0xe6bc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF6D9
c3_at 0xe6be, 1, pop ebp ; VA=006AF6DB
c3_at 0xe6bf, 3, ret 4 ; VA=006AF6DC
opaque 0xe6c2, 0x2aeadf, 0x1
c3_at 0xe6c3, 1, push ebp ; VA=006AF6E0
c3_at 0xe6c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF6E1
c3_at 0xe6c6, 5, call near 0x705944 ; VA=006AF6E3
c3_at 0xe6cb, 3, mov edx, dword [byte ebp + 8] ; VA=006AF6E8
c3_at 0xe6ce, 5, call near 0x70631c ; VA=006AF6EB
c3_at 0xe6d3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF6F0
c3_at 0xe6d5, 2, je short 0x6af6fa ; VA=006AF6F2
c3_at 0xe6d7, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF6F4
c3_at 0xe6da, 3, mov byte [byte eax + 0x6c], dl ; VA=006AF6F7
c3_at 0xe6dd, 1, pop ebp ; VA=006AF6FA
c3_at 0xe6de, 3, ret 8 ; VA=006AF6FB
opaque 0xe6e1, 0x2aeafe, 0x2
c3_at 0xe6e3, 1, push ebp ; VA=006AF700
c3_at 0xe6e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF701
c3_at 0xe6e6, 5, call near 0x705944 ; VA=006AF703
c3_at 0xe6eb, 3, mov edx, dword [byte ebp + 8] ; VA=006AF708
c3_at 0xe6ee, 5, call near 0x70631c ; VA=006AF70B
c3_at 0xe6f3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF710
c3_at 0xe6f5, 2, je short 0x6af719 ; VA=006AF712
c3_at 0xe6f7, 3, mov al, byte [byte eax + 0x6e] ; VA=006AF714
c3_at 0xe6fa, 2, jmp short 0x6af71b ; VA=006AF717
c3_at 0xe6fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF719
c3_at 0xe6fe, 1, pop ebp ; VA=006AF71B
c3_at 0xe6ff, 3, ret 4 ; VA=006AF71C
opaque 0xe702, 0x2aeb1f, 0x1
c3_at 0xe703, 1, push ebp ; VA=006AF720
c3_at 0xe704, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF721
c3_at 0xe706, 5, call near 0x705944 ; VA=006AF723
c3_at 0xe70b, 3, mov edx, dword [byte ebp + 8] ; VA=006AF728
c3_at 0xe70e, 5, call near 0x70631c ; VA=006AF72B
c3_at 0xe713, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF730
c3_at 0xe715, 2, je short 0x6af73a ; VA=006AF732
c3_at 0xe717, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF734
c3_at 0xe71a, 3, mov byte [byte eax + 0x6e], dl ; VA=006AF737
c3_at 0xe71d, 1, pop ebp ; VA=006AF73A
c3_at 0xe71e, 3, ret 8 ; VA=006AF73B
opaque 0xe721, 0x2aeb3e, 0x2
c3_at 0xe723, 1, push ebp ; VA=006AF740
c3_at 0xe724, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF741
c3_at 0xe726, 5, call near 0x705944 ; VA=006AF743
c3_at 0xe72b, 3, mov edx, dword [byte ebp + 8] ; VA=006AF748
c3_at 0xe72e, 5, call near 0x70631c ; VA=006AF74B
c3_at 0xe733, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF750
c3_at 0xe735, 2, je short 0x6af759 ; VA=006AF752
c3_at 0xe737, 3, mov al, byte [byte eax + 0x6f] ; VA=006AF754
c3_at 0xe73a, 2, jmp short 0x6af75b ; VA=006AF757
c3_at 0xe73c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF759
c3_at 0xe73e, 1, pop ebp ; VA=006AF75B
c3_at 0xe73f, 3, ret 4 ; VA=006AF75C
opaque 0xe742, 0x2aeb5f, 0x1
c3_at 0xe743, 1, push ebp ; VA=006AF760
c3_at 0xe744, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF761
c3_at 0xe746, 5, call near 0x705944 ; VA=006AF763
c3_at 0xe74b, 3, mov edx, dword [byte ebp + 8] ; VA=006AF768
c3_at 0xe74e, 5, call near 0x70631c ; VA=006AF76B
c3_at 0xe753, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF770
c3_at 0xe755, 2, je short 0x6af77a ; VA=006AF772
c3_at 0xe757, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF774
c3_at 0xe75a, 3, mov byte [byte eax + 0x6f], dl ; VA=006AF777
c3_at 0xe75d, 1, pop ebp ; VA=006AF77A
c3_at 0xe75e, 3, ret 8 ; VA=006AF77B
opaque 0xe761, 0x2aeb7e, 0x2
c3_at 0xe763, 1, push ebp ; VA=006AF780
c3_at 0xe764, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF781
c3_at 0xe766, 5, call near 0x705944 ; VA=006AF783
c3_at 0xe76b, 3, mov edx, dword [byte ebp + 8] ; VA=006AF788
c3_at 0xe76e, 5, call near 0x70631c ; VA=006AF78B
c3_at 0xe773, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF790
c3_at 0xe775, 2, je short 0x6af799 ; VA=006AF792
c3_at 0xe777, 3, mov al, byte [byte eax + 0x70] ; VA=006AF794
c3_at 0xe77a, 2, jmp short 0x6af79b ; VA=006AF797
c3_at 0xe77c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF799
c3_at 0xe77e, 1, pop ebp ; VA=006AF79B
c3_at 0xe77f, 3, ret 4 ; VA=006AF79C
opaque 0xe782, 0x2aeb9f, 0x1
c3_at 0xe783, 1, push ebp ; VA=006AF7A0
c3_at 0xe784, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF7A1
c3_at 0xe786, 5, call near 0x705944 ; VA=006AF7A3
c3_at 0xe78b, 3, mov edx, dword [byte ebp + 8] ; VA=006AF7A8
c3_at 0xe78e, 5, call near 0x70631c ; VA=006AF7AB
c3_at 0xe793, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF7B0
c3_at 0xe795, 2, je short 0x6af7ba ; VA=006AF7B2
c3_at 0xe797, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF7B4
c3_at 0xe79a, 3, mov byte [byte eax + 0x70], dl ; VA=006AF7B7
c3_at 0xe79d, 1, pop ebp ; VA=006AF7BA
c3_at 0xe79e, 3, ret 8 ; VA=006AF7BB
opaque 0xe7a1, 0x2aebbe, 0x2
c3_at 0xe7a3, 1, push ebp ; VA=006AF7C0
c3_at 0xe7a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF7C1
c3_at 0xe7a6, 5, call near 0x705944 ; VA=006AF7C3
c3_at 0xe7ab, 3, mov edx, dword [byte ebp + 8] ; VA=006AF7C8
c3_at 0xe7ae, 5, call near 0x70631c ; VA=006AF7CB
c3_at 0xe7b3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF7D0
c3_at 0xe7b5, 2, je short 0x6af7d9 ; VA=006AF7D2
c3_at 0xe7b7, 3, mov al, byte [byte eax + 0x71] ; VA=006AF7D4
c3_at 0xe7ba, 2, jmp short 0x6af7db ; VA=006AF7D7
c3_at 0xe7bc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF7D9
c3_at 0xe7be, 1, pop ebp ; VA=006AF7DB
c3_at 0xe7bf, 3, ret 4 ; VA=006AF7DC
opaque 0xe7c2, 0x2aebdf, 0x1
c3_at 0xe7c3, 1, push ebp ; VA=006AF7E0
c3_at 0xe7c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF7E1
c3_at 0xe7c6, 5, call near 0x705944 ; VA=006AF7E3
c3_at 0xe7cb, 3, mov edx, dword [byte ebp + 8] ; VA=006AF7E8
c3_at 0xe7ce, 5, call near 0x70631c ; VA=006AF7EB
c3_at 0xe7d3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF7F0
c3_at 0xe7d5, 2, je short 0x6af7fa ; VA=006AF7F2
c3_at 0xe7d7, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF7F4
c3_at 0xe7da, 3, mov byte [byte eax + 0x71], dl ; VA=006AF7F7
c3_at 0xe7dd, 1, pop ebp ; VA=006AF7FA
c3_at 0xe7de, 3, ret 8 ; VA=006AF7FB
opaque 0xe7e1, 0x2aebfe, 0x2
c3_at 0xe7e3, 1, push ebp ; VA=006AF800
c3_at 0xe7e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF801
c3_at 0xe7e6, 5, call near 0x705944 ; VA=006AF803
c3_at 0xe7eb, 3, mov edx, dword [byte ebp + 8] ; VA=006AF808
c3_at 0xe7ee, 5, call near 0x70631c ; VA=006AF80B
c3_at 0xe7f3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF810
c3_at 0xe7f5, 2, je short 0x6af819 ; VA=006AF812
c3_at 0xe7f7, 3, mov al, byte [byte eax + 0x72] ; VA=006AF814
c3_at 0xe7fa, 2, jmp short 0x6af81b ; VA=006AF817
c3_at 0xe7fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF819
c3_at 0xe7fe, 1, pop ebp ; VA=006AF81B
c3_at 0xe7ff, 3, ret 4 ; VA=006AF81C
opaque 0xe802, 0x2aec1f, 0x1
c3_at 0xe803, 1, push ebp ; VA=006AF820
c3_at 0xe804, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF821
c3_at 0xe806, 5, call near 0x705944 ; VA=006AF823
c3_at 0xe80b, 3, mov edx, dword [byte ebp + 8] ; VA=006AF828
c3_at 0xe80e, 5, call near 0x70631c ; VA=006AF82B
c3_at 0xe813, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006AF830
c3_at 0xe815, 2, je short 0x6af83a ; VA=006AF832
c3_at 0xe817, 3, mov dl, byte [byte ebp + 0xc] ; VA=006AF834
c3_at 0xe81a, 3, mov byte [byte eax + 0x72], dl ; VA=006AF837
c3_at 0xe81d, 1, pop ebp ; VA=006AF83A
c3_at 0xe81e, 3, ret 8 ; VA=006AF83B
opaque 0xe821, 0x2aec3e, 0x2
c3_at 0xe823, 1, push ebp ; VA=006AF840
c3_at 0xe824, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF841
c3_at 0xe826, 3, push dword [byte ebp + 8] ; VA=006AF843
c3_at 0xe829, 5, call near 0x705944 ; VA=006AF846
c3_at 0xe82e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF84B
c3_at 0xe831, 5, call near 0x7101f8 ; VA=006AF84E
c3_at 0xe836, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF853
c3_at 0xe83c, 5, call near 0x7790bc ; VA=006AF859
c3_at 0xe841, 1, pop ebp ; VA=006AF85E
c3_at 0xe842, 3, ret 4 ; VA=006AF85F
opaque 0xe845, 0x2aec62, 0x2
c3_at 0xe847, 1, push ecx ; VA=006AF864
c3_at 0xe848, 5, call near 0x705944 ; VA=006AF865
c3_at 0xe84d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF86A
c3_at 0xe850, 5, call near 0x7101f8 ; VA=006AF86D
c3_at 0xe855, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF872
c3_at 0xe85b, 6, mov eax, dword [dword eax + 0x11c] ; VA=006AF878
c3_at 0xe861, 3, mov dword [esp], eax ; VA=006AF87E
c3_at 0xe864, 3, fld dword [esp] ; VA=006AF881
c3_at 0xe867, 1, pop edx ; VA=006AF884
c3_at 0xe868, 1, ret ; VA=006AF885
opaque 0xe869, 0x2aec86, 0x2
c3_at 0xe86b, 5, call near 0x705944 ; VA=006AF888
c3_at 0xe870, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF88D
c3_at 0xe873, 5, call near 0x7101f8 ; VA=006AF890
c3_at 0xe878, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF895
c3_at 0xe87e, 5, call near 0x77b6e4 ; VA=006AF89B
c3_at 0xe883, 5, call near 0x705944 ; VA=006AF8A0
c3_at 0xe888, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF8A5
c3_at 0xe88b, 5, call near 0x7101f8 ; VA=006AF8A8
c3_at 0xe890, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF8AD
c3_at 0xe896, 5, call near 0x77aa2c ; VA=006AF8B3
c3_at 0xe89b, 1, ret ; VA=006AF8B8
opaque 0xe89c, 0x2aecb9, 0x3
c3_at 0xe89f, 5, call near 0x705944 ; VA=006AF8BC
c3_at 0xe8a4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF8C1
c3_at 0xe8a7, 5, call near 0x7101f8 ; VA=006AF8C4
c3_at 0xe8ac, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF8C9
c3_at 0xe8b2, 5, call near 0x7893c8 ; VA=006AF8CF
c3_at 0xe8b7, 1, ret ; VA=006AF8D4
opaque 0xe8b8, 0x2aecd5, 0x3
c3_at 0xe8bb, 1, push ebp ; VA=006AF8D8
c3_at 0xe8bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF8D9
c3_at 0xe8be, 5, call near 0x705944 ; VA=006AF8DB
c3_at 0xe8c3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF8E0
c3_at 0xe8c6, 5, call near 0x7101f8 ; VA=006AF8E3
c3_at 0xe8cb, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF8E8
c3_at 0xe8d1, 3, mov dl, byte [byte ebp + 8] ; VA=006AF8EE
c3_at 0xe8d4, 5, call near 0x7790e4 ; VA=006AF8F1
c3_at 0xe8d9, 1, pop ebp ; VA=006AF8F6
c3_at 0xe8da, 3, ret 4 ; VA=006AF8F7
opaque 0xe8dd, 0x2aecfa, 0x2
c3_at 0xe8df, 5, call near 0x705944 ; VA=006AF8FC
c3_at 0xe8e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF901
c3_at 0xe8e7, 5, call near 0x7101f8 ; VA=006AF904
c3_at 0xe8ec, 6, mov eax, dword [dword eax + 0xe8] ; VA=006AF909
c3_at 0xe8f2, 6, mov al, byte [dword eax + 0x15c] ; VA=006AF90F
c3_at 0xe8f8, 1, ret ; VA=006AF915
opaque 0xe8f9, 0x2aed16, 0x2
c3_at 0xe8fb, 1, push ebp ; VA=006AF918
c3_at 0xe8fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF919
c3_at 0xe8fe, 5, call near 0x705944 ; VA=006AF91B
c3_at 0xe903, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF920
c3_at 0xe906, 5, call near 0x7101f0 ; VA=006AF923
c3_at 0xe90b, 6, mov eax, dword [dword eax + 0x148] ; VA=006AF928
c3_at 0xe911, 3, mov eax, dword [byte eax + 0x68] ; VA=006AF92E
c3_at 0xe914, 3, mov edx, dword [byte ebp + 8] ; VA=006AF931
c3_at 0xe917, 5, call near 0x5d61b0 ; VA=006AF934
c3_at 0xe91c, 1, pop ebp ; VA=006AF939
c3_at 0xe91d, 3, ret 4 ; VA=006AF93A
opaque 0xe920, 0x2aed3d, 0x3
c3_at 0xe923, 5, call near 0x705944 ; VA=006AF940
c3_at 0xe928, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF945
c3_at 0xe92b, 5, call near 0x7101f0 ; VA=006AF948
c3_at 0xe930, 6, mov eax, dword [dword eax + 0x148] ; VA=006AF94D
c3_at 0xe936, 3, mov eax, dword [byte eax + 0x68] ; VA=006AF953
c3_at 0xe939, 3, mov eax, dword [byte eax + 8] ; VA=006AF956
c3_at 0xe93c, 1, ret ; VA=006AF959
opaque 0xe93d, 0x2aed5a, 0x2
c3_at 0xe93f, 1, push ebp ; VA=006AF95C
c3_at 0xe940, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF95D
c3_at 0xe942, 5, call near 0x705944 ; VA=006AF95F
c3_at 0xe947, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF964
c3_at 0xe94a, 5, call near 0x7101f0 ; VA=006AF967
c3_at 0xe94f, 6, mov eax, dword [dword eax + 0x148] ; VA=006AF96C
c3_at 0xe955, 3, mov eax, dword [byte eax + 0x68] ; VA=006AF972
c3_at 0xe958, 3, mov edx, dword [byte ebp + 8] ; VA=006AF975
c3_at 0xe95b, 5, call near 0x5d61b0 ; VA=006AF978
c3_at 0xe960, 1, pop ebp ; VA=006AF97D
c3_at 0xe961, 3, ret 4 ; VA=006AF97E
opaque 0xe964, 0x2aed81, 0x3
c3_at 0xe967, 5, call near 0x705944 ; VA=006AF984
c3_at 0xe96c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF989
c3_at 0xe96f, 5, call near 0x7101f0 ; VA=006AF98C
c3_at 0xe974, 6, mov eax, dword [dword eax + 0x148] ; VA=006AF991
c3_at 0xe97a, 3, mov eax, dword [byte eax + 0x68] ; VA=006AF997
c3_at 0xe97d, 3, mov eax, dword [byte eax + 8] ; VA=006AF99A
c3_at 0xe980, 1, ret ; VA=006AF99D
opaque 0xe981, 0x2aed9e, 0x2
c3_at 0xe983, 1, push ebp ; VA=006AF9A0
c3_at 0xe984, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF9A1
c3_at 0xe986, 5, call near 0x872ce4 ; VA=006AF9A3
c3_at 0xe98b, 3, mov dl, byte [byte ebp + 8] ; VA=006AF9A8
c3_at 0xe98e, 3, mov byte [byte eax + 0x1c], dl ; VA=006AF9AB
c3_at 0xe991, 1, pop ebp ; VA=006AF9AE
c3_at 0xe992, 3, ret 4 ; VA=006AF9AF
opaque 0xe995, 0x2aedb2, 0x2
c3_at 0xe997, 5, call near 0x872ce4 ; VA=006AF9B4
c3_at 0xe99c, 3, mov al, byte [byte eax + 0x1c] ; VA=006AF9B9
c3_at 0xe99f, 1, ret ; VA=006AF9BC
opaque 0xe9a0, 0x2aedbd, 0x3
c3_at 0xe9a3, 1, push ebp ; VA=006AF9C0
c3_at 0xe9a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AF9C1
c3_at 0xe9a6, 1, push ecx ; VA=006AF9C3
c3_at 0xe9a7, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006AF9C4
c3_at 0xe9a9, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AF9C6
c3_at 0xe9ab, 3, mov eax, dword [byte ebp + 8] ; VA=006AF9C8
c3_at 0xe9ae, 5, call near 0x4c32fc ; VA=006AF9CB
c3_at 0xe9b3, 3, mov dword [byte ebp - 4], eax ; VA=006AF9D0
c3_at 0xe9b6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF9D3
c3_at 0xe9b8, 1, push ebp ; VA=006AF9D5
c3_at 0xe9b9, 5, push strict dword 0x6afa0f ; VA=006AF9D6
c3_at 0xe9be, 3, push dword fs:[eax] ; VA=006AF9DB
c3_at 0xe9c1, 3, mov dword fs:[eax], esp ; VA=006AF9DE
c3_at 0xe9c4, 5, call near 0x705944 ; VA=006AF9E1
c3_at 0xe9c9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AF9E6
c3_at 0xe9cc, 5, call near 0x710270 ; VA=006AF9E9
c3_at 0xe9d1, 3, mov cl, byte [byte ebp + 0xc] ; VA=006AF9EE
c3_at 0xe9d4, 3, mov edx, dword [byte ebp - 4] ; VA=006AF9F1
c3_at 0xe9d7, 5, call near 0x7aa8ac ; VA=006AF9F4
c3_at 0xe9dc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AF9F9
c3_at 0xe9de, 1, pop edx ; VA=006AF9FB
c3_at 0xe9df, 1, pop ecx ; VA=006AF9FC
c3_at 0xe9e0, 1, pop ecx ; VA=006AF9FD
c3_at 0xe9e1, 3, mov dword fs:[eax], edx ; VA=006AF9FE
c3_at 0xe9e4, 5, push strict dword 0x6afa16 ; VA=006AFA01
c3_at 0xe9e9, 3, mov eax, dword [byte ebp - 4] ; VA=006AFA06
c3_at 0xe9ec, 5, call near 0x404574 ; VA=006AFA09
c3_at 0xe9f1, 1, ret ; VA=006AFA0E
c3_at 0xe9f2, 5, jmp near 0x404d1c ; VA=006AFA0F
c3_at 0xe9f7, 2, jmp short 0x6afa06 ; VA=006AFA14
c3_at 0xe9f9, 1, pop ecx ; VA=006AFA16
c3_at 0xe9fa, 1, pop ebp ; VA=006AFA17
c3_at 0xe9fb, 3, ret 8 ; VA=006AFA18
opaque 0xe9fe, 0x2aee1b, 0x1
c3_at 0xe9ff, 1, push ebp ; VA=006AFA1C
c3_at 0xea00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFA1D
c3_at 0xea02, 1, push ecx ; VA=006AFA1F
c3_at 0xea03, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006AFA20
c3_at 0xea05, 4, mov dx, strict word 0xffff ; VA=006AFA22
c3_at 0xea09, 3, mov eax, dword [byte ebp + 8] ; VA=006AFA26
c3_at 0xea0c, 5, call near 0x4c32fc ; VA=006AFA29
c3_at 0xea11, 3, mov dword [byte ebp - 4], eax ; VA=006AFA2E
c3_at 0xea14, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFA31
c3_at 0xea16, 1, push ebp ; VA=006AFA33
c3_at 0xea17, 5, push strict dword 0x6afa6a ; VA=006AFA34
c3_at 0xea1c, 3, push dword fs:[eax] ; VA=006AFA39
c3_at 0xea1f, 3, mov dword fs:[eax], esp ; VA=006AFA3C
c3_at 0xea22, 5, call near 0x705944 ; VA=006AFA3F
c3_at 0xea27, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFA44
c3_at 0xea2a, 5, call near 0x710270 ; VA=006AFA47
c3_at 0xea2f, 3, mov edx, dword [byte ebp - 4] ; VA=006AFA4C
c3_at 0xea32, 5, call near 0x7aa644 ; VA=006AFA4F
c3_at 0xea37, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFA54
c3_at 0xea39, 1, pop edx ; VA=006AFA56
c3_at 0xea3a, 1, pop ecx ; VA=006AFA57
c3_at 0xea3b, 1, pop ecx ; VA=006AFA58
c3_at 0xea3c, 3, mov dword fs:[eax], edx ; VA=006AFA59
c3_at 0xea3f, 5, push strict dword 0x6afa71 ; VA=006AFA5C
c3_at 0xea44, 3, mov eax, dword [byte ebp - 4] ; VA=006AFA61
c3_at 0xea47, 5, call near 0x404574 ; VA=006AFA64
c3_at 0xea4c, 1, ret ; VA=006AFA69
c3_at 0xea4d, 5, jmp near 0x404d1c ; VA=006AFA6A
c3_at 0xea52, 2, jmp short 0x6afa61 ; VA=006AFA6F
c3_at 0xea54, 1, pop ecx ; VA=006AFA71
c3_at 0xea55, 1, pop ebp ; VA=006AFA72
c3_at 0xea56, 3, ret 4 ; VA=006AFA73
opaque 0xea59, 0x2aee76, 0x2
c3_at 0xea5b, 1, push ebp ; VA=006AFA78
c3_at 0xea5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFA79
c3_at 0xea5e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFA7B
c3_at 0xea60, 1, push ebp ; VA=006AFA7D
c3_at 0xea61, 5, push strict dword 0x6afaaf ; VA=006AFA7E
c3_at 0xea66, 3, push dword fs:[eax] ; VA=006AFA83
c3_at 0xea69, 3, mov dword fs:[eax], esp ; VA=006AFA86
c3_at 0xea6c, 5, call near 0x705944 ; VA=006AFA89
c3_at 0xea71, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFA8E
c3_at 0xea74, 5, call near 0x710270 ; VA=006AFA91
c3_at 0xea79, 3, mov cl, byte [byte ebp + 0xc] ; VA=006AFA96
c3_at 0xea7c, 3, mov edx, dword [byte ebp + 8] ; VA=006AFA99
c3_at 0xea7f, 5, call near 0x7aa9d0 ; VA=006AFA9C
c3_at 0xea84, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFAA1
c3_at 0xea86, 1, pop edx ; VA=006AFAA3
c3_at 0xea87, 1, pop ecx ; VA=006AFAA4
c3_at 0xea88, 1, pop ecx ; VA=006AFAA5
c3_at 0xea89, 3, mov dword fs:[eax], edx ; VA=006AFAA6
c3_at 0xea8c, 5, push strict dword 0x6afab6 ; VA=006AFAA9
c3_at 0xea91, 1, ret ; VA=006AFAAE
c3_at 0xea92, 5, jmp near 0x404d1c ; VA=006AFAAF
c3_at 0xea97, 2, jmp short 0x6afaae ; VA=006AFAB4
c3_at 0xea99, 1, pop ebp ; VA=006AFAB6
c3_at 0xea9a, 3, ret 8 ; VA=006AFAB7
opaque 0xea9d, 0x2aeeba, 0x2
c3_at 0xea9f, 1, push ebp ; VA=006AFABC
c3_at 0xeaa0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFABD
c3_at 0xeaa2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFABF
c3_at 0xeaa4, 1, push ebp ; VA=006AFAC1
c3_at 0xeaa5, 5, push strict dword 0x6afaf0 ; VA=006AFAC2
c3_at 0xeaaa, 3, push dword fs:[eax] ; VA=006AFAC7
c3_at 0xeaad, 3, mov dword fs:[eax], esp ; VA=006AFACA
c3_at 0xeab0, 5, call near 0x705944 ; VA=006AFACD
c3_at 0xeab5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFAD2
c3_at 0xeab8, 5, call near 0x710270 ; VA=006AFAD5
c3_at 0xeabd, 3, mov edx, dword [byte ebp + 8] ; VA=006AFADA
c3_at 0xeac0, 5, call near 0x7aa988 ; VA=006AFADD
c3_at 0xeac5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFAE2
c3_at 0xeac7, 1, pop edx ; VA=006AFAE4
c3_at 0xeac8, 1, pop ecx ; VA=006AFAE5
c3_at 0xeac9, 1, pop ecx ; VA=006AFAE6
c3_at 0xeaca, 3, mov dword fs:[eax], edx ; VA=006AFAE7
c3_at 0xeacd, 5, push strict dword 0x6afaf7 ; VA=006AFAEA
c3_at 0xead2, 1, ret ; VA=006AFAEF
c3_at 0xead3, 5, jmp near 0x404d1c ; VA=006AFAF0
c3_at 0xead8, 2, jmp short 0x6afaef ; VA=006AFAF5
c3_at 0xeada, 1, pop ebp ; VA=006AFAF7
c3_at 0xeadb, 3, ret 4 ; VA=006AFAF8
opaque 0xeade, 0x2aeefb, 0x1
c3_at 0xeadf, 5, call near 0x705944 ; VA=006AFAFC
c3_at 0xeae4, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFB01
c3_at 0xeae8, 2, je short 0x6afb1b ; VA=006AFB05
c3_at 0xeaea, 5, call near 0x705944 ; VA=006AFB07
c3_at 0xeaef, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFB0C
c3_at 0xeaf2, 5, call near 0x7101f0 ; VA=006AFB0F
c3_at 0xeaf7, 6, mov al, byte [dword eax + 0x160] ; VA=006AFB14
c3_at 0xeafd, 1, ret ; VA=006AFB1A
c3_at 0xeafe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFB1B
c3_at 0xeb00, 1, ret ; VA=006AFB1D
opaque 0xeb01, 0x2aef1e, 0x2
c3_at 0xeb03, 1, push ebp ; VA=006AFB20
c3_at 0xeb04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFB21
c3_at 0xeb06, 5, call near 0x705944 ; VA=006AFB23
c3_at 0xeb0b, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFB28
c3_at 0xeb0f, 2, je short 0x6afb44 ; VA=006AFB2C
c3_at 0xeb11, 5, call near 0x705944 ; VA=006AFB2E
c3_at 0xeb16, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFB33
c3_at 0xeb19, 5, call near 0x7101f0 ; VA=006AFB36
c3_at 0xeb1e, 3, mov dl, byte [byte ebp + 8] ; VA=006AFB3B
c3_at 0xeb21, 6, mov byte [dword eax + 0x160], dl ; VA=006AFB3E
c3_at 0xeb27, 1, pop ebp ; VA=006AFB44
c3_at 0xeb28, 3, ret 4 ; VA=006AFB45
c3_at 0xeb2b, 5, call near 0x705944 ; VA=006AFB48
c3_at 0xeb30, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFB4D
c3_at 0xeb34, 2, je short 0x6afb67 ; VA=006AFB51
c3_at 0xeb36, 5, call near 0x705944 ; VA=006AFB53
c3_at 0xeb3b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFB58
c3_at 0xeb3e, 5, call near 0x7101f0 ; VA=006AFB5B
c3_at 0xeb43, 6, mov al, byte [dword eax + 0x161] ; VA=006AFB60
c3_at 0xeb49, 1, ret ; VA=006AFB66
c3_at 0xeb4a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFB67
c3_at 0xeb4c, 1, ret ; VA=006AFB69
opaque 0xeb4d, 0x2aef6a, 0x2
c3_at 0xeb4f, 1, push ebp ; VA=006AFB6C
c3_at 0xeb50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFB6D
c3_at 0xeb52, 5, call near 0x705944 ; VA=006AFB6F
c3_at 0xeb57, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFB74
c3_at 0xeb5b, 2, je short 0x6afb90 ; VA=006AFB78
c3_at 0xeb5d, 5, call near 0x705944 ; VA=006AFB7A
c3_at 0xeb62, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFB7F
c3_at 0xeb65, 5, call near 0x7101f0 ; VA=006AFB82
c3_at 0xeb6a, 3, mov dl, byte [byte ebp + 8] ; VA=006AFB87
c3_at 0xeb6d, 6, mov byte [dword eax + 0x161], dl ; VA=006AFB8A
c3_at 0xeb73, 1, pop ebp ; VA=006AFB90
c3_at 0xeb74, 3, ret 4 ; VA=006AFB91
c3_at 0xeb77, 5, call near 0x705944 ; VA=006AFB94
c3_at 0xeb7c, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFB99
c3_at 0xeb80, 2, je short 0x6afbb3 ; VA=006AFB9D
c3_at 0xeb82, 5, call near 0x705944 ; VA=006AFB9F
c3_at 0xeb87, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFBA4
c3_at 0xeb8a, 5, call near 0x7101f0 ; VA=006AFBA7
c3_at 0xeb8f, 6, mov al, byte [dword eax + 0x162] ; VA=006AFBAC
c3_at 0xeb95, 1, ret ; VA=006AFBB2
c3_at 0xeb96, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFBB3
c3_at 0xeb98, 1, ret ; VA=006AFBB5
opaque 0xeb99, 0x2aefb6, 0x2
c3_at 0xeb9b, 1, push ebp ; VA=006AFBB8
c3_at 0xeb9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFBB9
c3_at 0xeb9e, 5, call near 0x705944 ; VA=006AFBBB
c3_at 0xeba3, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFBC0
c3_at 0xeba7, 2, je short 0x6afbdc ; VA=006AFBC4
c3_at 0xeba9, 5, call near 0x705944 ; VA=006AFBC6
c3_at 0xebae, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFBCB
c3_at 0xebb1, 5, call near 0x7101f0 ; VA=006AFBCE
c3_at 0xebb6, 3, mov dl, byte [byte ebp + 8] ; VA=006AFBD3
c3_at 0xebb9, 6, mov byte [dword eax + 0x162], dl ; VA=006AFBD6
c3_at 0xebbf, 1, pop ebp ; VA=006AFBDC
c3_at 0xebc0, 3, ret 4 ; VA=006AFBDD
c3_at 0xebc3, 1, push ebp ; VA=006AFBE0
c3_at 0xebc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFBE1
c3_at 0xebc6, 1, push ebx ; VA=006AFBE3
c3_at 0xebc7, 5, call near 0x705944 ; VA=006AFBE4
c3_at 0xebcc, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFBE9
c3_at 0xebd0, 2, je short 0x6afc4f ; VA=006AFBED
c3_at 0xebd2, 5, call near 0x705944 ; VA=006AFBEF
c3_at 0xebd7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFBF4
c3_at 0xebda, 3, mov eax, dword [byte eax + 0x54] ; VA=006AFBF7
c3_at 0xebdd, 5, call near 0x57d3a0 ; VA=006AFBFA
c3_at 0xebe2, 3, and eax, strict byte 0x7f ; VA=006AFBFF
c3_at 0xebe5, 1, push eax ; VA=006AFC02
c3_at 0xebe6, 5, mov eax, dword [dword 0x8fc2a4] ; VA=006AFC03
c3_at 0xebeb, 3, mov ecx, dword [byte ebp + 8] ; VA=006AFC08
c3_at 0xebee, 5, mov edx, strict dword 5 ; VA=006AFC0B
c3_at 0xebf3, 5, call near 0x895358 ; VA=006AFC10
c3_at 0xebf8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006AFC15
c3_at 0xebfa, 5, call near 0x705944 ; VA=006AFC17
c3_at 0xebff, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFC1C
c3_at 0xec02, 3, mov eax, dword [byte eax + 0x54] ; VA=006AFC1F
c3_at 0xec05, 5, call near 0x57d3a0 ; VA=006AFC22
c3_at 0xec0a, 2, db 0x3a,0xd8 ; VA=006AFC27 OPAQUE-INSTRUCTION: NASM selects another encoding; original bytes retained explicitly
c3_at 0xec0c, 2, je short 0x6afc4f ; VA=006AFC29
c3_at 0xec0e, 5, call near 0x705944 ; VA=006AFC2B
c3_at 0xec13, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFC30
c3_at 0xec16, 3, mov eax, dword [byte eax + 0x54] ; VA=006AFC33
c3_at 0xec19, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006AFC36
c3_at 0xec1b, 5, call near 0x57d328 ; VA=006AFC38
c3_at 0xec20, 5, call near 0x705944 ; VA=006AFC3D
c3_at 0xec25, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFC42
c3_at 0xec28, 3, mov eax, dword [byte eax + 0x50] ; VA=006AFC45
c3_at 0xec2b, 2, mov dl, strict byte 1 ; VA=006AFC48
c3_at 0xec2d, 5, call near 0x754088 ; VA=006AFC4A
c3_at 0xec32, 1, pop ebx ; VA=006AFC4F
c3_at 0xec33, 1, pop ebp ; VA=006AFC50
c3_at 0xec34, 3, ret 4 ; VA=006AFC51
c3_at 0xec37, 1, push ebp ; VA=006AFC54
c3_at 0xec38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFC55
c3_at 0xec3a, 5, call near 0x705944 ; VA=006AFC57
c3_at 0xec3f, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFC5C
c3_at 0xec43, 2, je short 0x6afc85 ; VA=006AFC60
c3_at 0xec45, 2, push strict byte 0 ; VA=006AFC62
c3_at 0xec47, 5, mov eax, dword [dword 0x8fbbdc] ; VA=006AFC64
c3_at 0xec4c, 3, mov ecx, dword [byte ebp + 8] ; VA=006AFC69
c3_at 0xec4f, 5, mov edx, strict dword 5 ; VA=006AFC6C
c3_at 0xec54, 5, call near 0x895358 ; VA=006AFC71
c3_at 0xec59, 1, push eax ; VA=006AFC76
c3_at 0xec5a, 5, call near 0x705944 ; VA=006AFC77
c3_at 0xec5f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFC7C
c3_at 0xec62, 1, pop edx ; VA=006AFC7F
c3_at 0xec63, 5, call near 0x717968 ; VA=006AFC80
c3_at 0xec68, 1, pop ebp ; VA=006AFC85
c3_at 0xec69, 3, ret 4 ; VA=006AFC86
opaque 0xec6c, 0x2af089, 0x3
c3_at 0xec6f, 1, push ebp ; VA=006AFC8C
c3_at 0xec70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFC8D
c3_at 0xec72, 1, push ebx ; VA=006AFC8F
c3_at 0xec73, 3, mov ebx, dword [byte ebp + 8] ; VA=006AFC90
c3_at 0xec76, 5, call near 0x705944 ; VA=006AFC93
c3_at 0xec7b, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFC98
c3_at 0xec7f, 2, je short 0x6afcc3 ; VA=006AFC9C
c3_at 0xec81, 5, call near 0x705944 ; VA=006AFC9E
c3_at 0xec86, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFCA3
c3_at 0xec89, 3, mov eax, dword [byte eax + 0x54] ; VA=006AFCA6
c3_at 0xec8c, 5, call near 0x57d3a0 ; VA=006AFCA9
c3_at 0xec91, 3, and eax, strict byte 0x7f ; VA=006AFCAE
c3_at 0xec94, 6, mov edx, dword [dword 0x8fc2a4] ; VA=006AFCB1
c3_at 0xec9a, 3, mov edx, dword [edx + eax*4] ; VA=006AFCB7
c3_at 0xec9d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AFCBA
c3_at 0xec9f, 5, call near 0x405454 ; VA=006AFCBC
c3_at 0xeca4, 2, jmp short 0x6afcd2 ; VA=006AFCC1
c3_at 0xeca6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AFCC3
c3_at 0xeca8, 6, mov edx, dword [dword 0x8fc2a4] ; VA=006AFCC5
c3_at 0xecae, 2, mov edx, dword [edx] ; VA=006AFCCB
c3_at 0xecb0, 5, call near 0x405454 ; VA=006AFCCD
c3_at 0xecb5, 1, pop ebx ; VA=006AFCD2
c3_at 0xecb6, 1, pop ebp ; VA=006AFCD3
c3_at 0xecb7, 3, ret 4 ; VA=006AFCD4
opaque 0xecba, 0x2af0d7, 0x1
c3_at 0xecbb, 1, push ebp ; VA=006AFCD8
c3_at 0xecbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFCD9
c3_at 0xecbe, 1, push ebx ; VA=006AFCDB
c3_at 0xecbf, 3, mov ebx, dword [byte ebp + 8] ; VA=006AFCDC
c3_at 0xecc2, 5, call near 0x705944 ; VA=006AFCDF
c3_at 0xecc7, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFCE4
c3_at 0xeccb, 2, je short 0x6afd0c ; VA=006AFCE8
c3_at 0xeccd, 5, call near 0x705944 ; VA=006AFCEA
c3_at 0xecd2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFCEF
c3_at 0xecd5, 5, call near 0x717998 ; VA=006AFCF2
c3_at 0xecda, 3, and eax, strict byte 0x7f ; VA=006AFCF7
c3_at 0xecdd, 6, mov edx, dword [dword 0x8fbbdc] ; VA=006AFCFA
c3_at 0xece3, 3, mov edx, dword [edx + eax*4] ; VA=006AFD00
c3_at 0xece6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AFD03
c3_at 0xece8, 5, call near 0x405454 ; VA=006AFD05
c3_at 0xeced, 2, jmp short 0x6afd1b ; VA=006AFD0A
c3_at 0xecef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AFD0C
c3_at 0xecf1, 6, mov edx, dword [dword 0x8fbbdc] ; VA=006AFD0E
c3_at 0xecf7, 2, mov edx, dword [edx] ; VA=006AFD14
c3_at 0xecf9, 5, call near 0x405454 ; VA=006AFD16
c3_at 0xecfe, 1, pop ebx ; VA=006AFD1B
c3_at 0xecff, 1, pop ebp ; VA=006AFD1C
c3_at 0xed00, 3, ret 4 ; VA=006AFD1D
c3_at 0xed03, 1, push ebp ; VA=006AFD20
c3_at 0xed04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFD21
c3_at 0xed06, 5, call near 0x705944 ; VA=006AFD23
c3_at 0xed0b, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFD28
c3_at 0xed0f, 2, je short 0x6afd54 ; VA=006AFD2C
c3_at 0xed11, 2, push strict byte 1 ; VA=006AFD2E
c3_at 0xed13, 5, mov eax, dword [dword 0x8fc400] ; VA=006AFD30
c3_at 0xed18, 3, mov ecx, dword [byte ebp + 8] ; VA=006AFD35
c3_at 0xed1b, 5, mov edx, strict dword 1 ; VA=006AFD38
c3_at 0xed20, 5, call near 0x895358 ; VA=006AFD3D
c3_at 0xed25, 1, push eax ; VA=006AFD42
c3_at 0xed26, 5, call near 0x705944 ; VA=006AFD43
c3_at 0xed2b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFD48
c3_at 0xed2e, 3, mov eax, dword [byte eax + 0x54] ; VA=006AFD4B
c3_at 0xed31, 1, pop edx ; VA=006AFD4E
c3_at 0xed32, 5, call near 0x57c9f4 ; VA=006AFD4F
c3_at 0xed37, 1, pop ebp ; VA=006AFD54
c3_at 0xed38, 3, ret 4 ; VA=006AFD55
c3_at 0xed3b, 1, push ebp ; VA=006AFD58
c3_at 0xed3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFD59
c3_at 0xed3e, 1, push ebx ; VA=006AFD5B
c3_at 0xed3f, 3, mov ebx, dword [byte ebp + 8] ; VA=006AFD5C
c3_at 0xed42, 5, call near 0x705944 ; VA=006AFD5F
c3_at 0xed47, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFD64
c3_at 0xed4b, 2, je short 0x6afd8f ; VA=006AFD68
c3_at 0xed4d, 5, call near 0x705944 ; VA=006AFD6A
c3_at 0xed52, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFD6F
c3_at 0xed55, 3, mov eax, dword [byte eax + 0x54] ; VA=006AFD72
c3_at 0xed58, 5, call near 0x57c9ec ; VA=006AFD75
c3_at 0xed5d, 3, and eax, strict byte 0x7f ; VA=006AFD7A
c3_at 0xed60, 6, mov edx, dword [dword 0x8fc400] ; VA=006AFD7D
c3_at 0xed66, 3, mov edx, dword [edx + eax*4] ; VA=006AFD83
c3_at 0xed69, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AFD86
c3_at 0xed6b, 5, call near 0x405454 ; VA=006AFD88
c3_at 0xed70, 2, jmp short 0x6afd9f ; VA=006AFD8D
c3_at 0xed72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006AFD8F
c3_at 0xed74, 6, mov edx, dword [dword 0x8fc400] ; VA=006AFD91
c3_at 0xed7a, 3, mov edx, dword [byte edx + 4] ; VA=006AFD97
c3_at 0xed7d, 5, call near 0x405454 ; VA=006AFD9A
c3_at 0xed82, 1, pop ebx ; VA=006AFD9F
c3_at 0xed83, 1, pop ebp ; VA=006AFDA0
c3_at 0xed84, 3, ret 4 ; VA=006AFDA1
c3_at 0xed87, 1, push ebp ; VA=006AFDA4
c3_at 0xed88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFDA5
c3_at 0xed8a, 1, push ecx ; VA=006AFDA7
c3_at 0xed8b, 3, push dword [byte ebp + 8] ; VA=006AFDA8
c3_at 0xed8e, 3, push dword [byte ebp + 0xc] ; VA=006AFDAB
c3_at 0xed91, 5, call near 0x705944 ; VA=006AFDAE
c3_at 0xed96, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFDB3
c3_at 0xed99, 3, lea edx, [byte ebp - 4] ; VA=006AFDB6
c3_at 0xed9c, 5, call near 0x7175f0 ; VA=006AFDB9
c3_at 0xeda1, 3, fld dword [byte ebp - 4] ; VA=006AFDBE
c3_at 0xeda4, 1, pop ecx ; VA=006AFDC1
c3_at 0xeda5, 1, pop ebp ; VA=006AFDC2
c3_at 0xeda6, 3, ret 8 ; VA=006AFDC3
opaque 0xeda9, 0x2af1c6, 0x2
c3_at 0xedab, 1, push ebp ; VA=006AFDC8
c3_at 0xedac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFDC9
c3_at 0xedae, 3, add esp, strict byte -0x40 ; VA=006AFDCB
c3_at 0xedb1, 1, push ebx ; VA=006AFDCE
c3_at 0xedb2, 1, push esi ; VA=006AFDCF
c3_at 0xedb3, 1, push edi ; VA=006AFDD0
c3_at 0xedb4, 3, mov esi, dword [byte ebp + 0x24] ; VA=006AFDD1
c3_at 0xedb7, 3, mov ebx, dword [byte ebp + 0x20] ; VA=006AFDD4
c3_at 0xedba, 3, push dword [byte ebp + 8] ; VA=006AFDD7
c3_at 0xedbd, 3, push dword [byte ebp + 0xc] ; VA=006AFDDA
c3_at 0xedc0, 3, fld dword [byte ebp + 0x10] ; VA=006AFDDD
c3_at 0xedc3, 2, fchs ; VA=006AFDE0
c3_at 0xedc5, 3, add esp, strict byte -4 ; VA=006AFDE2
c3_at 0xedc8, 3, fstp dword [esp] ; VA=006AFDE5
c3_at 0xedcb, 1, wait ; VA=006AFDE8
c3_at 0xedcc, 2, push strict byte 0 ; VA=006AFDE9
c3_at 0xedce, 3, lea eax, [byte ebp - 0x10] ; VA=006AFDEB
c3_at 0xedd1, 5, call near 0x4a21e8 ; VA=006AFDEE
c3_at 0xedd6, 3, push dword [byte ebp + 0x14] ; VA=006AFDF3
c3_at 0xedd9, 3, push dword [byte ebp + 0x18] ; VA=006AFDF6
c3_at 0xeddc, 3, fld dword [byte ebp + 0x1c] ; VA=006AFDF9
c3_at 0xeddf, 2, fchs ; VA=006AFDFC
c3_at 0xede1, 3, add esp, strict byte -4 ; VA=006AFDFE
c3_at 0xede4, 3, fstp dword [esp] ; VA=006AFE01
c3_at 0xede7, 1, wait ; VA=006AFE04
c3_at 0xede8, 2, push strict byte 0 ; VA=006AFE05
c3_at 0xedea, 3, lea eax, [byte ebp - 0x20] ; VA=006AFE07
c3_at 0xeded, 5, call near 0x4a21e8 ; VA=006AFE0A
c3_at 0xedf2, 3, lea ecx, [byte ebp - 0x30] ; VA=006AFE0F
c3_at 0xedf5, 3, lea edx, [byte ebp - 0x10] ; VA=006AFE12
c3_at 0xedf8, 3, lea eax, [byte ebp - 0x20] ; VA=006AFE15
c3_at 0xedfb, 5, call near 0x4a257c ; VA=006AFE18
c3_at 0xee00, 3, lea eax, [byte ebp - 0x30] ; VA=006AFE1D
c3_at 0xee03, 5, call near 0x4a3224 ; VA=006AFE20
c3_at 0xee08, 6, fcomp dword [dword 0x6afe7c] ; VA=006AFE25
c3_at 0xee0e, 2, fnstsw ax ; VA=006AFE2B
c3_at 0xee10, 1, sahf ; VA=006AFE2D
c3_at 0xee11, 2, jbe short 0x6afe62 ; VA=006AFE2E
c3_at 0xee13, 3, lea eax, [byte ebp - 0x40] ; VA=006AFE30
c3_at 0xee16, 1, push eax ; VA=006AFE33
c3_at 0xee17, 2, push strict byte 0 ; VA=006AFE34
c3_at 0xee19, 5, call near 0x705944 ; VA=006AFE36
c3_at 0xee1e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFE3B
c3_at 0xee21, 5, call near 0x7101f8 ; VA=006AFE3E
c3_at 0xee26, 3, lea ecx, [byte ebp - 0x30] ; VA=006AFE43
c3_at 0xee29, 3, lea edx, [byte ebp - 0x10] ; VA=006AFE46
c3_at 0xee2c, 2, mov edi, dword [eax] ; VA=006AFE49
c3_at 0xee2e, 3, call dword [byte edi + 0x64] ; VA=006AFE4B
c3_at 0xee31, 3, mov edx, dword [byte ebp - 0x40] ; VA=006AFE4E
c3_at 0xee34, 2, mov dword [ebx], edx ; VA=006AFE51
c3_at 0xee36, 3, mov edx, dword [byte ebp - 0x3c] ; VA=006AFE53
c3_at 0xee39, 2, mov dword [esi], edx ; VA=006AFE56
c3_at 0xee3b, 3, mov edx, dword [byte ebp + 0x28] ; VA=006AFE58
c3_at 0xee3e, 3, mov ecx, dword [byte ebp - 0x38] ; VA=006AFE5B
c3_at 0xee41, 2, mov dword [edx], ecx ; VA=006AFE5E
c3_at 0xee43, 2, jmp short 0x6afe73 ; VA=006AFE60
c3_at 0xee45, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFE62
c3_at 0xee47, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AFE64
c3_at 0xee49, 2, mov dword [ebx], edx ; VA=006AFE66
c3_at 0xee4b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006AFE68
c3_at 0xee4d, 2, mov dword [esi], edx ; VA=006AFE6A
c3_at 0xee4f, 3, mov edx, dword [byte ebp + 0x28] ; VA=006AFE6C
c3_at 0xee52, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006AFE6F
c3_at 0xee54, 2, mov dword [edx], ecx ; VA=006AFE71
c3_at 0xee56, 1, pop edi ; VA=006AFE73
c3_at 0xee57, 1, pop esi ; VA=006AFE74
c3_at 0xee58, 1, pop ebx ; VA=006AFE75
c3_at 0xee59, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006AFE76
c3_at 0xee5b, 1, pop ebp ; VA=006AFE78
c3_at 0xee5c, 3, ret 0x24 ; VA=006AFE79
opaque 0xee5f, 0x2af27c, 0x4
c3_at 0xee63, 1, push ebp ; VA=006AFE80
c3_at 0xee64, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFE81
c3_at 0xee66, 1, push ecx ; VA=006AFE83
c3_at 0xee67, 1, push ebx ; VA=006AFE84
c3_at 0xee68, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006AFE85
c3_at 0xee6b, 7, mov dword [byte ebp - 4], strict dword 0xff7fc99e ; VA=006AFE88
c3_at 0xee72, 3, push dword [byte ebp + 8] ; VA=006AFE8F
c3_at 0xee75, 3, push dword [byte ebp - 4] ; VA=006AFE92
c3_at 0xee78, 3, push dword [byte ebp + 0xc] ; VA=006AFE95
c3_at 0xee7b, 2, push strict byte 0 ; VA=006AFE98
c3_at 0xee7d, 5, call near 0x705944 ; VA=006AFE9A
c3_at 0xee82, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFE9F
c3_at 0xee85, 5, call near 0x7101f8 ; VA=006AFEA2
c3_at 0xee8a, 5, call near 0x811f68 ; VA=006AFEA7
c3_at 0xee8f, 2, fstp dword [ebx] ; VA=006AFEAC
c3_at 0xee91, 1, wait ; VA=006AFEAE
c3_at 0xee92, 2, fld dword [ebx] ; VA=006AFEAF
c3_at 0xee94, 3, fcomp dword [byte ebp - 4] ; VA=006AFEB1
c3_at 0xee97, 2, fnstsw ax ; VA=006AFEB4
c3_at 0xee99, 1, sahf ; VA=006AFEB6
c3_at 0xee9a, 2, jbe short 0x6afebd ; VA=006AFEB7
c3_at 0xee9c, 2, mov al, strict byte 1 ; VA=006AFEB9
c3_at 0xee9e, 2, jmp short 0x6afec3 ; VA=006AFEBB
c3_at 0xeea0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFEBD
c3_at 0xeea2, 2, mov dword [ebx], eax ; VA=006AFEBF
c3_at 0xeea4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFEC1
c3_at 0xeea6, 1, pop ebx ; VA=006AFEC3
c3_at 0xeea7, 1, pop ecx ; VA=006AFEC4
c3_at 0xeea8, 1, pop ebp ; VA=006AFEC5
c3_at 0xeea9, 3, ret 0xc ; VA=006AFEC6
opaque 0xeeac, 0x2af2c9, 0x3
    dd 0x6afecc+4 ; tkDynArray..4@006afecc.self
    db 17 ; tkDynArray..4@006afecc.kind
    db 2, ".4" ; tkDynArray..4@006afecc.name
    dd 4 ; tkDynArray..4@006afecc.element_size
    dd 0 ; tkDynArray..4@006afecc.element_type
    dd 3 ; tkDynArray..4@006afecc.variant_type
    dd 0x401084 ; tkDynArray..4@006afecc.element_type2
    db 15, "XDScriptProject" ; tkDynArray..4@006afecc.unit
c3_at 0xeed7, 1, push ebp ; VA=006AFEF4
c3_at 0xeed8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006AFEF5
c3_at 0xeeda, 3, add esp, strict byte -0x3c ; VA=006AFEF7
c3_at 0xeedd, 1, push ebx ; VA=006AFEFA
c3_at 0xeede, 1, push esi ; VA=006AFEFB
c3_at 0xeedf, 1, push edi ; VA=006AFEFC
c3_at 0xeee0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFEFD
c3_at 0xeee2, 3, mov dword [byte ebp - 0x10], eax ; VA=006AFEFF
c3_at 0xeee5, 3, mov edi, dword [byte ebp + 0x10] ; VA=006AFF02
c3_at 0xeee8, 3, mov esi, dword [byte ebp + 0xc] ; VA=006AFF05
c3_at 0xeeeb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006AFF08
c3_at 0xeeed, 1, push ebp ; VA=006AFF0A
c3_at 0xeeee, 5, push strict dword 0x6b0258 ; VA=006AFF0B
c3_at 0xeef3, 3, push dword fs:[eax] ; VA=006AFF10
c3_at 0xeef6, 3, mov dword fs:[eax], esp ; VA=006AFF13
c3_at 0xeef9, 5, call near 0x705944 ; VA=006AFF16
c3_at 0xeefe, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006AFF1B
c3_at 0xef02, 6, je near 0x6b0234 ; VA=006AFF1F
c3_at 0xef08, 3, mov dword [byte ebp - 0x1c], esi ; VA=006AFF25
c3_at 0xef0b, 3, fild dword [byte ebp - 0x1c] ; VA=006AFF28
c3_at 0xef0e, 3, add esp, strict byte -4 ; VA=006AFF2B
c3_at 0xef11, 3, fstp dword [esp] ; VA=006AFF2E
c3_at 0xef14, 1, wait ; VA=006AFF31
c3_at 0xef15, 5, call near 0x705944 ; VA=006AFF32
c3_at 0xef1a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFF37
c3_at 0xef1d, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AFF3A
c3_at 0xef20, 3, mov eax, dword [byte eax + 8] ; VA=006AFF3D
c3_at 0xef23, 2, neg eax ; VA=006AFF40
c3_at 0xef25, 2, sar eax, 1 ; VA=006AFF42
c3_at 0xef27, 2, jns short 0x6aff49 ; VA=006AFF44
c3_at 0xef29, 3, adc eax, strict byte 0 ; VA=006AFF46
c3_at 0xef2c, 3, mov dword [byte ebp - 0x20], eax ; VA=006AFF49
c3_at 0xef2f, 3, fild dword [byte ebp - 0x20] ; VA=006AFF4C
c3_at 0xef32, 3, add esp, strict byte -4 ; VA=006AFF4F
c3_at 0xef35, 3, fstp dword [esp] ; VA=006AFF52
c3_at 0xef38, 1, wait ; VA=006AFF55
c3_at 0xef39, 5, call near 0x705944 ; VA=006AFF56
c3_at 0xef3e, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFF5B
c3_at 0xef41, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AFF5E
c3_at 0xef44, 3, mov eax, dword [byte eax + 8] ; VA=006AFF61
c3_at 0xef47, 2, sar eax, 1 ; VA=006AFF64
c3_at 0xef49, 2, jns short 0x6aff6b ; VA=006AFF66
c3_at 0xef4b, 3, adc eax, strict byte 0 ; VA=006AFF68
c3_at 0xef4e, 3, mov dword [byte ebp - 0x24], eax ; VA=006AFF6B
c3_at 0xef51, 3, fild dword [byte ebp - 0x24] ; VA=006AFF6E
c3_at 0xef54, 3, add esp, strict byte -4 ; VA=006AFF71
c3_at 0xef57, 3, fstp dword [esp] ; VA=006AFF74
c3_at 0xef5a, 1, wait ; VA=006AFF77
c3_at 0xef5b, 5, call near 0x4a6b30 ; VA=006AFF78
c3_at 0xef60, 2, c3rr 0x84, al, al ; test al, al ; VA=006AFF7D
c3_at 0xef62, 2, je short 0x6affdd ; VA=006AFF7F
c3_at 0xef64, 3, mov dword [byte ebp - 0x1c], edi ; VA=006AFF81
c3_at 0xef67, 3, fild dword [byte ebp - 0x1c] ; VA=006AFF84
c3_at 0xef6a, 3, add esp, strict byte -4 ; VA=006AFF87
c3_at 0xef6d, 3, fstp dword [esp] ; VA=006AFF8A
c3_at 0xef70, 1, wait ; VA=006AFF8D
c3_at 0xef71, 5, call near 0x705944 ; VA=006AFF8E
c3_at 0xef76, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFF93
c3_at 0xef79, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AFF96
c3_at 0xef7c, 3, mov eax, dword [byte eax + 0xc] ; VA=006AFF99
c3_at 0xef7f, 2, neg eax ; VA=006AFF9C
c3_at 0xef81, 2, sar eax, 1 ; VA=006AFF9E
c3_at 0xef83, 2, jns short 0x6affa5 ; VA=006AFFA0
c3_at 0xef85, 3, adc eax, strict byte 0 ; VA=006AFFA2
c3_at 0xef88, 3, mov dword [byte ebp - 0x20], eax ; VA=006AFFA5
c3_at 0xef8b, 3, fild dword [byte ebp - 0x20] ; VA=006AFFA8
c3_at 0xef8e, 3, add esp, strict byte -4 ; VA=006AFFAB
c3_at 0xef91, 3, fstp dword [esp] ; VA=006AFFAE
c3_at 0xef94, 1, wait ; VA=006AFFB1
c3_at 0xef95, 5, call near 0x705944 ; VA=006AFFB2
c3_at 0xef9a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFFB7
c3_at 0xef9d, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AFFBA
c3_at 0xefa0, 3, mov eax, dword [byte eax + 0xc] ; VA=006AFFBD
c3_at 0xefa3, 2, sar eax, 1 ; VA=006AFFC0
c3_at 0xefa5, 2, jns short 0x6affc7 ; VA=006AFFC2
c3_at 0xefa7, 3, adc eax, strict byte 0 ; VA=006AFFC4
c3_at 0xefaa, 3, mov dword [byte ebp - 0x24], eax ; VA=006AFFC7
c3_at 0xefad, 3, fild dword [byte ebp - 0x24] ; VA=006AFFCA
c3_at 0xefb0, 3, add esp, strict byte -4 ; VA=006AFFCD
c3_at 0xefb3, 3, fstp dword [esp] ; VA=006AFFD0
c3_at 0xefb6, 1, wait ; VA=006AFFD3
c3_at 0xefb7, 5, call near 0x4a6b30 ; VA=006AFFD4
c3_at 0xefbc, 2, c3rr 0x84, al, al ; test al, al ; VA=006AFFD9
c3_at 0xefbe, 2, jne short 0x6affea ; VA=006AFFDB
c3_at 0xefc0, 3, mov eax, dword [byte ebp + 8] ; VA=006AFFDD
c3_at 0xefc3, 5, call near 0x405400 ; VA=006AFFE0
c3_at 0xefc8, 5, jmp near 0x6b023c ; VA=006AFFE5
c3_at 0xefcd, 5, call near 0x705944 ; VA=006AFFEA
c3_at 0xefd2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006AFFEF
c3_at 0xefd5, 3, mov eax, dword [byte eax + 0x5c] ; VA=006AFFF2
c3_at 0xefd8, 3, mov eax, dword [byte eax + 0x18] ; VA=006AFFF5
c3_at 0xefdb, 5, call near 0x576e34 ; VA=006AFFF8
c3_at 0xefe0, 5, call near 0x82e3dc ; VA=006AFFFD
c3_at 0xefe5, 1, push eax ; VA=006B0002
c3_at 0xefe6, 3, lea eax, [byte ebp - 0x10] ; VA=006B0003
c3_at 0xefe9, 5, mov ecx, strict dword 1 ; VA=006B0006
c3_at 0xefee, 6, mov edx, dword [dword 0x6afecc] ; VA=006B000B
c3_at 0xeff4, 5, call near 0x406d50 ; VA=006B0011
c3_at 0xeff9, 3, add esp, strict byte 4 ; VA=006B0016
c3_at 0xeffc, 5, call near 0x705944 ; VA=006B0019
c3_at 0xf001, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B001E
c3_at 0xf004, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0021
c3_at 0xf007, 3, mov eax, dword [byte eax + 0x18] ; VA=006B0024
c3_at 0xf00a, 5, call near 0x576e34 ; VA=006B0027
c3_at 0xf00f, 5, call near 0x82e3dc ; VA=006B002C
c3_at 0xf014, 1, dec eax ; VA=006B0031
c3_at 0xf015, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006B0032
c3_at 0xf017, 2, jl short 0x6b004a ; VA=006B0034
c3_at 0xf019, 1, inc eax ; VA=006B0036
c3_at 0xf01a, 3, mov dword [byte ebp - 0x14], eax ; VA=006B0037
c3_at 0xf01d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006B003A
c3_at 0xf01f, 3, mov eax, dword [byte ebp - 0x10] ; VA=006B003C
c3_at 0xf022, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006B003F
c3_at 0xf024, 3, mov dword [eax + ebx*4], edx ; VA=006B0041
c3_at 0xf027, 1, inc ebx ; VA=006B0044
c3_at 0xf028, 3, dec dword [byte ebp - 0x14] ; VA=006B0045
c3_at 0xf02b, 2, jne short 0x6b003c ; VA=006B0048
c3_at 0xf02d, 5, call near 0x705944 ; VA=006B004A
c3_at 0xf032, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B004F
c3_at 0xf035, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0052
c3_at 0xf038, 3, mov eax, dword [byte eax + 8] ; VA=006B0055
c3_at 0xf03b, 2, sar eax, 1 ; VA=006B0058
c3_at 0xf03d, 2, jns short 0x6b005f ; VA=006B005A
c3_at 0xf03f, 3, adc eax, strict byte 0 ; VA=006B005C
c3_at 0xf042, 2, c3rr 0x03, esi, eax ; add esi, eax ; VA=006B005F
c3_at 0xf044, 3, mov dword [byte ebp - 8], esi ; VA=006B0061
c3_at 0xf047, 5, call near 0x705944 ; VA=006B0064
c3_at 0xf04c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0069
c3_at 0xf04f, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B006C
c3_at 0xf052, 3, mov eax, dword [byte eax + 0xc] ; VA=006B006F
c3_at 0xf055, 2, sar eax, 1 ; VA=006B0072
c3_at 0xf057, 2, jns short 0x6b0079 ; VA=006B0074
c3_at 0xf059, 3, adc eax, strict byte 0 ; VA=006B0076
c3_at 0xf05c, 2, neg edi ; VA=006B0079
c3_at 0xf05e, 2, c3rr 0x03, eax, edi ; add eax, edi ; VA=006B007B
c3_at 0xf060, 3, mov dword [byte ebp - 0xc], eax ; VA=006B007D
c3_at 0xf063, 5, call near 0x705944 ; VA=006B0080
c3_at 0xf068, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0085
c3_at 0xf06b, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0088
c3_at 0xf06e, 5, call near 0x739bf8 ; VA=006B008B
c3_at 0xf073, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006B0090
c3_at 0xf075, 3, fld dword [byte ebp + 0x14] ; VA=006B0092
c3_at 0xf078, 3, add esp, strict byte -0xc ; VA=006B0095
c3_at 0xf07b, 3, db 0xdb,0x3c,0x24 ; VA=006B0098 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf07e, 1, wait ; VA=006B009B
c3_at 0xf07f, 5, call near 0x439fbc ; VA=006B009C
c3_at 0xf084, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006B00A1
c3_at 0xf086, 2, neg ebx ; VA=006B00A3
c3_at 0xf088, 3, fld dword [byte ebp + 0x14] ; VA=006B00A5
c3_at 0xf08b, 3, add esp, strict byte -0xc ; VA=006B00A8
c3_at 0xf08e, 3, db 0xdb,0x3c,0x24 ; VA=006B00AB OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf091, 1, wait ; VA=006B00AE
c3_at 0xf092, 5, call near 0x439fbc ; VA=006B00AF
c3_at 0xf097, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=006B00B4
c3_at 0xf099, 6, jl near 0x6b01bd ; VA=006B00B6
c3_at 0xf09f, 1, inc eax ; VA=006B00BC
c3_at 0xf0a0, 3, mov dword [byte ebp - 0x14], eax ; VA=006B00BD
c3_at 0xf0a3, 3, fld dword [byte ebp + 0x14] ; VA=006B00C0
c3_at 0xf0a6, 3, add esp, strict byte -0xc ; VA=006B00C3
c3_at 0xf0a9, 3, db 0xdb,0x3c,0x24 ; VA=006B00C6 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf0ac, 1, wait ; VA=006B00C9
c3_at 0xf0ad, 5, call near 0x439fbc ; VA=006B00CA
c3_at 0xf0b2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B00CF
c3_at 0xf0b4, 2, neg esi ; VA=006B00D1
c3_at 0xf0b6, 3, fld dword [byte ebp + 0x14] ; VA=006B00D3
c3_at 0xf0b9, 3, add esp, strict byte -0xc ; VA=006B00D6
c3_at 0xf0bc, 3, db 0xdb,0x3c,0x24 ; VA=006B00D9 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf0bf, 1, wait ; VA=006B00DC
c3_at 0xf0c0, 5, call near 0x439fbc ; VA=006B00DD
c3_at 0xf0c5, 2, c3rr 0x2b, eax, esi ; sub eax, esi ; VA=006B00E2
c3_at 0xf0c7, 6, jl near 0x6b01b3 ; VA=006B00E4
c3_at 0xf0cd, 1, inc eax ; VA=006B00EA
c3_at 0xf0ce, 3, mov dword [byte ebp - 0x18], eax ; VA=006B00EB
c3_at 0xf0d1, 3, fld dword [byte ebp + 0x14] ; VA=006B00EE
c3_at 0xf0d4, 2, fmul st0 ; VA=006B00F1
c3_at 0xf0d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006B00F3
c3_at 0xf0d8, 2, imul eax ; VA=006B00F5
c3_at 0xf0da, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006B00F7
c3_at 0xf0dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006B00F9
c3_at 0xf0de, 2, imul eax ; VA=006B00FB
c3_at 0xf0e0, 2, c3rr 0x03, ecx, eax ; add ecx, eax ; VA=006B00FD
c3_at 0xf0e2, 3, mov dword [byte ebp - 0x1c], ecx ; VA=006B00FF
c3_at 0xf0e5, 3, fild dword [byte ebp - 0x1c] ; VA=006B0102
c3_at 0xf0e8, 2, fcompp ; VA=006B0105
c3_at 0xf0ea, 2, fnstsw ax ; VA=006B0107
c3_at 0xf0ec, 1, sahf ; VA=006B0109
c3_at 0xf0ed, 6, ja near 0x6b01a9 ; VA=006B010A
c3_at 0xf0f3, 3, mov eax, dword [byte ebp - 8] ; VA=006B0110
c3_at 0xf0f6, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=006B0113
c3_at 0xf0f8, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0115
c3_at 0xf0fb, 3, fild dword [byte ebp - 0x20] ; VA=006B0118
c3_at 0xf0fe, 3, add esp, strict byte -4 ; VA=006B011B
c3_at 0xf101, 3, fstp dword [esp] ; VA=006B011E
c3_at 0xf104, 1, wait ; VA=006B0121
c3_at 0xf105, 2, push strict byte 0 ; VA=006B0122
c3_at 0xf107, 6, mov eax, dword [dword edi + 0xd4] ; VA=006B0124
c3_at 0xf10d, 1, dec eax ; VA=006B012A
c3_at 0xf10e, 3, mov dword [byte ebp - 0x24], eax ; VA=006B012B
c3_at 0xf111, 3, fild dword [byte ebp - 0x24] ; VA=006B012E
c3_at 0xf114, 3, add esp, strict byte -4 ; VA=006B0131
c3_at 0xf117, 3, fstp dword [esp] ; VA=006B0134
c3_at 0xf11a, 1, wait ; VA=006B0137
c3_at 0xf11b, 5, call near 0x4a6b30 ; VA=006B0138
c3_at 0xf120, 2, c3rr 0x84, al, al ; test al, al ; VA=006B013D
c3_at 0xf122, 2, je short 0x6b01a9 ; VA=006B013F
c3_at 0xf124, 3, mov eax, dword [byte ebp - 0xc] ; VA=006B0141
c3_at 0xf127, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0144
c3_at 0xf129, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0146
c3_at 0xf12c, 3, fild dword [byte ebp - 0x20] ; VA=006B0149
c3_at 0xf12f, 3, add esp, strict byte -4 ; VA=006B014C
c3_at 0xf132, 3, fstp dword [esp] ; VA=006B014F
c3_at 0xf135, 1, wait ; VA=006B0152
c3_at 0xf136, 2, push strict byte 0 ; VA=006B0153
c3_at 0xf138, 6, mov eax, dword [dword edi + 0xd8] ; VA=006B0155
c3_at 0xf13e, 1, dec eax ; VA=006B015B
c3_at 0xf13f, 3, mov dword [byte ebp - 0x24], eax ; VA=006B015C
c3_at 0xf142, 3, fild dword [byte ebp - 0x24] ; VA=006B015F
c3_at 0xf145, 3, add esp, strict byte -4 ; VA=006B0162
c3_at 0xf148, 3, fstp dword [esp] ; VA=006B0165
c3_at 0xf14b, 1, wait ; VA=006B0168
c3_at 0xf14c, 5, call near 0x4a6b30 ; VA=006B0169
c3_at 0xf151, 2, c3rr 0x84, al, al ; test al, al ; VA=006B016E
c3_at 0xf153, 2, je short 0x6b01a9 ; VA=006B0170
c3_at 0xf155, 3, lea eax, [byte ebp - 0x3c] ; VA=006B0172
c3_at 0xf158, 1, push eax ; VA=006B0175
c3_at 0xf159, 3, mov ecx, dword [byte ebp - 0xc] ; VA=006B0176
c3_at 0xf15c, 2, c3rr 0x03, ecx, esi ; add ecx, esi ; VA=006B0179
c3_at 0xf15e, 3, mov edx, dword [byte ebp - 8] ; VA=006B017B
c3_at 0xf161, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=006B017E
c3_at 0xf163, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0180
c3_at 0xf169, 5, call near 0x82ec5c ; VA=006B0186
c3_at 0xf16e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B018B
c3_at 0xf170, 3, mov al, byte [byte ebp - 0x3c] ; VA=006B018D
c3_at 0xf173, 3, mov dword [byte ebp - 4], eax ; VA=006B0190
c3_at 0xf176, 3, mov eax, dword [byte ebp - 0x10] ; VA=006B0193
c3_at 0xf179, 5, call near 0x406b74 ; VA=006B0196
c3_at 0xf17e, 3, cmp eax, dword [byte ebp - 4] ; VA=006B019B
c3_at 0xf181, 2, jle short 0x6b01a9 ; VA=006B019E
c3_at 0xf183, 3, mov eax, dword [byte ebp - 0x10] ; VA=006B01A0
c3_at 0xf186, 3, mov edx, dword [byte ebp - 4] ; VA=006B01A3
c3_at 0xf189, 3, inc dword [eax + edx*4] ; VA=006B01A6
c3_at 0xf18c, 1, inc esi ; VA=006B01A9
c3_at 0xf18d, 3, dec dword [byte ebp - 0x18] ; VA=006B01AA
c3_at 0xf190, 6, jne near 0x6b00ee ; VA=006B01AD
c3_at 0xf196, 1, inc ebx ; VA=006B01B3
c3_at 0xf197, 3, dec dword [byte ebp - 0x14] ; VA=006B01B4
c3_at 0xf19a, 6, jne near 0x6b00c0 ; VA=006B01B7
c3_at 0xf1a0, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006B01BD
c3_at 0xf1a2, 7, mov dword [byte ebp - 4], strict dword 0xffffffff ; VA=006B01BF
c3_at 0xf1a9, 5, call near 0x705944 ; VA=006B01C6
c3_at 0xf1ae, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B01CB
c3_at 0xf1b1, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B01CE
c3_at 0xf1b4, 3, mov eax, dword [byte eax + 0x18] ; VA=006B01D1
c3_at 0xf1b7, 5, call near 0x576e34 ; VA=006B01D4
c3_at 0xf1bc, 5, call near 0x82e3dc ; VA=006B01D9
c3_at 0xf1c1, 1, dec eax ; VA=006B01DE
c3_at 0xf1c2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006B01DF
c3_at 0xf1c4, 2, jl short 0x6b01fe ; VA=006B01E1
c3_at 0xf1c6, 1, inc eax ; VA=006B01E3
c3_at 0xf1c7, 3, mov dword [byte ebp - 0x14], eax ; VA=006B01E4
c3_at 0xf1ca, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006B01E7
c3_at 0xf1cc, 3, mov eax, dword [byte ebp - 0x10] ; VA=006B01E9
c3_at 0xf1cf, 3, mov eax, dword [eax + ebx*4] ; VA=006B01EC
c3_at 0xf1d2, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006B01EF
c3_at 0xf1d4, 2, jge short 0x6b01f8 ; VA=006B01F1
c3_at 0xf1d6, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B01F3
c3_at 0xf1d8, 3, mov dword [byte ebp - 4], ebx ; VA=006B01F5
c3_at 0xf1db, 1, inc ebx ; VA=006B01F8
c3_at 0xf1dc, 3, dec dword [byte ebp - 0x14] ; VA=006B01F9
c3_at 0xf1df, 2, jne short 0x6b01e9 ; VA=006B01FC
c3_at 0xf1e1, 5, call near 0x705944 ; VA=006B01FE
c3_at 0xf1e6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0203
c3_at 0xf1e9, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0206
c3_at 0xf1ec, 3, mov eax, dword [byte eax + 0x18] ; VA=006B0209
c3_at 0xf1ef, 5, call near 0x576e34 ; VA=006B020C
c3_at 0xf1f4, 3, mov edx, dword [byte ebp - 4] ; VA=006B0211
c3_at 0xf1f7, 5, call near 0x82e2f4 ; VA=006B0214
c3_at 0xf1fc, 3, mov edx, dword [byte eax + 0x18] ; VA=006B0219
c3_at 0xf1ff, 3, mov eax, dword [byte ebp + 8] ; VA=006B021C
c3_at 0xf202, 5, call near 0x405454 ; VA=006B021F
c3_at 0xf207, 3, lea eax, [byte ebp - 0x10] ; VA=006B0224
c3_at 0xf20a, 6, mov edx, dword [dword 0x6afecc] ; VA=006B0227
c3_at 0xf210, 5, call near 0x406e7c ; VA=006B022D
c3_at 0xf215, 2, jmp short 0x6b023c ; VA=006B0232
c3_at 0xf217, 3, mov eax, dword [byte ebp + 8] ; VA=006B0234
c3_at 0xf21a, 5, call near 0x405400 ; VA=006B0237
c3_at 0xf21f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B023C
c3_at 0xf221, 1, pop edx ; VA=006B023E
c3_at 0xf222, 1, pop ecx ; VA=006B023F
c3_at 0xf223, 1, pop ecx ; VA=006B0240
c3_at 0xf224, 3, mov dword fs:[eax], edx ; VA=006B0241
c3_at 0xf227, 5, push strict dword 0x6b025f ; VA=006B0244
c3_at 0xf22c, 3, lea eax, [byte ebp - 0x10] ; VA=006B0249
c3_at 0xf22f, 6, mov edx, dword [dword 0x6afecc] ; VA=006B024C
c3_at 0xf235, 5, call near 0x406e7c ; VA=006B0252
c3_at 0xf23a, 1, ret ; VA=006B0257
opaque 0xf23b, 0x2af658, 0x10
c3_at 0xf24b, 1, push ebp ; VA=006B0268
c3_at 0xf24c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006B0269
c3_at 0xf24e, 3, add esp, strict byte -0x28 ; VA=006B026B
c3_at 0xf251, 1, push ebx ; VA=006B026E
c3_at 0xf252, 1, push esi ; VA=006B026F
c3_at 0xf253, 1, push edi ; VA=006B0270
c3_at 0xf254, 3, mov esi, dword [byte ebp + 0xc] ; VA=006B0271
c3_at 0xf257, 3, mov ebx, dword [byte ebp + 8] ; VA=006B0274
c3_at 0xf25a, 5, call near 0x705944 ; VA=006B0277
c3_at 0xf25f, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006B027C
c3_at 0xf263, 6, je near 0x6b04b9 ; VA=006B0280
c3_at 0xf269, 3, mov dword [byte ebp - 0x20], ebx ; VA=006B0286
c3_at 0xf26c, 3, fild dword [byte ebp - 0x20] ; VA=006B0289
c3_at 0xf26f, 3, add esp, strict byte -4 ; VA=006B028C
c3_at 0xf272, 3, fstp dword [esp] ; VA=006B028F
c3_at 0xf275, 1, wait ; VA=006B0292
c3_at 0xf276, 5, call near 0x705944 ; VA=006B0293
c3_at 0xf27b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0298
c3_at 0xf27e, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B029B
c3_at 0xf281, 3, mov eax, dword [byte eax + 8] ; VA=006B029E
c3_at 0xf284, 2, neg eax ; VA=006B02A1
c3_at 0xf286, 2, sar eax, 1 ; VA=006B02A3
c3_at 0xf288, 2, jns short 0x6b02aa ; VA=006B02A5
c3_at 0xf28a, 3, adc eax, strict byte 0 ; VA=006B02A7
c3_at 0xf28d, 3, mov dword [byte ebp - 0x24], eax ; VA=006B02AA
c3_at 0xf290, 3, fild dword [byte ebp - 0x24] ; VA=006B02AD
c3_at 0xf293, 3, add esp, strict byte -4 ; VA=006B02B0
c3_at 0xf296, 3, fstp dword [esp] ; VA=006B02B3
c3_at 0xf299, 1, wait ; VA=006B02B6
c3_at 0xf29a, 5, call near 0x705944 ; VA=006B02B7
c3_at 0xf29f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B02BC
c3_at 0xf2a2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B02BF
c3_at 0xf2a5, 3, mov eax, dword [byte eax + 8] ; VA=006B02C2
c3_at 0xf2a8, 2, sar eax, 1 ; VA=006B02C5
c3_at 0xf2aa, 2, jns short 0x6b02cc ; VA=006B02C7
c3_at 0xf2ac, 3, adc eax, strict byte 0 ; VA=006B02C9
c3_at 0xf2af, 3, mov dword [byte ebp - 0x28], eax ; VA=006B02CC
c3_at 0xf2b2, 3, fild dword [byte ebp - 0x28] ; VA=006B02CF
c3_at 0xf2b5, 3, add esp, strict byte -4 ; VA=006B02D2
c3_at 0xf2b8, 3, fstp dword [esp] ; VA=006B02D5
c3_at 0xf2bb, 1, wait ; VA=006B02D8
c3_at 0xf2bc, 5, call near 0x4a6b30 ; VA=006B02D9
c3_at 0xf2c1, 2, c3rr 0x84, al, al ; test al, al ; VA=006B02DE
c3_at 0xf2c3, 2, je short 0x6b033e ; VA=006B02E0
c3_at 0xf2c5, 3, mov dword [byte ebp - 0x20], esi ; VA=006B02E2
c3_at 0xf2c8, 3, fild dword [byte ebp - 0x20] ; VA=006B02E5
c3_at 0xf2cb, 3, add esp, strict byte -4 ; VA=006B02E8
c3_at 0xf2ce, 3, fstp dword [esp] ; VA=006B02EB
c3_at 0xf2d1, 1, wait ; VA=006B02EE
c3_at 0xf2d2, 5, call near 0x705944 ; VA=006B02EF
c3_at 0xf2d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B02F4
c3_at 0xf2da, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B02F7
c3_at 0xf2dd, 3, mov eax, dword [byte eax + 0xc] ; VA=006B02FA
c3_at 0xf2e0, 2, neg eax ; VA=006B02FD
c3_at 0xf2e2, 2, sar eax, 1 ; VA=006B02FF
c3_at 0xf2e4, 2, jns short 0x6b0306 ; VA=006B0301
c3_at 0xf2e6, 3, adc eax, strict byte 0 ; VA=006B0303
c3_at 0xf2e9, 3, mov dword [byte ebp - 0x24], eax ; VA=006B0306
c3_at 0xf2ec, 3, fild dword [byte ebp - 0x24] ; VA=006B0309
c3_at 0xf2ef, 3, add esp, strict byte -4 ; VA=006B030C
c3_at 0xf2f2, 3, fstp dword [esp] ; VA=006B030F
c3_at 0xf2f5, 1, wait ; VA=006B0312
c3_at 0xf2f6, 5, call near 0x705944 ; VA=006B0313
c3_at 0xf2fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0318
c3_at 0xf2fe, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B031B
c3_at 0xf301, 3, mov eax, dword [byte eax + 0xc] ; VA=006B031E
c3_at 0xf304, 2, sar eax, 1 ; VA=006B0321
c3_at 0xf306, 2, jns short 0x6b0328 ; VA=006B0323
c3_at 0xf308, 3, adc eax, strict byte 0 ; VA=006B0325
c3_at 0xf30b, 3, mov dword [byte ebp - 0x28], eax ; VA=006B0328
c3_at 0xf30e, 3, fild dword [byte ebp - 0x28] ; VA=006B032B
c3_at 0xf311, 3, add esp, strict byte -4 ; VA=006B032E
c3_at 0xf314, 3, fstp dword [esp] ; VA=006B0331
c3_at 0xf317, 1, wait ; VA=006B0334
c3_at 0xf318, 5, call near 0x4a6b30 ; VA=006B0335
c3_at 0xf31d, 2, c3rr 0x84, al, al ; test al, al ; VA=006B033A
c3_at 0xf31f, 2, jne short 0x6b0348 ; VA=006B033C
c3_at 0xf321, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B033E
c3_at 0xf323, 3, mov dword [byte ebp - 4], eax ; VA=006B0340
c3_at 0xf326, 5, jmp near 0x6b04be ; VA=006B0343
c3_at 0xf32b, 5, call near 0x705944 ; VA=006B0348
c3_at 0xf330, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B034D
c3_at 0xf333, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0350
c3_at 0xf336, 3, mov eax, dword [byte eax + 8] ; VA=006B0353
c3_at 0xf339, 2, sar eax, 1 ; VA=006B0356
c3_at 0xf33b, 2, jns short 0x6b035d ; VA=006B0358
c3_at 0xf33d, 3, adc eax, strict byte 0 ; VA=006B035A
c3_at 0xf340, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=006B035D
c3_at 0xf342, 3, mov dword [byte ebp - 0xc], ebx ; VA=006B035F
c3_at 0xf345, 5, call near 0x705944 ; VA=006B0362
c3_at 0xf34a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0367
c3_at 0xf34d, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B036A
c3_at 0xf350, 3, mov eax, dword [byte eax + 0xc] ; VA=006B036D
c3_at 0xf353, 2, sar eax, 1 ; VA=006B0370
c3_at 0xf355, 2, jns short 0x6b0377 ; VA=006B0372
c3_at 0xf357, 3, adc eax, strict byte 0 ; VA=006B0374
c3_at 0xf35a, 2, neg esi ; VA=006B0377
c3_at 0xf35c, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0379
c3_at 0xf35e, 3, mov dword [byte ebp - 0x10], eax ; VA=006B037B
c3_at 0xf361, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B037E
c3_at 0xf363, 3, mov dword [byte ebp - 0x14], eax ; VA=006B0380
c3_at 0xf366, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B0383
c3_at 0xf368, 3, mov dword [byte ebp - 8], eax ; VA=006B0385
c3_at 0xf36b, 5, call near 0x705944 ; VA=006B0388
c3_at 0xf370, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B038D
c3_at 0xf373, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0390
c3_at 0xf376, 5, call near 0x739bf8 ; VA=006B0393
c3_at 0xf37b, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006B0398
c3_at 0xf37d, 3, fld dword [byte ebp + 0x10] ; VA=006B039A
c3_at 0xf380, 3, add esp, strict byte -0xc ; VA=006B039D
c3_at 0xf383, 3, db 0xdb,0x3c,0x24 ; VA=006B03A0 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf386, 1, wait ; VA=006B03A3
c3_at 0xf387, 5, call near 0x439fbc ; VA=006B03A4
c3_at 0xf38c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B03A9
c3_at 0xf38e, 2, neg esi ; VA=006B03AB
c3_at 0xf390, 3, fld dword [byte ebp + 0x10] ; VA=006B03AD
c3_at 0xf393, 3, add esp, strict byte -0xc ; VA=006B03B0
c3_at 0xf396, 3, db 0xdb,0x3c,0x24 ; VA=006B03B3 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf399, 1, wait ; VA=006B03B6
c3_at 0xf39a, 5, call near 0x439fbc ; VA=006B03B7
c3_at 0xf39f, 2, c3rr 0x2b, eax, esi ; sub eax, esi ; VA=006B03BC
c3_at 0xf3a1, 6, jl near 0x6b04ad ; VA=006B03BE
c3_at 0xf3a7, 1, inc eax ; VA=006B03C4
c3_at 0xf3a8, 3, mov dword [byte ebp - 0x18], eax ; VA=006B03C5
c3_at 0xf3ab, 3, fld dword [byte ebp + 0x10] ; VA=006B03C8
c3_at 0xf3ae, 3, add esp, strict byte -0xc ; VA=006B03CB
c3_at 0xf3b1, 3, db 0xdb,0x3c,0x24 ; VA=006B03CE OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf3b4, 1, wait ; VA=006B03D1
c3_at 0xf3b5, 5, call near 0x439fbc ; VA=006B03D2
c3_at 0xf3ba, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006B03D7
c3_at 0xf3bc, 2, neg ebx ; VA=006B03D9
c3_at 0xf3be, 3, fld dword [byte ebp + 0x10] ; VA=006B03DB
c3_at 0xf3c1, 3, add esp, strict byte -0xc ; VA=006B03DE
c3_at 0xf3c4, 3, db 0xdb,0x3c,0x24 ; VA=006B03E1 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf3c7, 1, wait ; VA=006B03E4
c3_at 0xf3c8, 5, call near 0x439fbc ; VA=006B03E5
c3_at 0xf3cd, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=006B03EA
c3_at 0xf3cf, 6, jl near 0x6b04a3 ; VA=006B03EC
c3_at 0xf3d5, 1, inc eax ; VA=006B03F2
c3_at 0xf3d6, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B03F3
c3_at 0xf3d9, 3, fld dword [byte ebp + 0x10] ; VA=006B03F6
c3_at 0xf3dc, 2, fmul st0 ; VA=006B03F9
c3_at 0xf3de, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006B03FB
c3_at 0xf3e0, 2, imul eax ; VA=006B03FD
c3_at 0xf3e2, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006B03FF
c3_at 0xf3e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006B0401
c3_at 0xf3e6, 2, imul eax ; VA=006B0403
c3_at 0xf3e8, 2, c3rr 0x03, ecx, eax ; add ecx, eax ; VA=006B0405
c3_at 0xf3ea, 3, mov dword [byte ebp - 0x20], ecx ; VA=006B0407
c3_at 0xf3ed, 3, fild dword [byte ebp - 0x20] ; VA=006B040A
c3_at 0xf3f0, 2, fcompp ; VA=006B040D
c3_at 0xf3f2, 2, fnstsw ax ; VA=006B040F
c3_at 0xf3f4, 1, sahf ; VA=006B0411
c3_at 0xf3f5, 6, ja near 0x6b0499 ; VA=006B0412
c3_at 0xf3fb, 3, mov eax, dword [byte ebp - 0xc] ; VA=006B0418
c3_at 0xf3fe, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B041B
c3_at 0xf400, 3, mov dword [byte ebp - 0x24], eax ; VA=006B041D
c3_at 0xf403, 3, fild dword [byte ebp - 0x24] ; VA=006B0420
c3_at 0xf406, 3, add esp, strict byte -4 ; VA=006B0423
c3_at 0xf409, 3, fstp dword [esp] ; VA=006B0426
c3_at 0xf40c, 1, wait ; VA=006B0429
c3_at 0xf40d, 2, push strict byte 0 ; VA=006B042A
c3_at 0xf40f, 6, mov eax, dword [dword edi + 0xd4] ; VA=006B042C
c3_at 0xf415, 1, dec eax ; VA=006B0432
c3_at 0xf416, 3, mov dword [byte ebp - 0x28], eax ; VA=006B0433
c3_at 0xf419, 3, fild dword [byte ebp - 0x28] ; VA=006B0436
c3_at 0xf41c, 3, add esp, strict byte -4 ; VA=006B0439
c3_at 0xf41f, 3, fstp dword [esp] ; VA=006B043C
c3_at 0xf422, 1, wait ; VA=006B043F
c3_at 0xf423, 5, call near 0x4a6b30 ; VA=006B0440
c3_at 0xf428, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0445
c3_at 0xf42a, 2, je short 0x6b0499 ; VA=006B0447
c3_at 0xf42c, 3, mov eax, dword [byte ebp - 0x10] ; VA=006B0449
c3_at 0xf42f, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=006B044C
c3_at 0xf431, 3, mov dword [byte ebp - 0x24], eax ; VA=006B044E
c3_at 0xf434, 3, fild dword [byte ebp - 0x24] ; VA=006B0451
c3_at 0xf437, 3, add esp, strict byte -4 ; VA=006B0454
c3_at 0xf43a, 3, fstp dword [esp] ; VA=006B0457
c3_at 0xf43d, 1, wait ; VA=006B045A
c3_at 0xf43e, 2, push strict byte 0 ; VA=006B045B
c3_at 0xf440, 6, mov eax, dword [dword edi + 0xd8] ; VA=006B045D
c3_at 0xf446, 1, dec eax ; VA=006B0463
c3_at 0xf447, 3, mov dword [byte ebp - 0x28], eax ; VA=006B0464
c3_at 0xf44a, 3, fild dword [byte ebp - 0x28] ; VA=006B0467
c3_at 0xf44d, 3, add esp, strict byte -4 ; VA=006B046A
c3_at 0xf450, 3, fstp dword [esp] ; VA=006B046D
c3_at 0xf453, 1, wait ; VA=006B0470
c3_at 0xf454, 5, call near 0x4a6b30 ; VA=006B0471
c3_at 0xf459, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0476
c3_at 0xf45b, 2, je short 0x6b0499 ; VA=006B0478
c3_at 0xf45d, 3, inc dword [byte ebp - 8] ; VA=006B047A
c3_at 0xf460, 3, mov ecx, dword [byte ebp - 0x10] ; VA=006B047D
c3_at 0xf463, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0480
c3_at 0xf465, 3, mov edx, dword [byte ebp - 0xc] ; VA=006B0482
c3_at 0xf468, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0485
c3_at 0xf46a, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0487
c3_at 0xf470, 5, call near 0x82edcc ; VA=006B048D
c3_at 0xf475, 3, fadd dword [byte ebp - 0x14] ; VA=006B0492
c3_at 0xf478, 3, fstp dword [byte ebp - 0x14] ; VA=006B0495
c3_at 0xf47b, 1, wait ; VA=006B0498
c3_at 0xf47c, 1, inc ebx ; VA=006B0499
c3_at 0xf47d, 3, dec dword [byte ebp - 0x1c] ; VA=006B049A
c3_at 0xf480, 6, jne near 0x6b03f6 ; VA=006B049D
c3_at 0xf486, 1, inc esi ; VA=006B04A3
c3_at 0xf487, 3, dec dword [byte ebp - 0x18] ; VA=006B04A4
c3_at 0xf48a, 6, jne near 0x6b03c8 ; VA=006B04A7
c3_at 0xf490, 3, fild dword [byte ebp - 8] ; VA=006B04AD
c3_at 0xf493, 3, fdivr dword [byte ebp - 0x14] ; VA=006B04B0
c3_at 0xf496, 3, fstp dword [byte ebp - 4] ; VA=006B04B3
c3_at 0xf499, 1, wait ; VA=006B04B6
c3_at 0xf49a, 2, jmp short 0x6b04be ; VA=006B04B7
c3_at 0xf49c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B04B9
c3_at 0xf49e, 3, mov dword [byte ebp - 4], eax ; VA=006B04BB
c3_at 0xf4a1, 3, fld dword [byte ebp - 4] ; VA=006B04BE
c3_at 0xf4a4, 1, pop edi ; VA=006B04C1
c3_at 0xf4a5, 1, pop esi ; VA=006B04C2
c3_at 0xf4a6, 1, pop ebx ; VA=006B04C3
c3_at 0xf4a7, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006B04C4
c3_at 0xf4a9, 1, pop ebp ; VA=006B04C6
c3_at 0xf4aa, 3, ret 0xc ; VA=006B04C7
opaque 0xf4ad, 0x2af8ca, 0x2
c3_at 0xf4af, 1, push ebp ; VA=006B04CC
c3_at 0xf4b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006B04CD
c3_at 0xf4b2, 3, add esp, strict byte -0x20 ; VA=006B04CF
c3_at 0xf4b5, 1, push ebx ; VA=006B04D2
c3_at 0xf4b6, 1, push esi ; VA=006B04D3
c3_at 0xf4b7, 1, push edi ; VA=006B04D4
c3_at 0xf4b8, 3, mov esi, dword [byte ebp + 0xc] ; VA=006B04D5
c3_at 0xf4bb, 3, mov ebx, dword [byte ebp + 8] ; VA=006B04D8
c3_at 0xf4be, 5, call near 0x705944 ; VA=006B04DB
c3_at 0xf4c3, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006B04E0
c3_at 0xf4c7, 6, je near 0x6b0727 ; VA=006B04E4
c3_at 0xf4cd, 3, mov dword [byte ebp - 0x18], ebx ; VA=006B04EA
c3_at 0xf4d0, 3, fild dword [byte ebp - 0x18] ; VA=006B04ED
c3_at 0xf4d3, 3, add esp, strict byte -4 ; VA=006B04F0
c3_at 0xf4d6, 3, fstp dword [esp] ; VA=006B04F3
c3_at 0xf4d9, 1, wait ; VA=006B04F6
c3_at 0xf4da, 5, call near 0x705944 ; VA=006B04F7
c3_at 0xf4df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B04FC
c3_at 0xf4e2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B04FF
c3_at 0xf4e5, 3, mov eax, dword [byte eax + 8] ; VA=006B0502
c3_at 0xf4e8, 2, neg eax ; VA=006B0505
c3_at 0xf4ea, 2, sar eax, 1 ; VA=006B0507
c3_at 0xf4ec, 2, jns short 0x6b050e ; VA=006B0509
c3_at 0xf4ee, 3, adc eax, strict byte 0 ; VA=006B050B
c3_at 0xf4f1, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B050E
c3_at 0xf4f4, 3, fild dword [byte ebp - 0x1c] ; VA=006B0511
c3_at 0xf4f7, 3, add esp, strict byte -4 ; VA=006B0514
c3_at 0xf4fa, 3, fstp dword [esp] ; VA=006B0517
c3_at 0xf4fd, 1, wait ; VA=006B051A
c3_at 0xf4fe, 5, call near 0x705944 ; VA=006B051B
c3_at 0xf503, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0520
c3_at 0xf506, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0523
c3_at 0xf509, 3, mov eax, dword [byte eax + 8] ; VA=006B0526
c3_at 0xf50c, 2, sar eax, 1 ; VA=006B0529
c3_at 0xf50e, 2, jns short 0x6b0530 ; VA=006B052B
c3_at 0xf510, 3, adc eax, strict byte 0 ; VA=006B052D
c3_at 0xf513, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0530
c3_at 0xf516, 3, fild dword [byte ebp - 0x20] ; VA=006B0533
c3_at 0xf519, 3, add esp, strict byte -4 ; VA=006B0536
c3_at 0xf51c, 3, fstp dword [esp] ; VA=006B0539
c3_at 0xf51f, 1, wait ; VA=006B053C
c3_at 0xf520, 5, call near 0x4a6b30 ; VA=006B053D
c3_at 0xf525, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0542
c3_at 0xf527, 2, je short 0x6b05a2 ; VA=006B0544
c3_at 0xf529, 3, mov dword [byte ebp - 0x18], esi ; VA=006B0546
c3_at 0xf52c, 3, fild dword [byte ebp - 0x18] ; VA=006B0549
c3_at 0xf52f, 3, add esp, strict byte -4 ; VA=006B054C
c3_at 0xf532, 3, fstp dword [esp] ; VA=006B054F
c3_at 0xf535, 1, wait ; VA=006B0552
c3_at 0xf536, 5, call near 0x705944 ; VA=006B0553
c3_at 0xf53b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0558
c3_at 0xf53e, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B055B
c3_at 0xf541, 3, mov eax, dword [byte eax + 0xc] ; VA=006B055E
c3_at 0xf544, 2, neg eax ; VA=006B0561
c3_at 0xf546, 2, sar eax, 1 ; VA=006B0563
c3_at 0xf548, 2, jns short 0x6b056a ; VA=006B0565
c3_at 0xf54a, 3, adc eax, strict byte 0 ; VA=006B0567
c3_at 0xf54d, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B056A
c3_at 0xf550, 3, fild dword [byte ebp - 0x1c] ; VA=006B056D
c3_at 0xf553, 3, add esp, strict byte -4 ; VA=006B0570
c3_at 0xf556, 3, fstp dword [esp] ; VA=006B0573
c3_at 0xf559, 1, wait ; VA=006B0576
c3_at 0xf55a, 5, call near 0x705944 ; VA=006B0577
c3_at 0xf55f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B057C
c3_at 0xf562, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B057F
c3_at 0xf565, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0582
c3_at 0xf568, 2, sar eax, 1 ; VA=006B0585
c3_at 0xf56a, 2, jns short 0x6b058c ; VA=006B0587
c3_at 0xf56c, 3, adc eax, strict byte 0 ; VA=006B0589
c3_at 0xf56f, 3, mov dword [byte ebp - 0x20], eax ; VA=006B058C
c3_at 0xf572, 3, fild dword [byte ebp - 0x20] ; VA=006B058F
c3_at 0xf575, 3, add esp, strict byte -4 ; VA=006B0592
c3_at 0xf578, 3, fstp dword [esp] ; VA=006B0595
c3_at 0xf57b, 1, wait ; VA=006B0598
c3_at 0xf57c, 5, call near 0x4a6b30 ; VA=006B0599
c3_at 0xf581, 2, c3rr 0x84, al, al ; test al, al ; VA=006B059E
c3_at 0xf583, 2, jne short 0x6b05ac ; VA=006B05A0
c3_at 0xf585, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B05A2
c3_at 0xf587, 3, mov dword [byte ebp - 4], eax ; VA=006B05A4
c3_at 0xf58a, 5, jmp near 0x6b072c ; VA=006B05A7
c3_at 0xf58f, 5, call near 0x705944 ; VA=006B05AC
c3_at 0xf594, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B05B1
c3_at 0xf597, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B05B4
c3_at 0xf59a, 3, mov eax, dword [byte eax + 8] ; VA=006B05B7
c3_at 0xf59d, 2, sar eax, 1 ; VA=006B05BA
c3_at 0xf59f, 2, jns short 0x6b05c1 ; VA=006B05BC
c3_at 0xf5a1, 3, adc eax, strict byte 0 ; VA=006B05BE
c3_at 0xf5a4, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=006B05C1
c3_at 0xf5a6, 3, mov dword [byte ebp - 8], ebx ; VA=006B05C3
c3_at 0xf5a9, 5, call near 0x705944 ; VA=006B05C6
c3_at 0xf5ae, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B05CB
c3_at 0xf5b1, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B05CE
c3_at 0xf5b4, 3, mov eax, dword [byte eax + 0xc] ; VA=006B05D1
c3_at 0xf5b7, 2, sar eax, 1 ; VA=006B05D4
c3_at 0xf5b9, 2, jns short 0x6b05db ; VA=006B05D6
c3_at 0xf5bb, 3, adc eax, strict byte 0 ; VA=006B05D8
c3_at 0xf5be, 2, neg esi ; VA=006B05DB
c3_at 0xf5c0, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B05DD
c3_at 0xf5c2, 3, mov dword [byte ebp - 0xc], eax ; VA=006B05DF
c3_at 0xf5c5, 7, mov dword [byte ebp - 4], strict dword 0x7f7fc99e ; VA=006B05E2
c3_at 0xf5cc, 5, call near 0x705944 ; VA=006B05E9
c3_at 0xf5d1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B05EE
c3_at 0xf5d4, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B05F1
c3_at 0xf5d7, 5, call near 0x739bf8 ; VA=006B05F4
c3_at 0xf5dc, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006B05F9
c3_at 0xf5de, 3, fld dword [byte ebp + 0x10] ; VA=006B05FB
c3_at 0xf5e1, 3, add esp, strict byte -0xc ; VA=006B05FE
c3_at 0xf5e4, 3, db 0xdb,0x3c,0x24 ; VA=006B0601 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf5e7, 1, wait ; VA=006B0604
c3_at 0xf5e8, 5, call near 0x439fbc ; VA=006B0605
c3_at 0xf5ed, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B060A
c3_at 0xf5ef, 2, neg esi ; VA=006B060C
c3_at 0xf5f1, 3, fld dword [byte ebp + 0x10] ; VA=006B060E
c3_at 0xf5f4, 3, add esp, strict byte -0xc ; VA=006B0611
c3_at 0xf5f7, 3, db 0xdb,0x3c,0x24 ; VA=006B0614 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf5fa, 1, wait ; VA=006B0617
c3_at 0xf5fb, 5, call near 0x439fbc ; VA=006B0618
c3_at 0xf600, 2, c3rr 0x2b, eax, esi ; sub eax, esi ; VA=006B061D
c3_at 0xf602, 6, jl near 0x6b072c ; VA=006B061F
c3_at 0xf608, 1, inc eax ; VA=006B0625
c3_at 0xf609, 3, mov dword [byte ebp - 0x10], eax ; VA=006B0626
c3_at 0xf60c, 3, fld dword [byte ebp + 0x10] ; VA=006B0629
c3_at 0xf60f, 3, add esp, strict byte -0xc ; VA=006B062C
c3_at 0xf612, 3, db 0xdb,0x3c,0x24 ; VA=006B062F OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf615, 1, wait ; VA=006B0632
c3_at 0xf616, 5, call near 0x439fbc ; VA=006B0633
c3_at 0xf61b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006B0638
c3_at 0xf61d, 2, neg ebx ; VA=006B063A
c3_at 0xf61f, 3, fld dword [byte ebp + 0x10] ; VA=006B063C
c3_at 0xf622, 3, add esp, strict byte -0xc ; VA=006B063F
c3_at 0xf625, 3, db 0xdb,0x3c,0x24 ; VA=006B0642 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf628, 1, wait ; VA=006B0645
c3_at 0xf629, 5, call near 0x439fbc ; VA=006B0646
c3_at 0xf62e, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=006B064B
c3_at 0xf630, 6, jl near 0x6b071b ; VA=006B064D
c3_at 0xf636, 1, inc eax ; VA=006B0653
c3_at 0xf637, 3, mov dword [byte ebp - 0x14], eax ; VA=006B0654
c3_at 0xf63a, 3, fld dword [byte ebp + 0x10] ; VA=006B0657
c3_at 0xf63d, 2, fmul st0 ; VA=006B065A
c3_at 0xf63f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006B065C
c3_at 0xf641, 2, imul eax ; VA=006B065E
c3_at 0xf643, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006B0660
c3_at 0xf645, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006B0662
c3_at 0xf647, 2, imul eax ; VA=006B0664
c3_at 0xf649, 2, c3rr 0x03, ecx, eax ; add ecx, eax ; VA=006B0666
c3_at 0xf64b, 3, mov dword [byte ebp - 0x18], ecx ; VA=006B0668
c3_at 0xf64e, 3, fild dword [byte ebp - 0x18] ; VA=006B066B
c3_at 0xf651, 2, fcompp ; VA=006B066E
c3_at 0xf653, 2, fnstsw ax ; VA=006B0670
c3_at 0xf655, 1, sahf ; VA=006B0672
c3_at 0xf656, 6, ja near 0x6b0711 ; VA=006B0673
c3_at 0xf65c, 3, mov eax, dword [byte ebp - 8] ; VA=006B0679
c3_at 0xf65f, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B067C
c3_at 0xf661, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B067E
c3_at 0xf664, 3, fild dword [byte ebp - 0x1c] ; VA=006B0681
c3_at 0xf667, 3, add esp, strict byte -4 ; VA=006B0684
c3_at 0xf66a, 3, fstp dword [esp] ; VA=006B0687
c3_at 0xf66d, 1, wait ; VA=006B068A
c3_at 0xf66e, 2, push strict byte 0 ; VA=006B068B
c3_at 0xf670, 6, mov eax, dword [dword edi + 0xd4] ; VA=006B068D
c3_at 0xf676, 1, dec eax ; VA=006B0693
c3_at 0xf677, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0694
c3_at 0xf67a, 3, fild dword [byte ebp - 0x20] ; VA=006B0697
c3_at 0xf67d, 3, add esp, strict byte -4 ; VA=006B069A
c3_at 0xf680, 3, fstp dword [esp] ; VA=006B069D
c3_at 0xf683, 1, wait ; VA=006B06A0
c3_at 0xf684, 5, call near 0x4a6b30 ; VA=006B06A1
c3_at 0xf689, 2, c3rr 0x84, al, al ; test al, al ; VA=006B06A6
c3_at 0xf68b, 2, je short 0x6b0711 ; VA=006B06A8
c3_at 0xf68d, 3, mov eax, dword [byte ebp - 0xc] ; VA=006B06AA
c3_at 0xf690, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=006B06AD
c3_at 0xf692, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B06AF
c3_at 0xf695, 3, fild dword [byte ebp - 0x1c] ; VA=006B06B2
c3_at 0xf698, 3, add esp, strict byte -4 ; VA=006B06B5
c3_at 0xf69b, 3, fstp dword [esp] ; VA=006B06B8
c3_at 0xf69e, 1, wait ; VA=006B06BB
c3_at 0xf69f, 2, push strict byte 0 ; VA=006B06BC
c3_at 0xf6a1, 6, mov eax, dword [dword edi + 0xd8] ; VA=006B06BE
c3_at 0xf6a7, 1, dec eax ; VA=006B06C4
c3_at 0xf6a8, 3, mov dword [byte ebp - 0x20], eax ; VA=006B06C5
c3_at 0xf6ab, 3, fild dword [byte ebp - 0x20] ; VA=006B06C8
c3_at 0xf6ae, 3, add esp, strict byte -4 ; VA=006B06CB
c3_at 0xf6b1, 3, fstp dword [esp] ; VA=006B06CE
c3_at 0xf6b4, 1, wait ; VA=006B06D1
c3_at 0xf6b5, 5, call near 0x4a6b30 ; VA=006B06D2
c3_at 0xf6ba, 2, c3rr 0x84, al, al ; test al, al ; VA=006B06D7
c3_at 0xf6bc, 2, je short 0x6b0711 ; VA=006B06D9
c3_at 0xf6be, 3, mov ecx, dword [byte ebp - 0xc] ; VA=006B06DB
c3_at 0xf6c1, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B06DE
c3_at 0xf6c3, 3, mov edx, dword [byte ebp - 8] ; VA=006B06E0
c3_at 0xf6c6, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B06E3
c3_at 0xf6c8, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B06E5
c3_at 0xf6ce, 5, call near 0x82edcc ; VA=006B06EB
c3_at 0xf6d3, 3, fcomp dword [byte ebp - 4] ; VA=006B06F0
c3_at 0xf6d6, 2, fnstsw ax ; VA=006B06F3
c3_at 0xf6d8, 1, sahf ; VA=006B06F5
c3_at 0xf6d9, 2, jae short 0x6b0711 ; VA=006B06F6
c3_at 0xf6db, 3, mov ecx, dword [byte ebp - 0xc] ; VA=006B06F8
c3_at 0xf6de, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B06FB
c3_at 0xf6e0, 3, mov edx, dword [byte ebp - 8] ; VA=006B06FD
c3_at 0xf6e3, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0700
c3_at 0xf6e5, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0702
c3_at 0xf6eb, 5, call near 0x82edcc ; VA=006B0708
c3_at 0xf6f0, 3, fstp dword [byte ebp - 4] ; VA=006B070D
c3_at 0xf6f3, 1, wait ; VA=006B0710
c3_at 0xf6f4, 1, inc ebx ; VA=006B0711
c3_at 0xf6f5, 3, dec dword [byte ebp - 0x14] ; VA=006B0712
c3_at 0xf6f8, 6, jne near 0x6b0657 ; VA=006B0715
c3_at 0xf6fe, 1, inc esi ; VA=006B071B
c3_at 0xf6ff, 3, dec dword [byte ebp - 0x10] ; VA=006B071C
c3_at 0xf702, 6, jne near 0x6b0629 ; VA=006B071F
c3_at 0xf708, 2, jmp short 0x6b072c ; VA=006B0725
c3_at 0xf70a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B0727
c3_at 0xf70c, 3, mov dword [byte ebp - 4], eax ; VA=006B0729
c3_at 0xf70f, 3, fld dword [byte ebp - 4] ; VA=006B072C
c3_at 0xf712, 1, pop edi ; VA=006B072F
c3_at 0xf713, 1, pop esi ; VA=006B0730
c3_at 0xf714, 1, pop ebx ; VA=006B0731
c3_at 0xf715, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006B0732
c3_at 0xf717, 1, pop ebp ; VA=006B0734
c3_at 0xf718, 3, ret 0xc ; VA=006B0735
c3_at 0xf71b, 1, push ebp ; VA=006B0738
c3_at 0xf71c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006B0739
c3_at 0xf71e, 3, add esp, strict byte -0x20 ; VA=006B073B
c3_at 0xf721, 1, push ebx ; VA=006B073E
c3_at 0xf722, 1, push esi ; VA=006B073F
c3_at 0xf723, 1, push edi ; VA=006B0740
c3_at 0xf724, 3, mov esi, dword [byte ebp + 0xc] ; VA=006B0741
c3_at 0xf727, 3, mov ebx, dword [byte ebp + 8] ; VA=006B0744
c3_at 0xf72a, 5, call near 0x705944 ; VA=006B0747
c3_at 0xf72f, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006B074C
c3_at 0xf733, 6, je near 0x6b0993 ; VA=006B0750
c3_at 0xf739, 3, mov dword [byte ebp - 0x18], ebx ; VA=006B0756
c3_at 0xf73c, 3, fild dword [byte ebp - 0x18] ; VA=006B0759
c3_at 0xf73f, 3, add esp, strict byte -4 ; VA=006B075C
c3_at 0xf742, 3, fstp dword [esp] ; VA=006B075F
c3_at 0xf745, 1, wait ; VA=006B0762
c3_at 0xf746, 5, call near 0x705944 ; VA=006B0763
c3_at 0xf74b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0768
c3_at 0xf74e, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B076B
c3_at 0xf751, 3, mov eax, dword [byte eax + 8] ; VA=006B076E
c3_at 0xf754, 2, neg eax ; VA=006B0771
c3_at 0xf756, 2, sar eax, 1 ; VA=006B0773
c3_at 0xf758, 2, jns short 0x6b077a ; VA=006B0775
c3_at 0xf75a, 3, adc eax, strict byte 0 ; VA=006B0777
c3_at 0xf75d, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B077A
c3_at 0xf760, 3, fild dword [byte ebp - 0x1c] ; VA=006B077D
c3_at 0xf763, 3, add esp, strict byte -4 ; VA=006B0780
c3_at 0xf766, 3, fstp dword [esp] ; VA=006B0783
c3_at 0xf769, 1, wait ; VA=006B0786
c3_at 0xf76a, 5, call near 0x705944 ; VA=006B0787
c3_at 0xf76f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B078C
c3_at 0xf772, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B078F
c3_at 0xf775, 3, mov eax, dword [byte eax + 8] ; VA=006B0792
c3_at 0xf778, 2, sar eax, 1 ; VA=006B0795
c3_at 0xf77a, 2, jns short 0x6b079c ; VA=006B0797
c3_at 0xf77c, 3, adc eax, strict byte 0 ; VA=006B0799
c3_at 0xf77f, 3, mov dword [byte ebp - 0x20], eax ; VA=006B079C
c3_at 0xf782, 3, fild dword [byte ebp - 0x20] ; VA=006B079F
c3_at 0xf785, 3, add esp, strict byte -4 ; VA=006B07A2
c3_at 0xf788, 3, fstp dword [esp] ; VA=006B07A5
c3_at 0xf78b, 1, wait ; VA=006B07A8
c3_at 0xf78c, 5, call near 0x4a6b30 ; VA=006B07A9
c3_at 0xf791, 2, c3rr 0x84, al, al ; test al, al ; VA=006B07AE
c3_at 0xf793, 2, je short 0x6b080e ; VA=006B07B0
c3_at 0xf795, 3, mov dword [byte ebp - 0x18], esi ; VA=006B07B2
c3_at 0xf798, 3, fild dword [byte ebp - 0x18] ; VA=006B07B5
c3_at 0xf79b, 3, add esp, strict byte -4 ; VA=006B07B8
c3_at 0xf79e, 3, fstp dword [esp] ; VA=006B07BB
c3_at 0xf7a1, 1, wait ; VA=006B07BE
c3_at 0xf7a2, 5, call near 0x705944 ; VA=006B07BF
c3_at 0xf7a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B07C4
c3_at 0xf7aa, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B07C7
c3_at 0xf7ad, 3, mov eax, dword [byte eax + 0xc] ; VA=006B07CA
c3_at 0xf7b0, 2, neg eax ; VA=006B07CD
c3_at 0xf7b2, 2, sar eax, 1 ; VA=006B07CF
c3_at 0xf7b4, 2, jns short 0x6b07d6 ; VA=006B07D1
c3_at 0xf7b6, 3, adc eax, strict byte 0 ; VA=006B07D3
c3_at 0xf7b9, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B07D6
c3_at 0xf7bc, 3, fild dword [byte ebp - 0x1c] ; VA=006B07D9
c3_at 0xf7bf, 3, add esp, strict byte -4 ; VA=006B07DC
c3_at 0xf7c2, 3, fstp dword [esp] ; VA=006B07DF
c3_at 0xf7c5, 1, wait ; VA=006B07E2
c3_at 0xf7c6, 5, call near 0x705944 ; VA=006B07E3
c3_at 0xf7cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B07E8
c3_at 0xf7ce, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B07EB
c3_at 0xf7d1, 3, mov eax, dword [byte eax + 0xc] ; VA=006B07EE
c3_at 0xf7d4, 2, sar eax, 1 ; VA=006B07F1
c3_at 0xf7d6, 2, jns short 0x6b07f8 ; VA=006B07F3
c3_at 0xf7d8, 3, adc eax, strict byte 0 ; VA=006B07F5
c3_at 0xf7db, 3, mov dword [byte ebp - 0x20], eax ; VA=006B07F8
c3_at 0xf7de, 3, fild dword [byte ebp - 0x20] ; VA=006B07FB
c3_at 0xf7e1, 3, add esp, strict byte -4 ; VA=006B07FE
c3_at 0xf7e4, 3, fstp dword [esp] ; VA=006B0801
c3_at 0xf7e7, 1, wait ; VA=006B0804
c3_at 0xf7e8, 5, call near 0x4a6b30 ; VA=006B0805
c3_at 0xf7ed, 2, c3rr 0x84, al, al ; test al, al ; VA=006B080A
c3_at 0xf7ef, 2, jne short 0x6b0818 ; VA=006B080C
c3_at 0xf7f1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B080E
c3_at 0xf7f3, 3, mov dword [byte ebp - 4], eax ; VA=006B0810
c3_at 0xf7f6, 5, jmp near 0x6b0998 ; VA=006B0813
c3_at 0xf7fb, 5, call near 0x705944 ; VA=006B0818
c3_at 0xf800, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B081D
c3_at 0xf803, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0820
c3_at 0xf806, 3, mov eax, dword [byte eax + 8] ; VA=006B0823
c3_at 0xf809, 2, sar eax, 1 ; VA=006B0826
c3_at 0xf80b, 2, jns short 0x6b082d ; VA=006B0828
c3_at 0xf80d, 3, adc eax, strict byte 0 ; VA=006B082A
c3_at 0xf810, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=006B082D
c3_at 0xf812, 3, mov dword [byte ebp - 8], ebx ; VA=006B082F
c3_at 0xf815, 5, call near 0x705944 ; VA=006B0832
c3_at 0xf81a, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0837
c3_at 0xf81d, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B083A
c3_at 0xf820, 3, mov eax, dword [byte eax + 0xc] ; VA=006B083D
c3_at 0xf823, 2, sar eax, 1 ; VA=006B0840
c3_at 0xf825, 2, jns short 0x6b0847 ; VA=006B0842
c3_at 0xf827, 3, adc eax, strict byte 0 ; VA=006B0844
c3_at 0xf82a, 2, neg esi ; VA=006B0847
c3_at 0xf82c, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0849
c3_at 0xf82e, 3, mov dword [byte ebp - 0xc], eax ; VA=006B084B
c3_at 0xf831, 7, mov dword [byte ebp - 4], strict dword 0xff7fc99e ; VA=006B084E
c3_at 0xf838, 5, call near 0x705944 ; VA=006B0855
c3_at 0xf83d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B085A
c3_at 0xf840, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B085D
c3_at 0xf843, 5, call near 0x739bf8 ; VA=006B0860
c3_at 0xf848, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006B0865
c3_at 0xf84a, 3, fld dword [byte ebp + 0x10] ; VA=006B0867
c3_at 0xf84d, 3, add esp, strict byte -0xc ; VA=006B086A
c3_at 0xf850, 3, db 0xdb,0x3c,0x24 ; VA=006B086D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf853, 1, wait ; VA=006B0870
c3_at 0xf854, 5, call near 0x439fbc ; VA=006B0871
c3_at 0xf859, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B0876
c3_at 0xf85b, 2, neg esi ; VA=006B0878
c3_at 0xf85d, 3, fld dword [byte ebp + 0x10] ; VA=006B087A
c3_at 0xf860, 3, add esp, strict byte -0xc ; VA=006B087D
c3_at 0xf863, 3, db 0xdb,0x3c,0x24 ; VA=006B0880 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf866, 1, wait ; VA=006B0883
c3_at 0xf867, 5, call near 0x439fbc ; VA=006B0884
c3_at 0xf86c, 2, c3rr 0x2b, eax, esi ; sub eax, esi ; VA=006B0889
c3_at 0xf86e, 6, jl near 0x6b0998 ; VA=006B088B
c3_at 0xf874, 1, inc eax ; VA=006B0891
c3_at 0xf875, 3, mov dword [byte ebp - 0x10], eax ; VA=006B0892
c3_at 0xf878, 3, fld dword [byte ebp + 0x10] ; VA=006B0895
c3_at 0xf87b, 3, add esp, strict byte -0xc ; VA=006B0898
c3_at 0xf87e, 3, db 0xdb,0x3c,0x24 ; VA=006B089B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf881, 1, wait ; VA=006B089E
c3_at 0xf882, 5, call near 0x439fbc ; VA=006B089F
c3_at 0xf887, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006B08A4
c3_at 0xf889, 2, neg ebx ; VA=006B08A6
c3_at 0xf88b, 3, fld dword [byte ebp + 0x10] ; VA=006B08A8
c3_at 0xf88e, 3, add esp, strict byte -0xc ; VA=006B08AB
c3_at 0xf891, 3, db 0xdb,0x3c,0x24 ; VA=006B08AE OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xf894, 1, wait ; VA=006B08B1
c3_at 0xf895, 5, call near 0x439fbc ; VA=006B08B2
c3_at 0xf89a, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=006B08B7
c3_at 0xf89c, 6, jl near 0x6b0987 ; VA=006B08B9
c3_at 0xf8a2, 1, inc eax ; VA=006B08BF
c3_at 0xf8a3, 3, mov dword [byte ebp - 0x14], eax ; VA=006B08C0
c3_at 0xf8a6, 3, fld dword [byte ebp + 0x10] ; VA=006B08C3
c3_at 0xf8a9, 2, fmul st0 ; VA=006B08C6
c3_at 0xf8ab, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006B08C8
c3_at 0xf8ad, 2, imul eax ; VA=006B08CA
c3_at 0xf8af, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006B08CC
c3_at 0xf8b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006B08CE
c3_at 0xf8b3, 2, imul eax ; VA=006B08D0
c3_at 0xf8b5, 2, c3rr 0x03, ecx, eax ; add ecx, eax ; VA=006B08D2
c3_at 0xf8b7, 3, mov dword [byte ebp - 0x18], ecx ; VA=006B08D4
c3_at 0xf8ba, 3, fild dword [byte ebp - 0x18] ; VA=006B08D7
c3_at 0xf8bd, 2, fcompp ; VA=006B08DA
c3_at 0xf8bf, 2, fnstsw ax ; VA=006B08DC
c3_at 0xf8c1, 1, sahf ; VA=006B08DE
c3_at 0xf8c2, 6, ja near 0x6b097d ; VA=006B08DF
c3_at 0xf8c8, 3, mov eax, dword [byte ebp - 8] ; VA=006B08E5
c3_at 0xf8cb, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B08E8
c3_at 0xf8cd, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B08EA
c3_at 0xf8d0, 3, fild dword [byte ebp - 0x1c] ; VA=006B08ED
c3_at 0xf8d3, 3, add esp, strict byte -4 ; VA=006B08F0
c3_at 0xf8d6, 3, fstp dword [esp] ; VA=006B08F3
c3_at 0xf8d9, 1, wait ; VA=006B08F6
c3_at 0xf8da, 2, push strict byte 0 ; VA=006B08F7
c3_at 0xf8dc, 6, mov eax, dword [dword edi + 0xd4] ; VA=006B08F9
c3_at 0xf8e2, 1, dec eax ; VA=006B08FF
c3_at 0xf8e3, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0900
c3_at 0xf8e6, 3, fild dword [byte ebp - 0x20] ; VA=006B0903
c3_at 0xf8e9, 3, add esp, strict byte -4 ; VA=006B0906
c3_at 0xf8ec, 3, fstp dword [esp] ; VA=006B0909
c3_at 0xf8ef, 1, wait ; VA=006B090C
c3_at 0xf8f0, 5, call near 0x4a6b30 ; VA=006B090D
c3_at 0xf8f5, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0912
c3_at 0xf8f7, 2, je short 0x6b097d ; VA=006B0914
c3_at 0xf8f9, 3, mov eax, dword [byte ebp - 0xc] ; VA=006B0916
c3_at 0xf8fc, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=006B0919
c3_at 0xf8fe, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B091B
c3_at 0xf901, 3, fild dword [byte ebp - 0x1c] ; VA=006B091E
c3_at 0xf904, 3, add esp, strict byte -4 ; VA=006B0921
c3_at 0xf907, 3, fstp dword [esp] ; VA=006B0924
c3_at 0xf90a, 1, wait ; VA=006B0927
c3_at 0xf90b, 2, push strict byte 0 ; VA=006B0928
c3_at 0xf90d, 6, mov eax, dword [dword edi + 0xd8] ; VA=006B092A
c3_at 0xf913, 1, dec eax ; VA=006B0930
c3_at 0xf914, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0931
c3_at 0xf917, 3, fild dword [byte ebp - 0x20] ; VA=006B0934
c3_at 0xf91a, 3, add esp, strict byte -4 ; VA=006B0937
c3_at 0xf91d, 3, fstp dword [esp] ; VA=006B093A
c3_at 0xf920, 1, wait ; VA=006B093D
c3_at 0xf921, 5, call near 0x4a6b30 ; VA=006B093E
c3_at 0xf926, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0943
c3_at 0xf928, 2, je short 0x6b097d ; VA=006B0945
c3_at 0xf92a, 3, mov ecx, dword [byte ebp - 0xc] ; VA=006B0947
c3_at 0xf92d, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B094A
c3_at 0xf92f, 3, mov edx, dword [byte ebp - 8] ; VA=006B094C
c3_at 0xf932, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B094F
c3_at 0xf934, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0951
c3_at 0xf93a, 5, call near 0x82edcc ; VA=006B0957
c3_at 0xf93f, 3, fcomp dword [byte ebp - 4] ; VA=006B095C
c3_at 0xf942, 2, fnstsw ax ; VA=006B095F
c3_at 0xf944, 1, sahf ; VA=006B0961
c3_at 0xf945, 2, jbe short 0x6b097d ; VA=006B0962
c3_at 0xf947, 3, mov ecx, dword [byte ebp - 0xc] ; VA=006B0964
c3_at 0xf94a, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0967
c3_at 0xf94c, 3, mov edx, dword [byte ebp - 8] ; VA=006B0969
c3_at 0xf94f, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B096C
c3_at 0xf951, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B096E
c3_at 0xf957, 5, call near 0x82edcc ; VA=006B0974
c3_at 0xf95c, 3, fstp dword [byte ebp - 4] ; VA=006B0979
c3_at 0xf95f, 1, wait ; VA=006B097C
c3_at 0xf960, 1, inc ebx ; VA=006B097D
c3_at 0xf961, 3, dec dword [byte ebp - 0x14] ; VA=006B097E
c3_at 0xf964, 6, jne near 0x6b08c3 ; VA=006B0981
c3_at 0xf96a, 1, inc esi ; VA=006B0987
c3_at 0xf96b, 3, dec dword [byte ebp - 0x10] ; VA=006B0988
c3_at 0xf96e, 6, jne near 0x6b0895 ; VA=006B098B
c3_at 0xf974, 2, jmp short 0x6b0998 ; VA=006B0991
c3_at 0xf976, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B0993
c3_at 0xf978, 3, mov dword [byte ebp - 4], eax ; VA=006B0995
c3_at 0xf97b, 3, fld dword [byte ebp - 4] ; VA=006B0998
c3_at 0xf97e, 1, pop edi ; VA=006B099B
c3_at 0xf97f, 1, pop esi ; VA=006B099C
c3_at 0xf980, 1, pop ebx ; VA=006B099D
c3_at 0xf981, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006B099E
c3_at 0xf983, 1, pop ebp ; VA=006B09A0
c3_at 0xf984, 3, ret 0xc ; VA=006B09A1
c3_at 0xf987, 1, push ebp ; VA=006B09A4
c3_at 0xf988, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006B09A5
c3_at 0xf98a, 3, add esp, strict byte -0x1c ; VA=006B09A7
c3_at 0xf98d, 1, push ebx ; VA=006B09AA
c3_at 0xf98e, 1, push esi ; VA=006B09AB
c3_at 0xf98f, 1, push edi ; VA=006B09AC
c3_at 0xf990, 3, mov esi, dword [byte ebp + 0xc] ; VA=006B09AD
c3_at 0xf993, 3, mov ebx, dword [byte ebp + 8] ; VA=006B09B0
c3_at 0xf996, 5, call near 0x705944 ; VA=006B09B3
c3_at 0xf99b, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006B09B8
c3_at 0xf99f, 6, je near 0x6b0c55 ; VA=006B09BC
c3_at 0xf9a5, 3, mov dword [byte ebp - 0x14], ebx ; VA=006B09C2
c3_at 0xf9a8, 3, fild dword [byte ebp - 0x14] ; VA=006B09C5
c3_at 0xf9ab, 3, add esp, strict byte -4 ; VA=006B09C8
c3_at 0xf9ae, 3, fstp dword [esp] ; VA=006B09CB
c3_at 0xf9b1, 1, wait ; VA=006B09CE
c3_at 0xf9b2, 5, call near 0x705944 ; VA=006B09CF
c3_at 0xf9b7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B09D4
c3_at 0xf9ba, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B09D7
c3_at 0xf9bd, 3, mov eax, dword [byte eax + 8] ; VA=006B09DA
c3_at 0xf9c0, 2, neg eax ; VA=006B09DD
c3_at 0xf9c2, 2, sar eax, 1 ; VA=006B09DF
c3_at 0xf9c4, 2, jns short 0x6b09e6 ; VA=006B09E1
c3_at 0xf9c6, 3, adc eax, strict byte 0 ; VA=006B09E3
c3_at 0xf9c9, 3, mov dword [byte ebp - 0x18], eax ; VA=006B09E6
c3_at 0xf9cc, 3, fild dword [byte ebp - 0x18] ; VA=006B09E9
c3_at 0xf9cf, 3, add esp, strict byte -4 ; VA=006B09EC
c3_at 0xf9d2, 3, fstp dword [esp] ; VA=006B09EF
c3_at 0xf9d5, 1, wait ; VA=006B09F2
c3_at 0xf9d6, 5, call near 0x705944 ; VA=006B09F3
c3_at 0xf9db, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B09F8
c3_at 0xf9de, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B09FB
c3_at 0xf9e1, 3, mov eax, dword [byte eax + 8] ; VA=006B09FE
c3_at 0xf9e4, 2, sar eax, 1 ; VA=006B0A01
c3_at 0xf9e6, 2, jns short 0x6b0a08 ; VA=006B0A03
c3_at 0xf9e8, 3, adc eax, strict byte 0 ; VA=006B0A05
c3_at 0xf9eb, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B0A08
c3_at 0xf9ee, 3, fild dword [byte ebp - 0x1c] ; VA=006B0A0B
c3_at 0xf9f1, 3, add esp, strict byte -4 ; VA=006B0A0E
c3_at 0xf9f4, 3, fstp dword [esp] ; VA=006B0A11
c3_at 0xf9f7, 1, wait ; VA=006B0A14
c3_at 0xf9f8, 5, call near 0x4a6b30 ; VA=006B0A15
c3_at 0xf9fd, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0A1A
c3_at 0xf9ff, 2, je short 0x6b0a7a ; VA=006B0A1C
c3_at 0xfa01, 3, mov dword [byte ebp - 0x14], esi ; VA=006B0A1E
c3_at 0xfa04, 3, fild dword [byte ebp - 0x14] ; VA=006B0A21
c3_at 0xfa07, 3, add esp, strict byte -4 ; VA=006B0A24
c3_at 0xfa0a, 3, fstp dword [esp] ; VA=006B0A27
c3_at 0xfa0d, 1, wait ; VA=006B0A2A
c3_at 0xfa0e, 5, call near 0x705944 ; VA=006B0A2B
c3_at 0xfa13, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0A30
c3_at 0xfa16, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0A33
c3_at 0xfa19, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0A36
c3_at 0xfa1c, 2, neg eax ; VA=006B0A39
c3_at 0xfa1e, 2, sar eax, 1 ; VA=006B0A3B
c3_at 0xfa20, 2, jns short 0x6b0a42 ; VA=006B0A3D
c3_at 0xfa22, 3, adc eax, strict byte 0 ; VA=006B0A3F
c3_at 0xfa25, 3, mov dword [byte ebp - 0x18], eax ; VA=006B0A42
c3_at 0xfa28, 3, fild dword [byte ebp - 0x18] ; VA=006B0A45
c3_at 0xfa2b, 3, add esp, strict byte -4 ; VA=006B0A48
c3_at 0xfa2e, 3, fstp dword [esp] ; VA=006B0A4B
c3_at 0xfa31, 1, wait ; VA=006B0A4E
c3_at 0xfa32, 5, call near 0x705944 ; VA=006B0A4F
c3_at 0xfa37, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0A54
c3_at 0xfa3a, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0A57
c3_at 0xfa3d, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0A5A
c3_at 0xfa40, 2, sar eax, 1 ; VA=006B0A5D
c3_at 0xfa42, 2, jns short 0x6b0a64 ; VA=006B0A5F
c3_at 0xfa44, 3, adc eax, strict byte 0 ; VA=006B0A61
c3_at 0xfa47, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B0A64
c3_at 0xfa4a, 3, fild dword [byte ebp - 0x1c] ; VA=006B0A67
c3_at 0xfa4d, 3, add esp, strict byte -4 ; VA=006B0A6A
c3_at 0xfa50, 3, fstp dword [esp] ; VA=006B0A6D
c3_at 0xfa53, 1, wait ; VA=006B0A70
c3_at 0xfa54, 5, call near 0x4a6b30 ; VA=006B0A71
c3_at 0xfa59, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0A76
c3_at 0xfa5b, 2, jne short 0x6b0a8d ; VA=006B0A78
c3_at 0xfa5d, 3, mov eax, dword [byte ebp + 0x14] ; VA=006B0A7A
c3_at 0xfa60, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006B0A7D
c3_at 0xfa62, 2, mov dword [eax], edx ; VA=006B0A7F
c3_at 0xfa64, 3, mov eax, dword [byte ebp + 0x18] ; VA=006B0A81
c3_at 0xfa67, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006B0A84
c3_at 0xfa69, 2, mov dword [eax], edx ; VA=006B0A86
c3_at 0xfa6b, 5, jmp near 0x6b0c63 ; VA=006B0A88
c3_at 0xfa70, 5, call near 0x705944 ; VA=006B0A8D
c3_at 0xfa75, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0A92
c3_at 0xfa78, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0A95
c3_at 0xfa7b, 3, mov eax, dword [byte eax + 8] ; VA=006B0A98
c3_at 0xfa7e, 2, sar eax, 1 ; VA=006B0A9B
c3_at 0xfa80, 2, jns short 0x6b0aa2 ; VA=006B0A9D
c3_at 0xfa82, 3, adc eax, strict byte 0 ; VA=006B0A9F
c3_at 0xfa85, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=006B0AA2
c3_at 0xfa87, 3, mov dword [byte ebp - 4], ebx ; VA=006B0AA4
c3_at 0xfa8a, 5, call near 0x705944 ; VA=006B0AA7
c3_at 0xfa8f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0AAC
c3_at 0xfa92, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0AAF
c3_at 0xfa95, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0AB2
c3_at 0xfa98, 2, sar eax, 1 ; VA=006B0AB5
c3_at 0xfa9a, 2, jns short 0x6b0abc ; VA=006B0AB7
c3_at 0xfa9c, 3, adc eax, strict byte 0 ; VA=006B0AB9
c3_at 0xfa9f, 2, neg esi ; VA=006B0ABC
c3_at 0xfaa1, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0ABE
c3_at 0xfaa3, 3, mov dword [byte ebp - 8], eax ; VA=006B0AC0
c3_at 0xfaa6, 3, mov eax, dword [byte ebp + 0x18] ; VA=006B0AC3
c3_at 0xfaa9, 6, mov dword [eax], strict dword 0xff7fc99e ; VA=006B0AC6
c3_at 0xfaaf, 3, mov eax, dword [byte ebp + 0x14] ; VA=006B0ACC
c3_at 0xfab2, 6, mov dword [eax], strict dword 0x7f7fc99e ; VA=006B0ACF
c3_at 0xfab8, 5, call near 0x705944 ; VA=006B0AD5
c3_at 0xfabd, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0ADA
c3_at 0xfac0, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0ADD
c3_at 0xfac3, 5, call near 0x739bf8 ; VA=006B0AE0
c3_at 0xfac8, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006B0AE5
c3_at 0xfaca, 3, fld dword [byte ebp + 0x10] ; VA=006B0AE7
c3_at 0xfacd, 3, add esp, strict byte -0xc ; VA=006B0AEA
c3_at 0xfad0, 3, db 0xdb,0x3c,0x24 ; VA=006B0AED OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfad3, 1, wait ; VA=006B0AF0
c3_at 0xfad4, 5, call near 0x439fbc ; VA=006B0AF1
c3_at 0xfad9, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B0AF6
c3_at 0xfadb, 2, neg esi ; VA=006B0AF8
c3_at 0xfadd, 3, fld dword [byte ebp + 0x10] ; VA=006B0AFA
c3_at 0xfae0, 3, add esp, strict byte -0xc ; VA=006B0AFD
c3_at 0xfae3, 3, db 0xdb,0x3c,0x24 ; VA=006B0B00 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfae6, 1, wait ; VA=006B0B03
c3_at 0xfae7, 5, call near 0x439fbc ; VA=006B0B04
c3_at 0xfaec, 2, c3rr 0x2b, eax, esi ; sub eax, esi ; VA=006B0B09
c3_at 0xfaee, 6, jl near 0x6b0c63 ; VA=006B0B0B
c3_at 0xfaf4, 1, inc eax ; VA=006B0B11
c3_at 0xfaf5, 3, mov dword [byte ebp - 0xc], eax ; VA=006B0B12
c3_at 0xfaf8, 3, fld dword [byte ebp + 0x10] ; VA=006B0B15
c3_at 0xfafb, 3, add esp, strict byte -0xc ; VA=006B0B18
c3_at 0xfafe, 3, db 0xdb,0x3c,0x24 ; VA=006B0B1B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfb01, 1, wait ; VA=006B0B1E
c3_at 0xfb02, 5, call near 0x439fbc ; VA=006B0B1F
c3_at 0xfb07, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006B0B24
c3_at 0xfb09, 2, neg ebx ; VA=006B0B26
c3_at 0xfb0b, 3, fld dword [byte ebp + 0x10] ; VA=006B0B28
c3_at 0xfb0e, 3, add esp, strict byte -0xc ; VA=006B0B2B
c3_at 0xfb11, 3, db 0xdb,0x3c,0x24 ; VA=006B0B2E OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfb14, 1, wait ; VA=006B0B31
c3_at 0xfb15, 5, call near 0x439fbc ; VA=006B0B32
c3_at 0xfb1a, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=006B0B37
c3_at 0xfb1c, 6, jl near 0x6b0c49 ; VA=006B0B39
c3_at 0xfb22, 1, inc eax ; VA=006B0B3F
c3_at 0xfb23, 3, mov dword [byte ebp - 0x10], eax ; VA=006B0B40
c3_at 0xfb26, 3, fld dword [byte ebp + 0x10] ; VA=006B0B43
c3_at 0xfb29, 2, fmul st0 ; VA=006B0B46
c3_at 0xfb2b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006B0B48
c3_at 0xfb2d, 2, imul eax ; VA=006B0B4A
c3_at 0xfb2f, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006B0B4C
c3_at 0xfb31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006B0B4E
c3_at 0xfb33, 2, imul eax ; VA=006B0B50
c3_at 0xfb35, 2, c3rr 0x03, ecx, eax ; add ecx, eax ; VA=006B0B52
c3_at 0xfb37, 3, mov dword [byte ebp - 0x14], ecx ; VA=006B0B54
c3_at 0xfb3a, 3, fild dword [byte ebp - 0x14] ; VA=006B0B57
c3_at 0xfb3d, 2, fcompp ; VA=006B0B5A
c3_at 0xfb3f, 2, fnstsw ax ; VA=006B0B5C
c3_at 0xfb41, 1, sahf ; VA=006B0B5E
c3_at 0xfb42, 6, ja near 0x6b0c3f ; VA=006B0B5F
c3_at 0xfb48, 3, mov eax, dword [byte ebp - 4] ; VA=006B0B65
c3_at 0xfb4b, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0B68
c3_at 0xfb4d, 3, mov dword [byte ebp - 0x18], eax ; VA=006B0B6A
c3_at 0xfb50, 3, fild dword [byte ebp - 0x18] ; VA=006B0B6D
c3_at 0xfb53, 3, add esp, strict byte -4 ; VA=006B0B70
c3_at 0xfb56, 3, fstp dword [esp] ; VA=006B0B73
c3_at 0xfb59, 1, wait ; VA=006B0B76
c3_at 0xfb5a, 2, push strict byte 0 ; VA=006B0B77
c3_at 0xfb5c, 6, mov eax, dword [dword edi + 0xd4] ; VA=006B0B79
c3_at 0xfb62, 1, dec eax ; VA=006B0B7F
c3_at 0xfb63, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B0B80
c3_at 0xfb66, 3, fild dword [byte ebp - 0x1c] ; VA=006B0B83
c3_at 0xfb69, 3, add esp, strict byte -4 ; VA=006B0B86
c3_at 0xfb6c, 3, fstp dword [esp] ; VA=006B0B89
c3_at 0xfb6f, 1, wait ; VA=006B0B8C
c3_at 0xfb70, 5, call near 0x4a6b30 ; VA=006B0B8D
c3_at 0xfb75, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0B92
c3_at 0xfb77, 6, je near 0x6b0c3f ; VA=006B0B94
c3_at 0xfb7d, 3, mov eax, dword [byte ebp - 8] ; VA=006B0B9A
c3_at 0xfb80, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=006B0B9D
c3_at 0xfb82, 3, mov dword [byte ebp - 0x18], eax ; VA=006B0B9F
c3_at 0xfb85, 3, fild dword [byte ebp - 0x18] ; VA=006B0BA2
c3_at 0xfb88, 3, add esp, strict byte -4 ; VA=006B0BA5
c3_at 0xfb8b, 3, fstp dword [esp] ; VA=006B0BA8
c3_at 0xfb8e, 1, wait ; VA=006B0BAB
c3_at 0xfb8f, 2, push strict byte 0 ; VA=006B0BAC
c3_at 0xfb91, 6, mov eax, dword [dword edi + 0xd8] ; VA=006B0BAE
c3_at 0xfb97, 1, dec eax ; VA=006B0BB4
c3_at 0xfb98, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B0BB5
c3_at 0xfb9b, 3, fild dword [byte ebp - 0x1c] ; VA=006B0BB8
c3_at 0xfb9e, 3, add esp, strict byte -4 ; VA=006B0BBB
c3_at 0xfba1, 3, fstp dword [esp] ; VA=006B0BBE
c3_at 0xfba4, 1, wait ; VA=006B0BC1
c3_at 0xfba5, 5, call near 0x4a6b30 ; VA=006B0BC2
c3_at 0xfbaa, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0BC7
c3_at 0xfbac, 2, je short 0x6b0c3f ; VA=006B0BC9
c3_at 0xfbae, 3, mov ecx, dword [byte ebp - 8] ; VA=006B0BCB
c3_at 0xfbb1, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0BCE
c3_at 0xfbb3, 3, mov edx, dword [byte ebp - 4] ; VA=006B0BD0
c3_at 0xfbb6, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0BD3
c3_at 0xfbb8, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0BD5
c3_at 0xfbbe, 5, call near 0x82edcc ; VA=006B0BDB
c3_at 0xfbc3, 3, mov eax, dword [byte ebp + 0x18] ; VA=006B0BE0
c3_at 0xfbc6, 2, fcomp dword [eax] ; VA=006B0BE3
c3_at 0xfbc8, 2, fnstsw ax ; VA=006B0BE5
c3_at 0xfbca, 1, sahf ; VA=006B0BE7
c3_at 0xfbcb, 2, jbe short 0x6b0c05 ; VA=006B0BE8
c3_at 0xfbcd, 3, mov ecx, dword [byte ebp - 8] ; VA=006B0BEA
c3_at 0xfbd0, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0BED
c3_at 0xfbd2, 3, mov edx, dword [byte ebp - 4] ; VA=006B0BEF
c3_at 0xfbd5, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0BF2
c3_at 0xfbd7, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0BF4
c3_at 0xfbdd, 5, call near 0x82edcc ; VA=006B0BFA
c3_at 0xfbe2, 3, mov eax, dword [byte ebp + 0x18] ; VA=006B0BFF
c3_at 0xfbe5, 2, fstp dword [eax] ; VA=006B0C02
c3_at 0xfbe7, 1, wait ; VA=006B0C04
c3_at 0xfbe8, 3, mov ecx, dword [byte ebp - 8] ; VA=006B0C05
c3_at 0xfbeb, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0C08
c3_at 0xfbed, 3, mov edx, dword [byte ebp - 4] ; VA=006B0C0A
c3_at 0xfbf0, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0C0D
c3_at 0xfbf2, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0C0F
c3_at 0xfbf8, 5, call near 0x82edcc ; VA=006B0C15
c3_at 0xfbfd, 3, mov eax, dword [byte ebp + 0x14] ; VA=006B0C1A
c3_at 0xfc00, 2, fcomp dword [eax] ; VA=006B0C1D
c3_at 0xfc02, 2, fnstsw ax ; VA=006B0C1F
c3_at 0xfc04, 1, sahf ; VA=006B0C21
c3_at 0xfc05, 2, jae short 0x6b0c3f ; VA=006B0C22
c3_at 0xfc07, 3, mov ecx, dword [byte ebp - 8] ; VA=006B0C24
c3_at 0xfc0a, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0C27
c3_at 0xfc0c, 3, mov edx, dword [byte ebp - 4] ; VA=006B0C29
c3_at 0xfc0f, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0C2C
c3_at 0xfc11, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0C2E
c3_at 0xfc17, 5, call near 0x82edcc ; VA=006B0C34
c3_at 0xfc1c, 3, mov eax, dword [byte ebp + 0x14] ; VA=006B0C39
c3_at 0xfc1f, 2, fstp dword [eax] ; VA=006B0C3C
c3_at 0xfc21, 1, wait ; VA=006B0C3E
c3_at 0xfc22, 1, inc ebx ; VA=006B0C3F
c3_at 0xfc23, 3, dec dword [byte ebp - 0x10] ; VA=006B0C40
c3_at 0xfc26, 6, jne near 0x6b0b43 ; VA=006B0C43
c3_at 0xfc2c, 1, inc esi ; VA=006B0C49
c3_at 0xfc2d, 3, dec dword [byte ebp - 0xc] ; VA=006B0C4A
c3_at 0xfc30, 6, jne near 0x6b0b15 ; VA=006B0C4D
c3_at 0xfc36, 2, jmp short 0x6b0c63 ; VA=006B0C53
c3_at 0xfc38, 3, mov eax, dword [byte ebp + 0x14] ; VA=006B0C55
c3_at 0xfc3b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006B0C58
c3_at 0xfc3d, 2, mov dword [eax], edx ; VA=006B0C5A
c3_at 0xfc3f, 3, mov eax, dword [byte ebp + 0x18] ; VA=006B0C5C
c3_at 0xfc42, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006B0C5F
c3_at 0xfc44, 2, mov dword [eax], edx ; VA=006B0C61
c3_at 0xfc46, 1, pop edi ; VA=006B0C63
c3_at 0xfc47, 1, pop esi ; VA=006B0C64
c3_at 0xfc48, 1, pop ebx ; VA=006B0C65
c3_at 0xfc49, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006B0C66
c3_at 0xfc4b, 1, pop ebp ; VA=006B0C68
c3_at 0xfc4c, 3, ret 0x14 ; VA=006B0C69
c3_at 0xfc4f, 1, push ebp ; VA=006B0C6C
c3_at 0xfc50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006B0C6D
c3_at 0xfc52, 3, add esp, strict byte -0x54 ; VA=006B0C6F
c3_at 0xfc55, 1, push ebx ; VA=006B0C72
c3_at 0xfc56, 1, push esi ; VA=006B0C73
c3_at 0xfc57, 1, push edi ; VA=006B0C74
c3_at 0xfc58, 3, mov esi, dword [byte ebp + 0xc] ; VA=006B0C75
c3_at 0xfc5b, 3, mov ebx, dword [byte ebp + 8] ; VA=006B0C78
c3_at 0xfc5e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B0C7B
c3_at 0xfc60, 3, mov dword [byte ebp - 4], eax ; VA=006B0C7D
c3_at 0xfc63, 5, call near 0x705944 ; VA=006B0C80
c3_at 0xfc68, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=006B0C85
c3_at 0xfc6c, 6, je near 0x6b109d ; VA=006B0C89
c3_at 0xfc72, 3, mov dword [byte ebp - 0x40], ebx ; VA=006B0C8F
c3_at 0xfc75, 3, fild dword [byte ebp - 0x40] ; VA=006B0C92
c3_at 0xfc78, 3, add esp, strict byte -4 ; VA=006B0C95
c3_at 0xfc7b, 3, fstp dword [esp] ; VA=006B0C98
c3_at 0xfc7e, 1, wait ; VA=006B0C9B
c3_at 0xfc7f, 5, call near 0x705944 ; VA=006B0C9C
c3_at 0xfc84, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0CA1
c3_at 0xfc87, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0CA4
c3_at 0xfc8a, 3, mov eax, dword [byte eax + 8] ; VA=006B0CA7
c3_at 0xfc8d, 2, neg eax ; VA=006B0CAA
c3_at 0xfc8f, 2, sar eax, 1 ; VA=006B0CAC
c3_at 0xfc91, 2, jns short 0x6b0cb3 ; VA=006B0CAE
c3_at 0xfc93, 3, adc eax, strict byte 0 ; VA=006B0CB0
c3_at 0xfc96, 3, mov dword [byte ebp - 0x44], eax ; VA=006B0CB3
c3_at 0xfc99, 3, fild dword [byte ebp - 0x44] ; VA=006B0CB6
c3_at 0xfc9c, 3, add esp, strict byte -4 ; VA=006B0CB9
c3_at 0xfc9f, 3, fstp dword [esp] ; VA=006B0CBC
c3_at 0xfca2, 1, wait ; VA=006B0CBF
c3_at 0xfca3, 5, call near 0x705944 ; VA=006B0CC0
c3_at 0xfca8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0CC5
c3_at 0xfcab, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0CC8
c3_at 0xfcae, 3, mov eax, dword [byte eax + 8] ; VA=006B0CCB
c3_at 0xfcb1, 2, sar eax, 1 ; VA=006B0CCE
c3_at 0xfcb3, 2, jns short 0x6b0cd5 ; VA=006B0CD0
c3_at 0xfcb5, 3, adc eax, strict byte 0 ; VA=006B0CD2
c3_at 0xfcb8, 3, mov dword [byte ebp - 0x48], eax ; VA=006B0CD5
c3_at 0xfcbb, 3, fild dword [byte ebp - 0x48] ; VA=006B0CD8
c3_at 0xfcbe, 3, add esp, strict byte -4 ; VA=006B0CDB
c3_at 0xfcc1, 3, fstp dword [esp] ; VA=006B0CDE
c3_at 0xfcc4, 1, wait ; VA=006B0CE1
c3_at 0xfcc5, 5, call near 0x4a6b30 ; VA=006B0CE2
c3_at 0xfcca, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0CE7
c3_at 0xfccc, 6, je near 0x6b109d ; VA=006B0CE9
c3_at 0xfcd2, 3, mov dword [byte ebp - 0x40], esi ; VA=006B0CEF
c3_at 0xfcd5, 3, fild dword [byte ebp - 0x40] ; VA=006B0CF2
c3_at 0xfcd8, 3, add esp, strict byte -4 ; VA=006B0CF5
c3_at 0xfcdb, 3, fstp dword [esp] ; VA=006B0CF8
c3_at 0xfcde, 1, wait ; VA=006B0CFB
c3_at 0xfcdf, 5, call near 0x705944 ; VA=006B0CFC
c3_at 0xfce4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0D01
c3_at 0xfce7, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0D04
c3_at 0xfcea, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0D07
c3_at 0xfced, 2, neg eax ; VA=006B0D0A
c3_at 0xfcef, 2, sar eax, 1 ; VA=006B0D0C
c3_at 0xfcf1, 2, jns short 0x6b0d13 ; VA=006B0D0E
c3_at 0xfcf3, 3, adc eax, strict byte 0 ; VA=006B0D10
c3_at 0xfcf6, 3, mov dword [byte ebp - 0x44], eax ; VA=006B0D13
c3_at 0xfcf9, 3, fild dword [byte ebp - 0x44] ; VA=006B0D16
c3_at 0xfcfc, 3, add esp, strict byte -4 ; VA=006B0D19
c3_at 0xfcff, 3, fstp dword [esp] ; VA=006B0D1C
c3_at 0xfd02, 1, wait ; VA=006B0D1F
c3_at 0xfd03, 5, call near 0x705944 ; VA=006B0D20
c3_at 0xfd08, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0D25
c3_at 0xfd0b, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0D28
c3_at 0xfd0e, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0D2B
c3_at 0xfd11, 2, sar eax, 1 ; VA=006B0D2E
c3_at 0xfd13, 2, jns short 0x6b0d35 ; VA=006B0D30
c3_at 0xfd15, 3, adc eax, strict byte 0 ; VA=006B0D32
c3_at 0xfd18, 3, mov dword [byte ebp - 0x48], eax ; VA=006B0D35
c3_at 0xfd1b, 3, fild dword [byte ebp - 0x48] ; VA=006B0D38
c3_at 0xfd1e, 3, add esp, strict byte -4 ; VA=006B0D3B
c3_at 0xfd21, 3, fstp dword [esp] ; VA=006B0D3E
c3_at 0xfd24, 1, wait ; VA=006B0D41
c3_at 0xfd25, 5, call near 0x4a6b30 ; VA=006B0D42
c3_at 0xfd2a, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0D47
c3_at 0xfd2c, 6, je near 0x6b109d ; VA=006B0D49
c3_at 0xfd32, 5, call near 0x705944 ; VA=006B0D4F
c3_at 0xfd37, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0D54
c3_at 0xfd3a, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0D57
c3_at 0xfd3d, 3, mov eax, dword [byte eax + 8] ; VA=006B0D5A
c3_at 0xfd40, 2, sar eax, 1 ; VA=006B0D5D
c3_at 0xfd42, 2, jns short 0x6b0d64 ; VA=006B0D5F
c3_at 0xfd44, 3, adc eax, strict byte 0 ; VA=006B0D61
c3_at 0xfd47, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=006B0D64
c3_at 0xfd49, 3, mov dword [byte ebp - 0x18], ebx ; VA=006B0D66
c3_at 0xfd4c, 5, call near 0x705944 ; VA=006B0D69
c3_at 0xfd51, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0D6E
c3_at 0xfd54, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0D71
c3_at 0xfd57, 3, mov eax, dword [byte eax + 0xc] ; VA=006B0D74
c3_at 0xfd5a, 2, sar eax, 1 ; VA=006B0D77
c3_at 0xfd5c, 2, jns short 0x6b0d7e ; VA=006B0D79
c3_at 0xfd5e, 3, adc eax, strict byte 0 ; VA=006B0D7B
c3_at 0xfd61, 2, neg esi ; VA=006B0D7E
c3_at 0xfd63, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0D80
c3_at 0xfd65, 3, mov dword [byte ebp - 0x1c], eax ; VA=006B0D82
c3_at 0xfd68, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006B0D85
c3_at 0xfd6a, 3, mov dword [byte ebp - 0x14], eax ; VA=006B0D87
c3_at 0xfd6d, 5, call near 0x705944 ; VA=006B0D8A
c3_at 0xfd72, 3, mov eax, dword [byte eax + 0x4c] ; VA=006B0D8F
c3_at 0xfd75, 3, mov eax, dword [byte eax + 0x5c] ; VA=006B0D92
c3_at 0xfd78, 5, call near 0x739bf8 ; VA=006B0D95
c3_at 0xfd7d, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006B0D9A
c3_at 0xfd7f, 3, fld dword [byte ebp + 0x10] ; VA=006B0D9C
c3_at 0xfd82, 3, add esp, strict byte -0xc ; VA=006B0D9F
c3_at 0xfd85, 3, db 0xdb,0x3c,0x24 ; VA=006B0DA2 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfd88, 1, wait ; VA=006B0DA5
c3_at 0xfd89, 5, call near 0x439fbc ; VA=006B0DA6
c3_at 0xfd8e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006B0DAB
c3_at 0xfd90, 2, neg esi ; VA=006B0DAD
c3_at 0xfd92, 3, fld dword [byte ebp + 0x10] ; VA=006B0DAF
c3_at 0xfd95, 3, add esp, strict byte -0xc ; VA=006B0DB2
c3_at 0xfd98, 3, db 0xdb,0x3c,0x24 ; VA=006B0DB5 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfd9b, 1, wait ; VA=006B0DB8
c3_at 0xfd9c, 5, call near 0x439fbc ; VA=006B0DB9
c3_at 0xfda1, 2, c3rr 0x2b, eax, esi ; sub eax, esi ; VA=006B0DBE
c3_at 0xfda3, 6, jl near 0x6b108d ; VA=006B0DC0
c3_at 0xfda9, 1, inc eax ; VA=006B0DC6
c3_at 0xfdaa, 3, mov dword [byte ebp - 0x20], eax ; VA=006B0DC7
c3_at 0xfdad, 3, fld dword [byte ebp + 0x10] ; VA=006B0DCA
c3_at 0xfdb0, 3, add esp, strict byte -0xc ; VA=006B0DCD
c3_at 0xfdb3, 3, db 0xdb,0x3c,0x24 ; VA=006B0DD0 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfdb6, 1, wait ; VA=006B0DD3
c3_at 0xfdb7, 5, call near 0x439fbc ; VA=006B0DD4
c3_at 0xfdbc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006B0DD9
c3_at 0xfdbe, 2, neg ebx ; VA=006B0DDB
c3_at 0xfdc0, 3, fld dword [byte ebp + 0x10] ; VA=006B0DDD
c3_at 0xfdc3, 3, add esp, strict byte -0xc ; VA=006B0DE0
c3_at 0xfdc6, 3, db 0xdb,0x3c,0x24 ; VA=006B0DE3 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xfdc9, 1, wait ; VA=006B0DE6
c3_at 0xfdca, 5, call near 0x439fbc ; VA=006B0DE7
c3_at 0xfdcf, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=006B0DEC
c3_at 0xfdd1, 6, jl near 0x6b1083 ; VA=006B0DEE
c3_at 0xfdd7, 1, inc eax ; VA=006B0DF4
c3_at 0xfdd8, 3, mov dword [byte ebp - 0x24], eax ; VA=006B0DF5
c3_at 0xfddb, 3, fld dword [byte ebp + 0x10] ; VA=006B0DF8
c3_at 0xfdde, 2, fmul st0 ; VA=006B0DFB
c3_at 0xfde0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006B0DFD
c3_at 0xfde2, 2, imul eax ; VA=006B0DFF
c3_at 0xfde4, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006B0E01
c3_at 0xfde6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006B0E03
c3_at 0xfde8, 2, imul eax ; VA=006B0E05
c3_at 0xfdea, 2, c3rr 0x03, ecx, eax ; add ecx, eax ; VA=006B0E07
c3_at 0xfdec, 3, mov dword [byte ebp - 0x40], ecx ; VA=006B0E09
c3_at 0xfdef, 3, fild dword [byte ebp - 0x40] ; VA=006B0E0C
c3_at 0xfdf2, 2, fcompp ; VA=006B0E0F
c3_at 0xfdf4, 2, fnstsw ax ; VA=006B0E11
c3_at 0xfdf6, 1, sahf ; VA=006B0E13
c3_at 0xfdf7, 6, ja near 0x6b1079 ; VA=006B0E14
c3_at 0xfdfd, 3, mov eax, dword [byte ebp - 0x18] ; VA=006B0E1A
c3_at 0xfe00, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=006B0E1D
c3_at 0xfe02, 3, mov dword [byte ebp - 0x44], eax ; VA=006B0E1F
c3_at 0xfe05, 3, fild dword [byte ebp - 0x44] ; VA=006B0E22
c3_at 0xfe08, 3, add esp, strict byte -4 ; VA=006B0E25
c3_at 0xfe0b, 3, fstp dword [esp] ; VA=006B0E28
c3_at 0xfe0e, 1, wait ; VA=006B0E2B
c3_at 0xfe0f, 5, push strict dword 0x3f800000 ; VA=006B0E2C
c3_at 0xfe14, 6, mov eax, dword [dword edi + 0xd4] ; VA=006B0E31
c3_at 0xfe1a, 1, dec eax ; VA=006B0E37
c3_at 0xfe1b, 3, mov dword [byte ebp - 0x48], eax ; VA=006B0E38
c3_at 0xfe1e, 3, fild dword [byte ebp - 0x48] ; VA=006B0E3B
c3_at 0xfe21, 3, add esp, strict byte -4 ; VA=006B0E3E
c3_at 0xfe24, 3, fstp dword [esp] ; VA=006B0E41
c3_at 0xfe27, 1, wait ; VA=006B0E44
c3_at 0xfe28, 5, call near 0x4a6b30 ; VA=006B0E45
c3_at 0xfe2d, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0E4A
c3_at 0xfe2f, 6, je near 0x6b1079 ; VA=006B0E4C
c3_at 0xfe35, 3, mov eax, dword [byte ebp - 0x1c] ; VA=006B0E52
c3_at 0xfe38, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=006B0E55
c3_at 0xfe3a, 3, mov dword [byte ebp - 0x44], eax ; VA=006B0E57
c3_at 0xfe3d, 3, fild dword [byte ebp - 0x44] ; VA=006B0E5A
c3_at 0xfe40, 3, add esp, strict byte -4 ; VA=006B0E5D
c3_at 0xfe43, 3, fstp dword [esp] ; VA=006B0E60
c3_at 0xfe46, 1, wait ; VA=006B0E63
c3_at 0xfe47, 5, push strict dword 0x3f800000 ; VA=006B0E64
c3_at 0xfe4c, 6, mov eax, dword [dword edi + 0xd8] ; VA=006B0E69
c3_at 0xfe52, 1, dec eax ; VA=006B0E6F
c3_at 0xfe53, 3, mov dword [byte ebp - 0x48], eax ; VA=006B0E70
c3_at 0xfe56, 3, fild dword [byte ebp - 0x48] ; VA=006B0E73
c3_at 0xfe59, 3, add esp, strict byte -4 ; VA=006B0E76
c3_at 0xfe5c, 3, fstp dword [esp] ; VA=006B0E79
c3_at 0xfe5f, 1, wait ; VA=006B0E7C
c3_at 0xfe60, 5, call near 0x4a6b30 ; VA=006B0E7D
c3_at 0xfe65, 2, c3rr 0x84, al, al ; test al, al ; VA=006B0E82
c3_at 0xfe67, 6, je near 0x6b1079 ; VA=006B0E84
c3_at 0xfe6d, 3, inc dword [byte ebp - 0x14] ; VA=006B0E8A
c3_at 0xfe70, 5, push strict dword 0xbf800000 ; VA=006B0E8D
c3_at 0xfe75, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0E92
c3_at 0xfe78, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0E95
c3_at 0xfe7a, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0E97
c3_at 0xfe7d, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0E9A
c3_at 0xfe7f, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0E9C
c3_at 0xfe85, 5, call near 0x82edcc ; VA=006B0EA2
c3_at 0xfe8a, 3, fstp dword [byte ebp - 0x40] ; VA=006B0EA7
c3_at 0xfe8d, 1, wait ; VA=006B0EAA
c3_at 0xfe8e, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0EAB
c3_at 0xfe91, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0EAE
c3_at 0xfe93, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0EB0
c3_at 0xfe96, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0EB3
c3_at 0xfe98, 1, inc edx ; VA=006B0EB5
c3_at 0xfe99, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0EB6
c3_at 0xfe9f, 5, call near 0x82edcc ; VA=006B0EBC
c3_at 0xfea4, 3, fsubr dword [byte ebp - 0x40] ; VA=006B0EC1
c3_at 0xfea7, 3, add esp, strict byte -4 ; VA=006B0EC4
c3_at 0xfeaa, 3, fstp dword [esp] ; VA=006B0EC7
c3_at 0xfead, 1, wait ; VA=006B0ECA
c3_at 0xfeae, 2, push strict byte 0 ; VA=006B0ECB
c3_at 0xfeb0, 3, lea eax, [byte ebp - 0x30] ; VA=006B0ECD
c3_at 0xfeb3, 5, call near 0x4a2144 ; VA=006B0ED0
c3_at 0xfeb8, 2, push strict byte 0 ; VA=006B0ED5
c3_at 0xfeba, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0ED7
c3_at 0xfebd, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0EDA
c3_at 0xfebf, 1, dec ecx ; VA=006B0EDC
c3_at 0xfec0, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0EDD
c3_at 0xfec3, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0EE0
c3_at 0xfec5, 1, inc edx ; VA=006B0EE2
c3_at 0xfec6, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0EE3
c3_at 0xfecc, 5, call near 0x82edcc ; VA=006B0EE9
c3_at 0xfed1, 3, fstp dword [byte ebp - 0x40] ; VA=006B0EEE
c3_at 0xfed4, 1, wait ; VA=006B0EF1
c3_at 0xfed5, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0EF2
c3_at 0xfed8, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0EF5
c3_at 0xfeda, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0EF7
c3_at 0xfedd, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0EFA
c3_at 0xfedf, 1, inc edx ; VA=006B0EFC
c3_at 0xfee0, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0EFD
c3_at 0xfee6, 5, call near 0x82edcc ; VA=006B0F03
c3_at 0xfeeb, 3, fsubr dword [byte ebp - 0x40] ; VA=006B0F08
c3_at 0xfeee, 3, add esp, strict byte -4 ; VA=006B0F0B
c3_at 0xfef1, 3, fstp dword [esp] ; VA=006B0F0E
c3_at 0xfef4, 1, wait ; VA=006B0F11
c3_at 0xfef5, 5, push strict dword 0xbf800000 ; VA=006B0F12
c3_at 0xfefa, 3, lea eax, [byte ebp - 0x3c] ; VA=006B0F17
c3_at 0xfefd, 5, call near 0x4a2144 ; VA=006B0F1A
c3_at 0xff02, 3, lea ecx, [byte ebp - 0x54] ; VA=006B0F1F
c3_at 0xff05, 3, lea edx, [byte ebp - 0x3c] ; VA=006B0F22
c3_at 0xff08, 3, lea eax, [byte ebp - 0x30] ; VA=006B0F25
c3_at 0xff0b, 5, call near 0x4a2a60 ; VA=006B0F28
c3_at 0xff10, 3, mov eax, dword [byte ebp - 0x54] ; VA=006B0F2D
c3_at 0xff13, 3, mov dword [byte ebp - 0x30], eax ; VA=006B0F30
c3_at 0xff16, 3, mov eax, dword [byte ebp - 0x50] ; VA=006B0F33
c3_at 0xff19, 3, mov dword [byte ebp - 0x2c], eax ; VA=006B0F36
c3_at 0xff1c, 3, mov eax, dword [byte ebp - 0x4c] ; VA=006B0F39
c3_at 0xff1f, 3, mov dword [byte ebp - 0x28], eax ; VA=006B0F3C
c3_at 0xff22, 3, lea eax, [byte ebp - 0x30] ; VA=006B0F3F
c3_at 0xff25, 5, call near 0x4a328c ; VA=006B0F42
c3_at 0xff2a, 3, fld dword [byte ebp - 0x2c] ; VA=006B0F47
c3_at 0xff2d, 2, fabs ; VA=006B0F4A
c3_at 0xff2f, 3, fstp dword [byte ebp - 0x2c] ; VA=006B0F4C
c3_at 0xff32, 1, wait ; VA=006B0F4F
c3_at 0xff33, 6, mov edx, dword [dword 0x8fc6bc] ; VA=006B0F50
c3_at 0xff39, 3, lea eax, [byte ebp - 0x30] ; VA=006B0F56
c3_at 0xff3c, 5, call near 0x4a29d0 ; VA=006B0F59
c3_at 0xff41, 3, fstp dword [byte ebp - 0xc] ; VA=006B0F5E
c3_at 0xff44, 1, wait ; VA=006B0F61
c3_at 0xff45, 3, push dword [byte ebp - 0xc] ; VA=006B0F62
c3_at 0xff48, 5, call near 0x4a67b8 ; VA=006B0F65
c3_at 0xff4d, 3, add esp, strict byte -4 ; VA=006B0F6A
c3_at 0xff50, 3, fstp dword [esp] ; VA=006B0F6D
c3_at 0xff53, 1, wait ; VA=006B0F70
c3_at 0xff54, 5, call near 0x4a6520 ; VA=006B0F71
c3_at 0xff59, 3, fstp dword [byte ebp - 8] ; VA=006B0F76
c3_at 0xff5c, 1, wait ; VA=006B0F79
c3_at 0xff5d, 2, push strict byte 0 ; VA=006B0F7A
c3_at 0xff5f, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0F7C
c3_at 0xff62, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0F7F
c3_at 0xff64, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0F81
c3_at 0xff67, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0F84
c3_at 0xff69, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0F86
c3_at 0xff6f, 5, call near 0x82edcc ; VA=006B0F8C
c3_at 0xff74, 3, fstp dword [byte ebp - 0x40] ; VA=006B0F91
c3_at 0xff77, 1, wait ; VA=006B0F94
c3_at 0xff78, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0F95
c3_at 0xff7b, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0F98
c3_at 0xff7d, 1, dec ecx ; VA=006B0F9A
c3_at 0xff7e, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0F9B
c3_at 0xff81, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0F9E
c3_at 0xff83, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0FA0
c3_at 0xff89, 5, call near 0x82edcc ; VA=006B0FA6
c3_at 0xff8e, 3, fsubr dword [byte ebp - 0x40] ; VA=006B0FAB
c3_at 0xff91, 3, add esp, strict byte -4 ; VA=006B0FAE
c3_at 0xff94, 3, fstp dword [esp] ; VA=006B0FB1
c3_at 0xff97, 1, wait ; VA=006B0FB4
c3_at 0xff98, 5, push strict dword 0xbf800000 ; VA=006B0FB5
c3_at 0xff9d, 3, lea eax, [byte ebp - 0x30] ; VA=006B0FBA
c3_at 0xffa0, 5, call near 0x4a2144 ; VA=006B0FBD
c3_at 0xffa5, 5, push strict dword 0x3f800000 ; VA=006B0FC2
c3_at 0xffaa, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0FC7
c3_at 0xffad, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0FCA
c3_at 0xffaf, 1, dec ecx ; VA=006B0FCC
c3_at 0xffb0, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0FCD
c3_at 0xffb3, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0FD0
c3_at 0xffb5, 1, inc edx ; VA=006B0FD2
c3_at 0xffb6, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0FD3
c3_at 0xffbc, 5, call near 0x82edcc ; VA=006B0FD9
c3_at 0xffc1, 3, fstp dword [byte ebp - 0x40] ; VA=006B0FDE
c3_at 0xffc4, 1, wait ; VA=006B0FE1
c3_at 0xffc5, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006B0FE2
c3_at 0xffc8, 2, c3rr 0x03, ecx, ebx ; add ecx, ebx ; VA=006B0FE5
c3_at 0xffca, 1, dec ecx ; VA=006B0FE7
c3_at 0xffcb, 3, mov edx, dword [byte ebp - 0x18] ; VA=006B0FE8
c3_at 0xffce, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=006B0FEB
c3_at 0xffd0, 6, mov eax, dword [dword edi + 0xc8] ; VA=006B0FED
c3_at 0xffd6, 5, call near 0x82edcc ; VA=006B0FF3
c3_at 0xffdb, 3, fsubr dword [byte ebp - 0x40] ; VA=006B0FF8
c3_at 0xffde, 3, add esp, strict byte -4 ; VA=006B0FFB
c3_at 0xffe1, 3, fstp dword [esp] ; VA=006B0FFE
c3_at 0xffe4, 1, wait ; VA=006B1001
c3_at 0xffe5, 2, push strict byte 0 ; VA=006B1002
c3_at 0xffe7, 3, lea eax, [byte ebp - 0x3c] ; VA=006B1004
c3_at 0xffea, 5, call near 0x4a2144 ; VA=006B1007
c3_at 0xffef, 3, lea ecx, [byte ebp - 0x54] ; VA=006B100C
c3_at 0xfff2, 3, lea edx, [byte ebp - 0x3c] ; VA=006B100F
c3_at 0xfff5, 3, lea eax, [byte ebp - 0x30] ; VA=006B1012
c3_at 0xfff8, 5, call near 0x4a2a60 ; VA=006B1015
c3_at 0xfffd, 3, mov eax, dword [byte ebp - 0x54] ; VA=006B101A
