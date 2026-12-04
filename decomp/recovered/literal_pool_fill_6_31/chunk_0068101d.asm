C3AlignZero30 equ 0x0
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x0068101d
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
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[64], VA 0068101D..00681036
    db `andle: Integer): Boolean`
    db 0
opaque 0x19, 0x280436, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[65], VA 00681038..00681072
    dd -1, 49
    db ` function LanPublicServerGetClientsCount: Integer`
    db 0
opaque 0x55, 0x280472, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[66], VA 00681074..006810AF
    dd -1, 50
    db ` function LanPublicServerGetSessionsCount: Integer`
    db 0
opaque 0x92, 0x2804af, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[67], VA 006810B0..00681107
    dd -1, 78
    db ` function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer`
    db 0
opaque 0xea, 0x280507, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[68], VA 00681108..00681162
    dd -1, 81
    db ` function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer`
    db 0
opaque 0x145, 0x280562, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[69], VA 00681164..006811BC
    dd -1, 79
    db ` function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[70], VA 006811BC..006811F0
    dd -1, 43
    db ` function LanPublicServerProfScore: Integer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[71], VA 006811F0..00681225
    dd -1, 44
    db ` function LanPublicServerProfCountry: String`
    db 0
opaque 0x208, 0x280625, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[72], VA 00681228..00681262
    dd -1, 49
    db ` function LanPublicServerProfGamesPlayed: Integer`
    db 0
opaque 0x245, 0x280662, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[73], VA 00681264..0068129B
    dd -1, 46
    db ` function LanPublicServerProfGamesWin: Integer`
    db 0
opaque 0x27e, 0x28069b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[74], VA 0068129C..006812D6
    dd -1, 49
    db ` function LanPublicServerProfLastGameTime: String`
    db 0
opaque 0x2b9, 0x2806d6, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[75], VA 006812D8..0068130A
    dd -1, 41
    db ` function LanPublicServerProfInfo: String`
    db 0
opaque 0x2ed, 0x28070a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[76], VA 0068130C..0068132F
    dd -1, 26
    db `procedure LanTerminateGame`
    db 0
opaque 0x312, 0x28072f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[77], VA 00681330..0068134E
    dd -1, 21
    db `procedure LanShutdown`
    db 0
opaque 0x331, 0x28074e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[78], VA 00681350..00681387
    dd -1, 46
    db `procedure LanSrvSetMapFile(const amap: String)`
    db 0
opaque 0x36a, 0x280787, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[79], VA 00681388..006813C0
    dd -1, 47
    db `procedure LanSrvSetMoney(const amoney: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[80], VA 006813C0..006813FE
    dd -1, 53
    db `procedure LanSrvSetFogOfWarMode(const amode: Boolean)`
    db 0
opaque 0x3e1, 0x2807fe, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[81], VA 00681400..0068143E
    dd -1, 53
    db `procedure LanSrvSetBattleFieldMode(const amode: Byte)`
    db 0
opaque 0x421, 0x28083e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[82], VA 00681440..0068148C
    dd -1, 67
    db `procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[83], VA 0068148C..006814C3
    dd -1, 46
    db `procedure LanClSetMyTeam(const ateam: Integer)`
    db 0
opaque 0x4a6, 0x2808c3, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[84], VA 006814C4..006814FD
    dd -1, 48
    db `procedure LanClSetMyScore(const ascore: Integer)`
    db 0
opaque 0x4e0, 0x2808fd, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[85], VA 00681500..00681528
    dd -1, 31
    db `procedure LanRefreshServersList`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[86], VA 00681528..0068156C
    dd -1, 59
    db `procedure LanGetServersListToParser(aparserhandle: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[87], VA 0068156C..006815ED
    dd -1, 120
    db `procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers: Integer)`
    db 0
opaque 0x5d0, 0x2809ed, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[88], VA 006815F0..0068167F
    dd -1, 134
    db `procedure LanRecreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers, asessionid: Integer)`
    db 0
opaque 0x662, 0x280a7f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[89], VA 00681680..006816DB
    dd -1, 82
    db `procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean)`
    db 0
opaque 0x6be, 0x280adb, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[90], VA 006816DC..006816FC
    dd -1, 23
    db `procedure LanLockServer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[91], VA 006816FC..00681724
    dd -1, 31
    db ` function LanMyInfoHost: String`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[92], VA 00681724..0068174B
    dd -1, 30
    db ` function LanMyInfoIP: Integer`
    db 0
opaque 0x72e, 0x280b4b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[93], VA 0068174C..00681773
    dd -1, 30
    db ` function LanMyInfoID: Integer`
    db 0
opaque 0x756, 0x280b73, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[94], VA 00681774..0068179D
    dd -1, 32
    db ` function LanMyInfoSpec: Boolean`
    db 0
opaque 0x780, 0x280b9d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[95], VA 006817A0..006817C8
    dd -1, 31
    db ` function LanMyInfoName: String`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[96], VA 006817C8..006817F2
    dd -1, 33
    db ` function LanMyInfoPlayer: String`
    db 0
opaque 0x7d5, 0x280bf2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[97], VA 006817F4..0068184E
    dd -1, 81
    db ` function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean`
    db 0
opaque 0x831, 0x280c4e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[98], VA 00681850..00681886
    dd -1, 45
    db ` function LanIpToString(aip: Integer): String`
    db 0
opaque 0x869, 0x280c86, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[99], VA 00681888..006818C1
    dd -1, 48
    db ` function LanIpToInt(const aip: String): Integer`
    db 0
opaque 0x8a4, 0x280cc1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[100], VA 006818C4..006818F2
    dd -1, 37
    db ` function LanGetClientsCount: Integer`
    db 0
opaque 0x8d5, 0x280cf2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[101], VA 006818F4..00681936
    dd -1, 57
    db ` function LanGetClientIDByIndex(aindex: Integer): Integer`
    db 0
opaque 0x919, 0x280d36, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[102], VA 00681938..0068197B
    dd -1, 58
    db ` function LanGetClientHostByIndex(aindex: Integer): String`
    db 0
opaque 0x95e, 0x280d7b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[103], VA 0068197C..006819BF
    dd -1, 58
    db ` function LanGetClientNameByIndex(aindex: Integer): String`
    db 0
opaque 0x9a2, 0x280dbf, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[104], VA 006819C0..00681A04
    dd -1, 59
    db ` function LanGetClientSpecByIndex(aindex: Integer): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[105], VA 00681A04..00681A43
    dd -1, 54
    db ` function LanGetClientIndexByID(aid: Integer): Integer`
    db 0
opaque 0xa26, 0x280e43, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[106], VA 00681A44..00681A8D
    dd -1, 64
    db ` function LanGetClientPlayerNameByIndex(aindex: Integer): String`
    db 0
opaque 0xa70, 0x280e8d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[107], VA 00681A90..00681AE6
    dd -1, 77
    db `procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: String)`
    db 0
opaque 0xac9, 0x280ee6, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[108], VA 00681AE8..00681B3A
    dd -1, 73
    db `procedure LanSendParser(const aid: Integer; const aparserhandle: Integer)`
    db 0
opaque 0xb1d, 0x280f3a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[109], VA 00681B3C..00681B67
    dd -1, 34
    db ` function LanSelectParser: Integer`
    db 0
opaque 0xb4a, 0x280f67, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[110], VA 00681B68..00681B92
    dd -1, 33
    db ` function LanGetParserID: Integer`
    db 0
opaque 0xb75, 0x280f92, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[111], VA 00681B94..00681BC0
    dd -1, 35
    db ` function GetRecordEnabled: Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[112], VA 00681BC0..00681BF7
    dd -1, 46
    db `procedure SetRecordEnabled(const val: Boolean)`
    db 0
opaque 0xbda, 0x280ff7, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[113], VA 00681BF8..00681C2E
    dd -1, 45
    db ` function GetRecordInitializeEnabled: Boolean`
    db 0
opaque 0xc11, 0x28102e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[114], VA 00681C30..00681C71
    dd -1, 56
    db `procedure SetRecordInitializeEnabled(const val: Boolean)`
    db 0
opaque 0xc54, 0x281071, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[115], VA 00681C74..00681CA5
    dd -1, 40
    db ` function GetRecordGroupEnabled: Boolean`
    db 0
opaque 0xc88, 0x2810a5, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[116], VA 00681CA8..00681CE4
    dd -1, 51
    db `procedure SetRecordGroupEnabled(const val: Boolean)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[117], VA 00681CE4..00681D09
    dd -1, 28
    db `procedure RecordSynchBegin()`
    db 0
opaque 0xcec, 0x281109, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[118], VA 00681D0C..00681D48
    dd -1, 51
    db `procedure RecordSynchBeginByHandle(handle: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[119], VA 00681D48..00681D70
    dd -1, 31
    db `procedure RecordSynchBeginGUI()`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[120], VA 00681D70..00681D98
    dd -1, 31
    db `procedure RecordSynchBeginMAP()`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[121], VA 00681D98..00681DBB
    dd -1, 26
    db `procedure RecordSynchEnd()`
    db 0
opaque 0xd9e, 0x2811bb, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[122], VA 00681DBC..00681DF3
    dd -1, 46
    db `procedure RecordSynchState(const name: String)`
    db 0
opaque 0xdd6, 0x2811f3, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[123], VA 00681DF4..00681E31
    dd -1, 52
    db `procedure RecordSynchStackIntByIndex(index: Integer)`
    db 0
opaque 0xe14, 0x281231, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[124], VA 00681E34..00681E7C
    dd -1, 63
    db `procedure RecordSynchStackIntByIndexTestChanges(index: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[125], VA 00681E7C..00681EBB
    dd -1, 54
    db `procedure RecordSynchStackFloatByIndex(index: Integer)`
    db 0
opaque 0xe9e, 0x2812bb, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[126], VA 00681EBC..00681F06
    dd -1, 65
    db `procedure RecordSynchStackFloatByIndexTestChanges(index: Integer)`
    db 0
opaque 0xee9, 0x281306, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[127], VA 00681F08..00681F48
    dd -1, 55
    db `procedure RecordSynchStackStringByIndex(index: Integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[128], VA 00681F48..00681F93
    dd -1, 66
    db `procedure RecordSynchStackStringByIndexTestChanges(index: Integer)`
    db 0
opaque 0xf76, 0x281393, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[129], VA 00681F94..00681FD4
    dd -1, 55
    db `procedure RecordSynchStackIntByName(const name: String)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[130], VA 00681FD4..0068201F
    dd -1, 66
    db `procedure RecordSynchStackIntByNameTestChanges(const name: String)`
    db 0
opaque 0x1002, 0x28141f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[131], VA 00682020..00682062
    dd -1, 57
    db `procedure RecordSynchStackFloatByName(const name: String)`
    db 0
opaque 0x1045, 0x281462, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[132], VA 00682064..006820B1
    dd -1, 68
    db `procedure RecordSynchStackFloatByNameTestChanges(const name: String)`
    db 0
opaque 0x1094, 0x2814b1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[133], VA 006820B4..006820F7
    dd -1, 58
    db `procedure RecordSynchStackStringByName(const name: String)`
    db 0
opaque 0x10da, 0x2814f7, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[134], VA 006820F8..00682146
    dd -1, 69
    db `procedure RecordSynchStackStringByNameTestChanges(const name: String)`
    db 0
opaque 0x1129, 0x281546, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[135], VA 00682148..00682187
    dd -1, 54
    db `procedure RecordSynchIntRegister(const index: Integer)`
    db 0
opaque 0x116a, 0x281587, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[136], VA 00682188..006821C9
    dd -1, 56
    db `procedure RecordSynchFloatRegister(const index: Integer)`
    db 0
opaque 0x11ac, 0x2815c9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[137], VA 006821CC..0068220E
    dd -1, 57
    db `procedure RecordSynchStringRegister(const index: Integer)`
    db 0
opaque 0x11f1, 0x28160e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[138], VA 00682210..00682245
    dd -1, 44
    db ` function LanGetSendDataThreadCount: Integer`
    db 0
opaque 0x1228, 0x281645, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[139], VA 00682248..0068229A
    dd -1, 73
    db `procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer)`
    db 0
opaque 0x127d, 0x28169a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[140], VA 0068229C..006822D3
    dd -1, 46
    db ` function LanGetSendDataThreadEnabled: Boolean`
    db 0
opaque 0x12b6, 0x2816d3, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[141], VA 006822D4..00682321
    dd -1, 68
    db `procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean)`
    db 0
opaque 0x1304, 0x281721, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[142], VA 00682324..00682366
    dd -1, 57
    db ` function RecordCustomBegin(const state: String): Boolean`
    db 0
opaque 0x1349, 0x281766, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[143], VA 00682368..006823CA
    dd -1, 89
    db ` function RecordCustomBeginTagObject(const taghnd: Integer; const state: String): Boolean`
    db 0
opaque 0x13ad, 0x2817ca, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[144], VA 006823CC..00682430
    dd -1, 91
    db ` function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[145], VA 00682430..00682475
    dd -1, 60
    db ` function RecordCustomBeginGUI(const state: String): Boolean`
    db 0
opaque 0x1458, 0x281875, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[146], VA 00682478..006824BD
    dd -1, 60
    db ` function RecordCustomBeginMap(const state: String): Boolean`
    db 0
opaque 0x14a0, 0x2818bd, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[147], VA 006824C0..006824E2
    dd -1, 25
    db `procedure RecordCustomEnd`
    db 0
opaque 0x14c5, 0x2818e2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[148], VA 006824E4..0068251F
    dd -1, 50
    db ` function RecordCustomWriteBeginBitFields: Boolean`
    db 0
opaque 0x1502, 0x28191f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[149], VA 00682520..00682566
    dd -1, 61
    db ` function RecordCustomWriteBit(const value: Boolean): Boolean`
    db 0
opaque 0x1549, 0x281966, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[150], VA 00682568..006825A1
    dd -1, 48
    db ` function RecordCustomWriteEndBitFields: Boolean`
    db 0
opaque 0x1584, 0x2819a1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[151], VA 006825A4..006825EC
    dd -1, 63
    db ` function RecordCustomWriteString(const value: String): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[152], VA 006825EC..00682639
    dd -1, 68
    db ` function RecordCustomWriteShortString(const value: String): Boolean`
    db 0
opaque 0x161c, 0x281a39, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[153], VA 0068263C..00682686
    dd -1, 65
    db ` function RecordCustomWriteInteger(const value: Integer): Boolean`
    db 0
opaque 0x1669, 0x281a86, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[154], VA 00682688..006826D0
    dd -1, 63
    db ` function RecordCustomWriteInt24(const value: Integer): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[155], VA 006826D0..0068271C
    dd -1, 67
    db ` function RecordCustomWriteSmallInt(const value: SmallInt): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[156], VA 0068271C..00682760
    dd -1, 59
    db ` function RecordCustomWriteWord(const value: Word): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[157], VA 00682760..006827A4
    dd -1, 59
    db ` function RecordCustomWriteByte(const value: Byte): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[158], VA 006827A4..006827EE
    dd -1, 65
    db ` function RecordCustomWriteBoolean(const value: Boolean): Boolean`
    db 0
opaque 0x17d1, 0x281bee, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[159], VA 006827F0..00682836
    dd -1, 61
    db ` function RecordCustomWriteFloat(const value: Float): Boolean`
    db 0
opaque 0x1819, 0x281c36, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[160], VA 00682838..00682898
    dd -1, 87
    db ` function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float): Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[161], VA 00682898..006828F7
    dd -1, 86
    db ` function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean`
    db 0
opaque 0x18da, 0x281cf7, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[162], VA 006828F8..00682932
    dd -1, 49
    db ` function RecordCustomBeginReadBitFields: Boolean`
    db 0
opaque 0x1915, 0x281d32, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[163], VA 00682934..00682963
    dd -1, 38
    db ` function RecordCustomReadBit: Boolean`
    db 0
opaque 0x1946, 0x281d63, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[164], VA 00682964..0068299C
    dd -1, 47
    db ` function RecordCustomEndReadBitFields: Boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[165], VA 0068299C..006829CD
    dd -1, 40
    db ` function RecordCustomReadString: String`
    db 0
opaque 0x19b0, 0x281dcd, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[166], VA 006829D0..00682A06
    dd -1, 45
    db ` function RecordCustomReadShortString: String`
    db 0
opaque 0x19e9, 0x281e06, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[167], VA 00682A08..00682A3B
    dd -1, 42
    db ` function RecordCustomReadInteger: Integer`
    db 0
opaque 0x1a1e, 0x281e3b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[168], VA 00682A3C..00682A6D
    dd -1, 40
    db ` function RecordCustomReadInt24: Integer`
    db 0
opaque 0x1a50, 0x281e6d, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[169], VA 00682A70..00682AA5
    dd -1, 44
    db ` function RecordCustomReadSmallInt: Smallint`
    db 0
opaque 0x1a88, 0x281ea5, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[170], VA 00682AA8..00682AD5
    dd -1, 36
    db ` function RecordCustomReadWord: Word`
    db 0
opaque 0x1ab8, 0x281ed5, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[171], VA 00682AD8..00682B05
    dd -1, 36
    db ` function RecordCustomReadByte: Byte`
    db 0
opaque 0x1ae8, 0x281f05, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[172], VA 00682B08..00682B3B
    dd -1, 42
    db ` function RecordCustomReadBoolean: Boolean`
    db 0
opaque 0x1b1e, 0x281f3b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[173], VA 00682B3C..00682B6B
    dd -1, 38
    db ` function RecordCustomReadFloat: Float`
    db 0
opaque 0x1b4e, 0x281f6b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[174], VA 00682B6C..00682BC2
    dd -1, 77
    db ` function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float`
    db 0
opaque 0x1ba5, 0x281fc2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[175], VA 00682BC4..00682C22
    dd -1, 85
    db ` function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean`
    db 0
opaque 0x1c05, 0x282022, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[176], VA 00682C24..00682C5E
    dd -1, 49
    db ` function RecordCustomGetReadPackageSize: Integer`
    db 0
opaque 0x1c41, 0x28205e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[177], VA 00682C60..00682C9B
    dd -1, 50
    db ` function RecordCustomGetWritePackageSize: Integer`
    db 0
opaque 0x1c7e, 0x28209b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[178], VA 00682C9C..00682CD0
    dd -1, 43
    db `procedure LanSetNoDelayOption(opt: boolean)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[179], VA 00682CD0..00682CFF
    dd -1, 38
    db ` function LanGetNoDelayOption: boolean`
    db 0
opaque 0x1ce2, 0x2820ff, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[180], VA 00682D00..00682D35
    dd -1, 44
    db `procedure LanSetCustErrHandler(val: boolean)`
    db 0
opaque 0x1d18, 0x282135, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[181], VA 00682D38..00682D68
    dd -1, 39
    db ` function LanGetCustErrHandler: boolean`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[182], VA 00682D68..00682D96
    dd -1, 37
    db ` function LanGetCustErrEvent: integer`
    db 0
opaque 0x1d79, 0x282196, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[183], VA 00682D98..00682DCA
    dd -1, 41
    db `procedure LanSetCustErrCode(val: integer)`
    db 0
opaque 0x1dad, 0x2821ca, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[184], VA 00682DCC..00682DF9
    dd -1, 36
    db ` function LanGetCustErrCode: integer`
    db 0
opaque 0x1ddc, 0x2821f9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[185], VA 00682DFC..00682E33
    dd -1, 46
    db `procedure LanSetOptimizedPackage(val: integer)`
    db 0
opaque 0x1e16, 0x282233, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[186], VA 00682E34..00682E66
    dd -1, 41
    db ` function LanGetOptimizedPackage: integer`
    db 0
opaque 0x1e49, 0x282266, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[187], VA 00682E68..00682EA2
    dd -1, 49
    db `procedure LanSetOptimizedPackageDef(val: integer)`
    db 0
opaque 0x1e85, 0x2822a2, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[188], VA 00682EA4..00682ED9
    dd -1, 44
    db ` function LanGetOptimizedPackageDef: integer`
    db 0
opaque 0x1ebc, 0x2822d9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[189], VA 00682EDC..00682F1A
    dd -1, 53
    db `procedure LanSetOptimizedMinMaxFloat(min, max: float)`
    db 0
opaque 0x1efd, 0x28231a, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[190], VA 00682F1C..00682F5E
    dd -1, 57
    db `procedure LanGetOptimizedMinMaxFloat(var min, max: float)`
    db 0
opaque 0x1f41, 0x28235e, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[191], VA 00682F60..00682FA1
    dd -1, 56
    db `procedure LanSetOptimizedMinMaxFloatDef(min, max: float)`
    db 0
opaque 0x1f84, 0x2823a1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[192], VA 00682FA4..00682FE9
    dd -1, 60
    db `procedure LanGetOptimizedMinMaxFloatDef(var min, max: float)`
    db 0
opaque 0x1fcc, 0x2823e9, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[193], VA 00682FEC..0068301B
    dd -1, 38
    db ` function RecordPackagesCount: Integer`
    db 0
opaque 0x1ffe, 0x28241b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[194], VA 0068301C..0068304C
    dd -1, 39
    db ` function RecordPackagesCursor: Integer`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[195], VA 0068304C..0068308B
    dd -1, 54
    db ` function RecordPackagesSize(cursor: Integer): Integer`
    db 0
opaque 0x206e, 0x28248b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[196], VA 0068308C..006830BF
    dd -1, 42
    db ` function RecordPackagesTotalSize: Integer`
    db 0
opaque 0x20a2, 0x2824bf, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[197], VA 006830C0..0068313C
    dd -1, 115
    db ` function HTTPGetData(const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer): string`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[198], VA 0068313C..006831C1
    dd -1, 124
    db `procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer)`
    db 0
opaque 0x21a4, 0x2825c1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[199], VA 006831C4..0068320B
    dd -1, 62
    db `procedure LanPublicServerSelectFriends(limit, offset: integer)`
    db 0
opaque 0x21ee, 0x28260b, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[200], VA 0068320C..00683254
    dd -1, 63
    db `procedure LanPublicServerUpdateFriends(friend, status: integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[201], VA 00683254..00683294
    dd -1, 55
    db `procedure LanPublicServerDeleteFriends(friend: integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[202], VA 00683294..006832E7
    dd -1, 74
    db `procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer)`
    db 0
opaque 0x22ca, 0x2826e7, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[203], VA 006832E8..00683339
    dd -1, 72
    db `procedure LanPublicServerInsertChats(recid, stat: integer; mess: string)`
    db 0
opaque 0x231c, 0x282739, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[204], VA 0068333C..0068337C
    dd -1, 55
    db `procedure LanPublicServerUpdateChats(id, stat: integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[205], VA 0068337C..006833B6
    dd -1, 49
    db `procedure LanPublicServerDeleteChats(id: integer)`
    db 0
opaque 0x2399, 0x2827b6, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[206], VA 006833B8..00683408
    dd -1, 71
    db `procedure LanPublicServerSelectClans(id, limit, offset, order: integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[207], VA 00683408..00683456
    dd -1, 69
    db `procedure LanPublicServerInsertClans(clname: string; status: integer)`
    db 0
opaque 0x2439, 0x282856, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[208], VA 00683458..006834AA
    dd -1, 73
    db `procedure LanPublicServerUpdateClans(id, status: integer; clname: string)`
    db 0
opaque 0x248d, 0x2828aa, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[209], VA 006834AC..006834E6
    dd -1, 49
    db `procedure LanPublicServerDeleteClans(id: integer)`
    db 0
opaque 0x24c9, 0x2828e6, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[210], VA 006834E8..0068353F
    dd -1, 78
    db `procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer)`
    db 0
opaque 0x2522, 0x28293f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[211], VA 00683540..00683588
    dd -1, 63
    db `procedure LanPublicServerInsertMembers(clanid, userid: integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[212], VA 00683588..006835D0
    dd -1, 63
    db `procedure LanPublicServerDeleteMembers(clanid, userid: integer)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[213], VA 006835D0..00683600
    dd -1, 39
    db `procedure LanPublicServerSelectAdmins()`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[214], VA 00683600..00683647
    dd -1, 62
    db `procedure LanPublicServerUpdateAdmins(userid, status: integer)`
    db 0
opaque 0x262a, 0x282a47, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[215], VA 00683648..00683687
    dd -1, 54
    db `procedure LanPublicServerDeleteAdmins(userid: integer)`
    db 0
opaque 0x266a, 0x282a87, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[216], VA 00683688..006836CD
    dd -1, 60
    db `procedure LanPublicServerBanningAdmins(userid, ban: integer)`
    db 0
opaque 0x26b0, 0x282acd, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[217], VA 006836D0..006836FF
    dd -1, 38
    db `procedure LanPublicServerSelectStats()`
    db 0
opaque 0x26e2, 0x282aff, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[218], VA 00683700..0068372F
    dd -1, 38
    db `procedure LanPublicServerUpdateStats()`
    db 0
opaque 0x2712, 0x282b2f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[219], VA 00683730..0068375F
    dd -1, 38
    db `procedure LanPublicServerDeleteStats()`
    db 0
opaque 0x2742, 0x282b5f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[220], VA 00683760..0068378F
    dd -1, 38
    db `procedure LanPublicServerGetSessions()`
    db 0
opaque 0x2772, 0x282b8f, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[221], VA 00683790..006837D1
    dd -1, 56
    db `procedure LanPublicServerReconnection(masterid: integer)`
    db 0
opaque 0x27b4, 0x282bd1, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[222], VA 006837D4..00683815
    dd -1, 56
    db `procedure LanPublicServerReconnectionBySID(sid: integer)`
    db 0
opaque 0x27f8, 0x282c15, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[223], VA 00683818..00683853
    dd -1, 50
    db ` function LanPublicServerIsReconnection(): boolean`
    db 0
opaque 0x2836, 0x282c53, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[224], VA 00683854..00683880
    dd -1, 35
    db `procedure LanPublicServerPingLock()`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[225], VA 00683880..006838AE
    dd -1, 37
    db `procedure LanPublicServerPingUnlock()`
    db 0
opaque 0x2891, 0x282cae, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[226], VA 006838B0..006838ED
    dd -1, 52
    db ` function LanPublicServerGetClientSocketHost: string`
    db 0
opaque 0x28d0, 0x282ced, 0x3
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[227], VA 006838F0..00683938
    dd -1, 63
    db `procedure LanPublicServerSetClientSocketHost(const val: string)`
    db 0
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[228], VA 00683938..00683976
    dd -1, 53
    db ` function LanPublicServerGetClientSocketPort: integer`
    db 0
opaque 0x2959, 0x282d76, 0x2
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[229], VA 00683978..006839BB
    dd -1, 58
    db `procedure LanPublicServerSetClientSocketPort(val: integer)`
    db 0
opaque 0x299e, 0x282dbb, 0x1
; Script API declaration C3RegisterNetworkBindings.RegisterNetwork[230], VA 006839BC..006839EA
    dd -1, 37
    db ` function LanMyInfoSessionID: integer`
    db 0
opaque 0x29cd, 0x282dea, 0x624
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0067E420 before IsLanGame
c3_at 0x2ff3, 5, call near 0x705944 ; VA=00684010
c3_at 0x2ff8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684015
c3_at 0x2ffb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684018
c3_at 0x2ffe, 4, cmp byte [byte eax + 0x1c], strict byte 0 ; VA=0068401B
c3_at 0x3002, 3, setne al ; VA=0068401F
c3_at 0x3005, 1, ret ; VA=00684022
opaque 0x3006, 0x283423, 0x1
c3_at 0x3007, 5, call near 0x705944 ; VA=00684024
c3_at 0x300c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684029
c3_at 0x300f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068402C
c3_at 0x3012, 7, cmp byte [dword eax + 0xe8], strict byte 0 ; VA=0068402F
c3_at 0x3019, 2, je short 0x68404e ; VA=00684036
c3_at 0x301b, 5, call near 0x705944 ; VA=00684038
c3_at 0x3020, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068403D
c3_at 0x3023, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684040
c3_at 0x3026, 7, cmp byte [dword eax + 0xe8], strict byte 3 ; VA=00684043
c3_at 0x302d, 3, sete al ; VA=0068404A
c3_at 0x3030, 1, ret ; VA=0068404D
c3_at 0x3031, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068404E
c3_at 0x3033, 1, ret ; VA=00684050
opaque 0x3034, 0x283451, 0x3
c3_at 0x3037, 5, call near 0x705944 ; VA=00684054
c3_at 0x303c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684059
c3_at 0x303f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068405C
c3_at 0x3042, 5, call near 0x736f54 ; VA=0068405F
c3_at 0x3047, 1, ret ; VA=00684064
opaque 0x3048, 0x283465, 0x3
c3_at 0x304b, 5, call near 0x705944 ; VA=00684068
c3_at 0x3050, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068406D
c3_at 0x3053, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684070
c3_at 0x3056, 5, call near 0x736fc4 ; VA=00684073
c3_at 0x305b, 1, ret ; VA=00684078
opaque 0x305c, 0x283479, 0x3
c3_at 0x305f, 5, call near 0x705944 ; VA=0068407C
c3_at 0x3064, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684081
c3_at 0x3067, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684084
c3_at 0x306a, 5, call near 0x737034 ; VA=00684087
c3_at 0x306f, 1, ret ; VA=0068408C
opaque 0x3070, 0x28348d, 0x3
c3_at 0x3073, 5, call near 0x705944 ; VA=00684090
c3_at 0x3078, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684095
c3_at 0x307b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684098
c3_at 0x307e, 5, call near 0x736ee4 ; VA=0068409B
c3_at 0x3083, 1, ret ; VA=006840A0
opaque 0x3084, 0x2834a1, 0x3
c3_at 0x3087, 5, call near 0x705944 ; VA=006840A4
c3_at 0x308c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006840A9
c3_at 0x308f, 3, mov eax, dword [byte eax + 0x6c] ; VA=006840AC
c3_at 0x3092, 4, movzx eax, byte [byte eax + 0x1c] ; VA=006840AF
c3_at 0x3096, 1, ret ; VA=006840B3
c3_at 0x3097, 5, call near 0x705944 ; VA=006840B4
c3_at 0x309c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006840B9
c3_at 0x309f, 3, mov eax, dword [byte eax + 0x6c] ; VA=006840BC
c3_at 0x30a2, 7, movzx eax, byte [dword eax + 0xe8] ; VA=006840BF
c3_at 0x30a9, 1, ret ; VA=006840C6
opaque 0x30aa, 0x2834c7, 0x1
c3_at 0x30ab, 1, push ebp ; VA=006840C8
c3_at 0x30ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006840C9
c3_at 0x30ae, 5, call near 0x705944 ; VA=006840CB
c3_at 0x30b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006840D0
c3_at 0x30b6, 3, mov eax, dword [byte eax + 0x6c] ; VA=006840D3
c3_at 0x30b9, 3, mov dl, byte [byte ebp + 8] ; VA=006840D6
c3_at 0x30bc, 6, mov byte [dword eax + 0xe8], dl ; VA=006840D9
c3_at 0x30c2, 1, pop ebp ; VA=006840DF
c3_at 0x30c3, 3, ret 4 ; VA=006840E0
opaque 0x30c6, 0x2834e3, 0x1
c3_at 0x30c7, 1, push ebp ; VA=006840E4
c3_at 0x30c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006840E5
c3_at 0x30ca, 5, call near 0x705944 ; VA=006840E7
c3_at 0x30cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006840EC
c3_at 0x30d2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006840EF
c3_at 0x30d5, 3, mov edx, dword [byte ebp + 8] ; VA=006840F2
c3_at 0x30d8, 5, call near 0x5b5ba0 ; VA=006840F5
c3_at 0x30dd, 1, pop ebp ; VA=006840FA
c3_at 0x30de, 3, ret 4 ; VA=006840FB
opaque 0x30e1, 0x2834fe, 0x2
c3_at 0x30e3, 5, call near 0x705944 ; VA=00684100
c3_at 0x30e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684105
c3_at 0x30eb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684108
c3_at 0x30ee, 7, movzx eax, byte [dword eax + 0xf1] ; VA=0068410B
c3_at 0x30f5, 1, ret ; VA=00684112
opaque 0x30f6, 0x283513, 0x1
c3_at 0x30f7, 1, push ebp ; VA=00684114
c3_at 0x30f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684115
c3_at 0x30fa, 5, call near 0x705944 ; VA=00684117
c3_at 0x30ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068411C
c3_at 0x3102, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068411F
c3_at 0x3105, 3, mov edx, dword [byte ebp + 8] ; VA=00684122
c3_at 0x3108, 5, call near 0x5b72c8 ; VA=00684125
c3_at 0x310d, 1, pop ebp ; VA=0068412A
c3_at 0x310e, 3, ret 4 ; VA=0068412B
opaque 0x3111, 0x28352e, 0x2
c3_at 0x3113, 1, push ebp ; VA=00684130
c3_at 0x3114, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684131
c3_at 0x3116, 5, call near 0x705944 ; VA=00684133
c3_at 0x311b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684138
c3_at 0x311e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068413B
c3_at 0x3121, 5, add eax, strict dword 0x88 ; VA=0068413E
c3_at 0x3126, 3, mov edx, dword [byte ebp + 8] ; VA=00684143
c3_at 0x3129, 5, call near 0x405454 ; VA=00684146
c3_at 0x312e, 1, pop ebp ; VA=0068414B
c3_at 0x312f, 3, ret 4 ; VA=0068414C
opaque 0x3132, 0x28354f, 0x1
c3_at 0x3133, 1, push ebp ; VA=00684150
c3_at 0x3134, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684151
c3_at 0x3136, 5, call near 0x705944 ; VA=00684153
c3_at 0x313b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684158
c3_at 0x313e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068415B
c3_at 0x3141, 5, add eax, strict dword 0x94 ; VA=0068415E
c3_at 0x3146, 3, mov edx, dword [byte ebp + 8] ; VA=00684163
c3_at 0x3149, 5, call near 0x405454 ; VA=00684166
c3_at 0x314e, 1, pop ebp ; VA=0068416B
c3_at 0x314f, 3, ret 4 ; VA=0068416C
opaque 0x3152, 0x28356f, 0x1
c3_at 0x3153, 1, push ebp ; VA=00684170
c3_at 0x3154, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684171
c3_at 0x3156, 5, call near 0x705944 ; VA=00684173
c3_at 0x315b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684178
c3_at 0x315e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068417B
c3_at 0x3161, 5, add eax, strict dword 0x90 ; VA=0068417E
c3_at 0x3166, 3, mov edx, dword [byte ebp + 8] ; VA=00684183
c3_at 0x3169, 5, call near 0x405454 ; VA=00684186
c3_at 0x316e, 1, pop ebp ; VA=0068418B
c3_at 0x316f, 3, ret 4 ; VA=0068418C
opaque 0x3172, 0x28358f, 0x1
c3_at 0x3173, 1, push ebp ; VA=00684190
c3_at 0x3174, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684191
c3_at 0x3176, 5, call near 0x705944 ; VA=00684193
c3_at 0x317b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684198
c3_at 0x317e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068419B
c3_at 0x3181, 5, add eax, strict dword 0x8c ; VA=0068419E
c3_at 0x3186, 3, mov edx, dword [byte ebp + 8] ; VA=006841A3
c3_at 0x3189, 5, call near 0x405454 ; VA=006841A6
c3_at 0x318e, 1, pop ebp ; VA=006841AB
c3_at 0x318f, 3, ret 4 ; VA=006841AC
opaque 0x3192, 0x2835af, 0x1
c3_at 0x3193, 1, push ebp ; VA=006841B0
c3_at 0x3194, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006841B1
c3_at 0x3196, 5, call near 0x705944 ; VA=006841B3
c3_at 0x319b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006841B8
c3_at 0x319e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006841BB
c3_at 0x31a1, 5, add eax, strict dword 0xc0 ; VA=006841BE
c3_at 0x31a6, 3, mov edx, dword [byte ebp + 8] ; VA=006841C3
c3_at 0x31a9, 5, call near 0x405454 ; VA=006841C6
c3_at 0x31ae, 1, pop ebp ; VA=006841CB
c3_at 0x31af, 3, ret 4 ; VA=006841CC
opaque 0x31b2, 0x2835cf, 0x1
c3_at 0x31b3, 5, call near 0x705944 ; VA=006841D0
c3_at 0x31b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006841D5
c3_at 0x31bb, 3, mov eax, dword [byte eax + 0x6c] ; VA=006841D8
c3_at 0x31be, 5, call near 0x5ba9d0 ; VA=006841DB
c3_at 0x31c3, 1, ret ; VA=006841E0
opaque 0x31c4, 0x2835e1, 0x3
c3_at 0x31c7, 1, push ebp ; VA=006841E4
c3_at 0x31c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006841E5
c3_at 0x31ca, 1, push ebx ; VA=006841E7
c3_at 0x31cb, 1, push esi ; VA=006841E8
c3_at 0x31cc, 1, push edi ; VA=006841E9
c3_at 0x31cd, 3, mov edi, dword [byte ebp + 8] ; VA=006841EA
c3_at 0x31d0, 5, call near 0x705944 ; VA=006841ED
c3_at 0x31d5, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006841F2
c3_at 0x31d7, 5, call near 0x70643c ; VA=006841F4
c3_at 0x31dc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006841F9
c3_at 0x31de, 2, je short 0x684247 ; VA=006841FB
c3_at 0x31e0, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006841FD
c3_at 0x31e2, 5, call near 0x895878 ; VA=006841FF
c3_at 0x31e7, 5, call near 0x705944 ; VA=00684204
c3_at 0x31ec, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684209
c3_at 0x31ef, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068420C
c3_at 0x31f2, 5, call near 0x5baaa8 ; VA=0068420F
c3_at 0x31f7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684214
c3_at 0x31f9, 1, dec ebx ; VA=00684216
c3_at 0x31fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684217
c3_at 0x31fc, 2, jl short 0x684247 ; VA=00684219
c3_at 0x31fe, 1, inc ebx ; VA=0068421B
c3_at 0x31ff, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0068421C
c3_at 0x3201, 5, mov edx, strict dword 0x684258 ; VA=0068421E
c3_at 0x3206, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00684223
c3_at 0x3208, 5, call near 0x895430 ; VA=00684225
c3_at 0x320d, 1, push eax ; VA=0068422A
c3_at 0x320e, 5, call near 0x705944 ; VA=0068422B
c3_at 0x3213, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684230
c3_at 0x3216, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684233
c3_at 0x3219, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00684236
c3_at 0x321b, 5, call near 0x5baa84 ; VA=00684238
c3_at 0x3220, 1, pop edx ; VA=0068423D
c3_at 0x3221, 2, mov ecx, dword [eax] ; VA=0068423E
c3_at 0x3223, 3, call dword [byte ecx + 0x10] ; VA=00684240
c3_at 0x3226, 1, inc esi ; VA=00684243
c3_at 0x3227, 1, dec ebx ; VA=00684244
c3_at 0x3228, 2, jne short 0x68421e ; VA=00684245
c3_at 0x322a, 1, pop edi ; VA=00684247
c3_at 0x322b, 1, pop esi ; VA=00684248
c3_at 0x322c, 1, pop ebx ; VA=00684249
c3_at 0x322d, 1, pop ebp ; VA=0068424A
c3_at 0x322e, 3, ret 4 ; VA=0068424B
opaque 0x3231, 0x28364e, 0xc
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006841E4 before LanSrvSetMapFile
c3_at 0x323f, 1, push ebp ; VA=0068425C
c3_at 0x3240, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068425D
c3_at 0x3242, 5, call near 0x705944 ; VA=0068425F
c3_at 0x3247, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684264
c3_at 0x324a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684267
c3_at 0x324d, 3, mov edx, dword [byte ebp + 8] ; VA=0068426A
c3_at 0x3250, 5, call near 0x5b5664 ; VA=0068426D
c3_at 0x3255, 1, pop ebp ; VA=00684272
c3_at 0x3256, 3, ret 4 ; VA=00684273
opaque 0x3259, 0x283676, 0x2
c3_at 0x325b, 1, push ebp ; VA=00684278
c3_at 0x325c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684279
c3_at 0x325e, 5, call near 0x705944 ; VA=0068427B
c3_at 0x3263, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684280
c3_at 0x3266, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684283
c3_at 0x3269, 3, mov edx, dword [byte ebp + 8] ; VA=00684286
c3_at 0x326c, 5, call near 0x5b569c ; VA=00684289
c3_at 0x3271, 1, pop ebp ; VA=0068428E
c3_at 0x3272, 3, ret 4 ; VA=0068428F
opaque 0x3275, 0x283692, 0x2
c3_at 0x3277, 1, push ebp ; VA=00684294
c3_at 0x3278, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684295
c3_at 0x327a, 5, call near 0x705944 ; VA=00684297
c3_at 0x327f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068429C
c3_at 0x3282, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068429F
c3_at 0x3285, 3, mov dl, byte [byte ebp + 8] ; VA=006842A2
c3_at 0x3288, 5, call near 0x5b5690 ; VA=006842A5
c3_at 0x328d, 1, pop ebp ; VA=006842AA
c3_at 0x328e, 3, ret 4 ; VA=006842AB
opaque 0x3291, 0x2836ae, 0x2
c3_at 0x3293, 1, push ebp ; VA=006842B0
c3_at 0x3294, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006842B1
c3_at 0x3296, 5, call near 0x705944 ; VA=006842B3
c3_at 0x329b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006842B8
c3_at 0x329e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006842BB
c3_at 0x32a1, 3, mov dl, byte [byte ebp + 8] ; VA=006842BE
c3_at 0x32a4, 5, call near 0x5b5684 ; VA=006842C1
c3_at 0x32a9, 1, pop ebp ; VA=006842C6
c3_at 0x32aa, 3, ret 4 ; VA=006842C7
opaque 0x32ad, 0x2836ca, 0x2
c3_at 0x32af, 1, push ebp ; VA=006842CC
c3_at 0x32b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006842CD
c3_at 0x32b2, 5, call near 0x705944 ; VA=006842CF
c3_at 0x32b7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006842D4
c3_at 0x32ba, 3, mov eax, dword [byte eax + 0x6c] ; VA=006842D7
c3_at 0x32bd, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006842DA
c3_at 0x32c0, 3, mov edx, dword [byte ebp + 8] ; VA=006842DD
c3_at 0x32c3, 5, call near 0x5b56a8 ; VA=006842E0
c3_at 0x32c8, 1, pop ebp ; VA=006842E5
c3_at 0x32c9, 3, ret 8 ; VA=006842E6
opaque 0x32cc, 0x2836e9, 0x3
c3_at 0x32cf, 1, push ebp ; VA=006842EC
c3_at 0x32d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006842ED
c3_at 0x32d2, 5, call near 0x705944 ; VA=006842EF
c3_at 0x32d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006842F4
c3_at 0x32da, 3, mov eax, dword [byte eax + 0x6c] ; VA=006842F7
c3_at 0x32dd, 3, mov dl, byte [byte ebp + 8] ; VA=006842FA
c3_at 0x32e0, 5, call near 0x5b575c ; VA=006842FD
c3_at 0x32e5, 1, pop ebp ; VA=00684302
c3_at 0x32e6, 3, ret 4 ; VA=00684303
opaque 0x32e9, 0x283706, 0x2
c3_at 0x32eb, 1, push ebp ; VA=00684308
c3_at 0x32ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684309
c3_at 0x32ee, 5, call near 0x705944 ; VA=0068430B
c3_at 0x32f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684310
c3_at 0x32f6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684313
c3_at 0x32f9, 3, mov edx, dword [byte ebp + 8] ; VA=00684316
c3_at 0x32fc, 5, call near 0x5b5754 ; VA=00684319
c3_at 0x3301, 1, pop ebp ; VA=0068431E
c3_at 0x3302, 3, ret 4 ; VA=0068431F
opaque 0x3305, 0x283722, 0x2
c3_at 0x3307, 1, push ebp ; VA=00684324
c3_at 0x3308, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684325
c3_at 0x330a, 5, call near 0x705944 ; VA=00684327
c3_at 0x330f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068432C
c3_at 0x3312, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068432F
c3_at 0x3315, 3, mov eax, dword [byte eax + 0x24] ; VA=00684332
c3_at 0x3318, 3, mov edx, dword [byte ebp + 0x14] ; VA=00684335
c3_at 0x331b, 3, mov dword [byte eax + 0xc], edx ; VA=00684338
c3_at 0x331e, 5, call near 0x705944 ; VA=0068433B
c3_at 0x3323, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684340
c3_at 0x3326, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684343
c3_at 0x3329, 3, mov eax, dword [byte eax + 0x24] ; VA=00684346
c3_at 0x332c, 3, add eax, strict byte 8 ; VA=00684349
c3_at 0x332f, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068434C
c3_at 0x3332, 5, call near 0x405454 ; VA=0068434F
c3_at 0x3337, 5, call near 0x705944 ; VA=00684354
c3_at 0x333c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684359
c3_at 0x333f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068435C
c3_at 0x3342, 3, mov eax, dword [byte eax + 0x24] ; VA=0068435F
c3_at 0x3345, 3, add eax, strict byte 4 ; VA=00684362
c3_at 0x3348, 3, mov edx, dword [byte ebp + 0xc] ; VA=00684365
c3_at 0x334b, 5, call near 0x405454 ; VA=00684368
c3_at 0x3350, 5, call near 0x705944 ; VA=0068436D
c3_at 0x3355, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684372
c3_at 0x3358, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684375
c3_at 0x335b, 3, mov eax, dword [byte eax + 0x24] ; VA=00684378
c3_at 0x335e, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068437B
c3_at 0x3360, 3, mov dword [byte eax + 0x28], edx ; VA=0068437D
c3_at 0x3363, 5, call near 0x705944 ; VA=00684380
c3_at 0x3368, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684385
c3_at 0x336b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684388
c3_at 0x336e, 3, mov edx, dword [byte ebp + 8] ; VA=0068438B
c3_at 0x3371, 5, call near 0x5b53a8 ; VA=0068438E
c3_at 0x3376, 1, pop ebp ; VA=00684393
c3_at 0x3377, 3, ret 0x10 ; VA=00684394
opaque 0x337a, 0x283797, 0x1
c3_at 0x337b, 1, push ebp ; VA=00684398
c3_at 0x337c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684399
c3_at 0x337e, 5, call near 0x705944 ; VA=0068439B
c3_at 0x3383, 3, mov eax, dword [byte eax + 0x4c] ; VA=006843A0
c3_at 0x3386, 3, mov eax, dword [byte eax + 0x6c] ; VA=006843A3
c3_at 0x3389, 3, mov eax, dword [byte eax + 0x24] ; VA=006843A6
c3_at 0x338c, 3, mov edx, dword [byte ebp + 0x14] ; VA=006843A9
c3_at 0x338f, 3, mov dword [byte eax + 0xc], edx ; VA=006843AC
c3_at 0x3392, 5, call near 0x705944 ; VA=006843AF
c3_at 0x3397, 3, mov eax, dword [byte eax + 0x4c] ; VA=006843B4
c3_at 0x339a, 3, mov eax, dword [byte eax + 0x6c] ; VA=006843B7
c3_at 0x339d, 3, mov eax, dword [byte eax + 0x24] ; VA=006843BA
c3_at 0x33a0, 3, add eax, strict byte 8 ; VA=006843BD
c3_at 0x33a3, 3, mov edx, dword [byte ebp + 0x10] ; VA=006843C0
c3_at 0x33a6, 5, call near 0x405454 ; VA=006843C3
c3_at 0x33ab, 5, call near 0x705944 ; VA=006843C8
c3_at 0x33b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006843CD
c3_at 0x33b3, 3, mov eax, dword [byte eax + 0x6c] ; VA=006843D0
c3_at 0x33b6, 3, mov eax, dword [byte eax + 0x24] ; VA=006843D3
c3_at 0x33b9, 3, add eax, strict byte 4 ; VA=006843D6
c3_at 0x33bc, 3, mov edx, dword [byte ebp + 0xc] ; VA=006843D9
c3_at 0x33bf, 5, call near 0x405454 ; VA=006843DC
c3_at 0x33c4, 5, call near 0x705944 ; VA=006843E1
c3_at 0x33c9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006843E6
c3_at 0x33cc, 3, mov eax, dword [byte eax + 0x6c] ; VA=006843E9
c3_at 0x33cf, 3, mov eax, dword [byte eax + 0x24] ; VA=006843EC
c3_at 0x33d2, 3, mov edx, dword [byte ebp + 0x18] ; VA=006843EF
c3_at 0x33d5, 2, neg edx ; VA=006843F2
c3_at 0x33d7, 3, mov dword [byte eax + 0x28], edx ; VA=006843F4
c3_at 0x33da, 5, call near 0x705944 ; VA=006843F7
c3_at 0x33df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006843FC
c3_at 0x33e2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006843FF
c3_at 0x33e5, 3, mov edx, dword [byte ebp + 8] ; VA=00684402
c3_at 0x33e8, 5, call near 0x5b53a8 ; VA=00684405
c3_at 0x33ed, 1, pop ebp ; VA=0068440A
c3_at 0x33ee, 3, ret 0x14 ; VA=0068440B
opaque 0x33f1, 0x28380e, 0x2
c3_at 0x33f3, 1, push ebp ; VA=00684410
c3_at 0x33f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684411
c3_at 0x33f6, 3, mov al, byte [byte ebp + 0x10] ; VA=00684413
c3_at 0x33f9, 1, push eax ; VA=00684416
c3_at 0x33fa, 5, call near 0x705944 ; VA=00684417
c3_at 0x33ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068441C
c3_at 0x3402, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068441F
c3_at 0x3405, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00684422
c3_at 0x3408, 3, mov edx, dword [byte ebp + 8] ; VA=00684425
c3_at 0x340b, 5, call near 0x5b5254 ; VA=00684428
c3_at 0x3410, 1, pop ebp ; VA=0068442D
c3_at 0x3411, 3, ret 0xc ; VA=0068442E
opaque 0x3414, 0x283831, 0x3
c3_at 0x3417, 1, push ebp ; VA=00684434
c3_at 0x3418, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684435
c3_at 0x341a, 5, call near 0x705944 ; VA=00684437
c3_at 0x341f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068443C
c3_at 0x3422, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068443F
c3_at 0x3425, 5, call near 0x5b5cc8 ; VA=00684442
c3_at 0x342a, 5, call near 0x705944 ; VA=00684447
c3_at 0x342f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068444C
c3_at 0x3432, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068444F
c3_at 0x3435, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00684452
c3_at 0x3438, 3, mov edx, dword [byte ebp + 8] ; VA=00684455
c3_at 0x343b, 5, call near 0x5b5db8 ; VA=00684458
c3_at 0x3440, 1, pop ebp ; VA=0068445D
c3_at 0x3441, 3, ret 8 ; VA=0068445E
opaque 0x3444, 0x283861, 0x3
c3_at 0x3447, 5, call near 0x705944 ; VA=00684464
c3_at 0x344c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684469
c3_at 0x344f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068446C
c3_at 0x3452, 5, call near 0x5b5e20 ; VA=0068446F
c3_at 0x3457, 1, ret ; VA=00684474
opaque 0x3458, 0x283875, 0x3
c3_at 0x345b, 5, call near 0x705944 ; VA=00684478
c3_at 0x3460, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068447D
c3_at 0x3463, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684480
c3_at 0x3466, 5, call near 0x5b5e88 ; VA=00684483
c3_at 0x346b, 1, ret ; VA=00684488
opaque 0x346c, 0x283889, 0x3
c3_at 0x346f, 5, call near 0x705944 ; VA=0068448C
c3_at 0x3474, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684491
c3_at 0x3477, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684494
c3_at 0x347a, 5, call near 0x5b5f08 ; VA=00684497
c3_at 0x347f, 1, ret ; VA=0068449C
opaque 0x3480, 0x28389d, 0x3
c3_at 0x3483, 1, push ebp ; VA=006844A0
c3_at 0x3484, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006844A1
c3_at 0x3486, 5, call near 0x705944 ; VA=006844A3
c3_at 0x348b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006844A8
c3_at 0x348e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006844AB
c3_at 0x3491, 3, mov edx, dword [byte ebp + 8] ; VA=006844AE
c3_at 0x3494, 5, call near 0x5b5f80 ; VA=006844B1
c3_at 0x3499, 1, pop ebp ; VA=006844B6
c3_at 0x349a, 3, ret 4 ; VA=006844B7
opaque 0x349d, 0x2838ba, 0x2
c3_at 0x349f, 1, push ebp ; VA=006844BC
c3_at 0x34a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006844BD
c3_at 0x34a2, 5, call near 0x705944 ; VA=006844BF
c3_at 0x34a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006844C4
c3_at 0x34aa, 3, mov eax, dword [byte eax + 0x6c] ; VA=006844C7
c3_at 0x34ad, 3, mov edx, dword [byte ebp + 8] ; VA=006844CA
c3_at 0x34b0, 5, call near 0x5b5ff8 ; VA=006844CD
c3_at 0x34b5, 1, pop ebp ; VA=006844D2
c3_at 0x34b6, 3, ret 4 ; VA=006844D3
opaque 0x34b9, 0x2838d6, 0x2
c3_at 0x34bb, 5, call near 0x705944 ; VA=006844D8
c3_at 0x34c0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006844DD
c3_at 0x34c3, 3, mov eax, dword [byte eax + 0x6c] ; VA=006844E0
c3_at 0x34c6, 5, call near 0x5b72c0 ; VA=006844E3
c3_at 0x34cb, 1, ret ; VA=006844E8
opaque 0x34cc, 0x2838e9, 0x3
c3_at 0x34cf, 5, call near 0x705944 ; VA=006844EC
c3_at 0x34d4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006844F1
c3_at 0x34d7, 3, mov eax, dword [byte eax + 0x6c] ; VA=006844F4
c3_at 0x34da, 5, call near 0x5baf0c ; VA=006844F7
c3_at 0x34df, 1, ret ; VA=006844FC
opaque 0x34e0, 0x2838fd, 0x3
c3_at 0x34e3, 5, call near 0x705944 ; VA=00684500
c3_at 0x34e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684505
c3_at 0x34eb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684508
c3_at 0x34ee, 5, call near 0x5bafc8 ; VA=0068450B
c3_at 0x34f3, 1, ret ; VA=00684510
opaque 0x34f4, 0x283911, 0x3
c3_at 0x34f7, 1, push ebp ; VA=00684514
c3_at 0x34f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684515
c3_at 0x34fa, 1, push ecx ; VA=00684517
c3_at 0x34fb, 1, push ebx ; VA=00684518
c3_at 0x34fc, 1, push esi ; VA=00684519
c3_at 0x34fd, 1, push edi ; VA=0068451A
c3_at 0x34fe, 5, call near 0x705944 ; VA=0068451B
c3_at 0x3503, 3, mov edx, dword [byte ebp + 8] ; VA=00684520
c3_at 0x3506, 5, call near 0x70643c ; VA=00684523
c3_at 0x350b, 3, mov dword [byte ebp - 4], eax ; VA=00684528
c3_at 0x350e, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068452B
c3_at 0x3510, 1, push ebp ; VA=0068452D
c3_at 0x3511, 5, push strict dword 0x6845ca ; VA=0068452E
c3_at 0x3516, 3, push dword fs:[edx] ; VA=00684533
c3_at 0x3519, 3, mov dword fs:[edx], esp ; VA=00684536
c3_at 0x351c, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00684539
c3_at 0x3520, 2, jne short 0x68454c ; VA=0068453D
c3_at 0x3522, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068453F
c3_at 0x3524, 1, pop edx ; VA=00684541
c3_at 0x3525, 1, pop ecx ; VA=00684542
c3_at 0x3526, 1, pop ecx ; VA=00684543
c3_at 0x3527, 3, mov dword fs:[eax], edx ; VA=00684544
c3_at 0x352a, 5, jmp near 0x6845d4 ; VA=00684547
c3_at 0x352f, 5, call near 0x705944 ; VA=0068454C
c3_at 0x3534, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684551
c3_at 0x3537, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684554
c3_at 0x353a, 5, call near 0x5b72c0 ; VA=00684557
c3_at 0x353f, 2, c3rr 0x84, al, al ; test al, al ; VA=0068455C
c3_at 0x3541, 2, jne short 0x68456a ; VA=0068455E
c3_at 0x3543, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684560
c3_at 0x3545, 1, pop edx ; VA=00684562
c3_at 0x3546, 1, pop ecx ; VA=00684563
c3_at 0x3547, 1, pop ecx ; VA=00684564
c3_at 0x3548, 3, mov dword fs:[eax], edx ; VA=00684565
c3_at 0x354b, 2, jmp short 0x6845d4 ; VA=00684568
c3_at 0x354d, 3, mov eax, dword [byte ebp - 4] ; VA=0068456A
c3_at 0x3550, 5, call near 0x895878 ; VA=0068456D
c3_at 0x3555, 5, call near 0x705944 ; VA=00684572
c3_at 0x355a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684577
c3_at 0x355d, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068457A
c3_at 0x3560, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068457D
c3_at 0x3563, 5, call near 0x5b362c ; VA=00684580
c3_at 0x3568, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684585
c3_at 0x356a, 1, dec ebx ; VA=00684587
c3_at 0x356b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684588
c3_at 0x356d, 2, jl short 0x6845c0 ; VA=0068458A
c3_at 0x356f, 1, inc ebx ; VA=0068458C
c3_at 0x3570, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0068458D
c3_at 0x3572, 5, call near 0x705944 ; VA=0068458F
c3_at 0x3577, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684594
c3_at 0x357a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684597
c3_at 0x357d, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068459A
c3_at 0x3580, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068459D
c3_at 0x3582, 5, call near 0x5b35f4 ; VA=0068459F
c3_at 0x3587, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006845A4
c3_at 0x3589, 5, mov edx, strict dword 0x6845e4 ; VA=006845A6
c3_at 0x358e, 3, mov eax, dword [byte ebp - 4] ; VA=006845AB
c3_at 0x3591, 5, call near 0x895430 ; VA=006845AE
c3_at 0x3596, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006845B3
c3_at 0x3598, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006845B5
c3_at 0x359a, 5, call near 0x5b3704 ; VA=006845B7
c3_at 0x359f, 1, inc esi ; VA=006845BC
c3_at 0x35a0, 1, dec ebx ; VA=006845BD
c3_at 0x35a1, 2, jne short 0x68458f ; VA=006845BE
c3_at 0x35a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006845C0
c3_at 0x35a5, 1, pop edx ; VA=006845C2
c3_at 0x35a6, 1, pop ecx ; VA=006845C3
c3_at 0x35a7, 1, pop ecx ; VA=006845C4
c3_at 0x35a8, 3, mov dword fs:[eax], edx ; VA=006845C5
c3_at 0x35ab, 2, jmp short 0x6845d4 ; VA=006845C8
opaque 0x35ad, 0x2839ca, 0xa
c3_at 0x35b7, 1, pop edi ; VA=006845D4
c3_at 0x35b8, 1, pop esi ; VA=006845D5
c3_at 0x35b9, 1, pop ebx ; VA=006845D6
c3_at 0x35ba, 1, pop ecx ; VA=006845D7
c3_at 0x35bb, 1, pop ebp ; VA=006845D8
c3_at 0x35bc, 3, ret 4 ; VA=006845D9
    dd -1 ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x684514 at 0x6845ae
    dd 0x6845e5 - 0x6845e4 ; payload extent ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x684514 at 0x6845ae
    db 0x2a ; DirectLiterals[328].payload
    db 0 ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x684514 at 0x6845ae
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00684514 before sub_006845E8
c3_at 0x35cb, 1, push ebp ; VA=006845E8
c3_at 0x35cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006845E9
c3_at 0x35ce, 1, push ecx ; VA=006845EB
c3_at 0x35cf, 1, push ebx ; VA=006845EC
c3_at 0x35d0, 1, push esi ; VA=006845ED
c3_at 0x35d1, 1, push edi ; VA=006845EE
c3_at 0x35d2, 5, call near 0x705944 ; VA=006845EF
c3_at 0x35d7, 3, mov edx, dword [byte ebp + 8] ; VA=006845F4
c3_at 0x35da, 5, call near 0x70643c ; VA=006845F7
c3_at 0x35df, 3, mov dword [byte ebp - 4], eax ; VA=006845FC
c3_at 0x35e2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006845FF
c3_at 0x35e4, 1, push ebp ; VA=00684601
c3_at 0x35e5, 5, push strict dword 0x68469e ; VA=00684602
c3_at 0x35ea, 3, push dword fs:[eax] ; VA=00684607
c3_at 0x35ed, 3, mov dword fs:[eax], esp ; VA=0068460A
c3_at 0x35f0, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=0068460D
c3_at 0x35f4, 2, jne short 0x684620 ; VA=00684611
c3_at 0x35f6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684613
c3_at 0x35f8, 1, pop edx ; VA=00684615
c3_at 0x35f9, 1, pop ecx ; VA=00684616
c3_at 0x35fa, 1, pop ecx ; VA=00684617
c3_at 0x35fb, 3, mov dword fs:[eax], edx ; VA=00684618
c3_at 0x35fe, 5, jmp near 0x6846a8 ; VA=0068461B
c3_at 0x3603, 5, call near 0x705944 ; VA=00684620
c3_at 0x3608, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684625
c3_at 0x360b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684628
c3_at 0x360e, 5, call near 0x5b72c0 ; VA=0068462B
c3_at 0x3613, 2, c3rr 0x84, al, al ; test al, al ; VA=00684630
c3_at 0x3615, 2, jne short 0x68463e ; VA=00684632
c3_at 0x3617, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684634
c3_at 0x3619, 1, pop edx ; VA=00684636
c3_at 0x361a, 1, pop ecx ; VA=00684637
c3_at 0x361b, 1, pop ecx ; VA=00684638
c3_at 0x361c, 3, mov dword fs:[eax], edx ; VA=00684639
c3_at 0x361f, 2, jmp short 0x6846a8 ; VA=0068463C
c3_at 0x3621, 3, mov eax, dword [byte ebp - 4] ; VA=0068463E
c3_at 0x3624, 5, call near 0x895878 ; VA=00684641
c3_at 0x3629, 5, call near 0x705944 ; VA=00684646
c3_at 0x362e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068464B
c3_at 0x3631, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068464E
c3_at 0x3634, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684651
c3_at 0x3637, 5, call near 0x5b36b4 ; VA=00684654
c3_at 0x363c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684659
c3_at 0x363e, 1, dec ebx ; VA=0068465B
c3_at 0x363f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068465C
c3_at 0x3641, 2, jl short 0x684694 ; VA=0068465E
c3_at 0x3643, 1, inc ebx ; VA=00684660
c3_at 0x3644, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00684661
c3_at 0x3646, 5, call near 0x705944 ; VA=00684663
c3_at 0x364b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684668
c3_at 0x364e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068466B
c3_at 0x3651, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068466E
c3_at 0x3654, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00684671
c3_at 0x3656, 5, call near 0x5b3634 ; VA=00684673
c3_at 0x365b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00684678
c3_at 0x365d, 5, mov edx, strict dword 0x6846b8 ; VA=0068467A
c3_at 0x3662, 3, mov eax, dword [byte ebp - 4] ; VA=0068467F
c3_at 0x3665, 5, call near 0x895430 ; VA=00684682
c3_at 0x366a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00684687
c3_at 0x366c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684689
c3_at 0x366e, 5, call near 0x5b39c4 ; VA=0068468B
c3_at 0x3673, 1, inc edi ; VA=00684690
c3_at 0x3674, 1, dec ebx ; VA=00684691
c3_at 0x3675, 2, jne short 0x684663 ; VA=00684692
c3_at 0x3677, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684694
c3_at 0x3679, 1, pop edx ; VA=00684696
c3_at 0x367a, 1, pop ecx ; VA=00684697
c3_at 0x367b, 1, pop ecx ; VA=00684698
c3_at 0x367c, 3, mov dword fs:[eax], edx ; VA=00684699
c3_at 0x367f, 2, jmp short 0x6846a8 ; VA=0068469C
opaque 0x3681, 0x283a9e, 0xa
c3_at 0x368b, 1, pop edi ; VA=006846A8
c3_at 0x368c, 1, pop esi ; VA=006846A9
c3_at 0x368d, 1, pop ebx ; VA=006846AA
c3_at 0x368e, 1, pop ecx ; VA=006846AB
c3_at 0x368f, 1, pop ebp ; VA=006846AC
c3_at 0x3690, 3, ret 4 ; VA=006846AD
    dd -1 ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6845e8 at 0x684682
    dd 0x6846b9 - 0x6846b8 ; payload extent ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6845e8 at 0x684682
    db 0x2a ; DirectLiterals[329].payload
    db 0 ; AnsiString passed to C3OSWGraph.TOSWParserStruct.FindOrCreate by 0x6845e8 at 0x684682
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006845E8 before LanPublicServerSendMessage
c3_at 0x369f, 1, push ebp ; VA=006846BC
c3_at 0x36a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006846BD
c3_at 0x36a2, 5, call near 0x705944 ; VA=006846BF
c3_at 0x36a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006846C4
c3_at 0x36aa, 3, mov eax, dword [byte eax + 0x6c] ; VA=006846C7
c3_at 0x36ad, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006846CA
c3_at 0x36b0, 3, mov edx, dword [byte ebp + 8] ; VA=006846CD
c3_at 0x36b3, 5, call near 0x5b6070 ; VA=006846D0
c3_at 0x36b8, 1, pop ebp ; VA=006846D5
c3_at 0x36b9, 3, ret 8 ; VA=006846D6
opaque 0x36bc, 0x283ad9, 0x3
c3_at 0x36bf, 1, push ebp ; VA=006846DC
c3_at 0x36c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006846DD
c3_at 0x36c2, 5, call near 0x705944 ; VA=006846DF
c3_at 0x36c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006846E4
c3_at 0x36ca, 3, mov eax, dword [byte eax + 0x6c] ; VA=006846E7
c3_at 0x36cd, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006846EA
c3_at 0x36d0, 3, mov edx, dword [byte ebp + 8] ; VA=006846ED
c3_at 0x36d3, 5, call near 0x5b6114 ; VA=006846F0
c3_at 0x36d8, 1, pop ebp ; VA=006846F5
c3_at 0x36d9, 3, ret 8 ; VA=006846F6
opaque 0x36dc, 0x283af9, 0x3
c3_at 0x36df, 1, push ebp ; VA=006846FC
c3_at 0x36e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006846FD
c3_at 0x36e2, 1, push ebx ; VA=006846FF
c3_at 0x36e3, 3, mov ebx, dword [byte ebp + 0x10] ; VA=00684700
c3_at 0x36e6, 5, call near 0x705944 ; VA=00684703
c3_at 0x36eb, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00684708
c3_at 0x36ed, 5, call near 0x70643c ; VA=0068470A
c3_at 0x36f2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068470F
c3_at 0x36f4, 2, je short 0x68472a ; VA=00684711
c3_at 0x36f6, 1, push ebx ; VA=00684713
c3_at 0x36f7, 5, call near 0x705944 ; VA=00684714
c3_at 0x36fc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684719
c3_at 0x36ff, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068471C
c3_at 0x3702, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0068471F
c3_at 0x3705, 3, mov edx, dword [byte ebp + 8] ; VA=00684722
c3_at 0x3708, 5, call near 0x5b61b8 ; VA=00684725
c3_at 0x370d, 1, pop ebx ; VA=0068472A
c3_at 0x370e, 1, pop ebp ; VA=0068472B
c3_at 0x370f, 3, ret 0xc ; VA=0068472C
opaque 0x3712, 0x283b2f, 0x1
c3_at 0x3713, 1, push ebp ; VA=00684730
c3_at 0x3714, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684731
c3_at 0x3716, 5, call near 0x705944 ; VA=00684733
c3_at 0x371b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684738
c3_at 0x371e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068473B
c3_at 0x3721, 3, mov edx, dword [byte ebp + 8] ; VA=0068473E
c3_at 0x3724, 5, call near 0x5b6448 ; VA=00684741
c3_at 0x3729, 1, pop ebp ; VA=00684746
c3_at 0x372a, 3, ret 4 ; VA=00684747
opaque 0x372d, 0x283b4a, 0x2
c3_at 0x372f, 5, call near 0x705944 ; VA=0068474C
c3_at 0x3734, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684751
c3_at 0x3737, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684754
c3_at 0x373a, 5, call near 0x5b64c0 ; VA=00684757
c3_at 0x373f, 1, ret ; VA=0068475C
opaque 0x3740, 0x283b5d, 0x3
c3_at 0x3743, 1, push ebp ; VA=00684760
c3_at 0x3744, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684761
c3_at 0x3746, 5, call near 0x705944 ; VA=00684763
c3_at 0x374b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684768
c3_at 0x374e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068476B
c3_at 0x3751, 3, mov edx, dword [byte ebp + 8] ; VA=0068476E
c3_at 0x3754, 5, call near 0x5b652c ; VA=00684771
c3_at 0x3759, 1, pop ebp ; VA=00684776
c3_at 0x375a, 3, ret 4 ; VA=00684777
opaque 0x375d, 0x283b7a, 0x2
c3_at 0x375f, 5, call near 0x705944 ; VA=0068477C
c3_at 0x3764, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684781
c3_at 0x3767, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684784
c3_at 0x376a, 5, call near 0x5b63d4 ; VA=00684787
c3_at 0x376f, 1, ret ; VA=0068478C
opaque 0x3770, 0x283b8d, 0x3
c3_at 0x3773, 5, call near 0x705944 ; VA=00684790
c3_at 0x3778, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684795
c3_at 0x377b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684798
c3_at 0x377e, 6, mov eax, dword [dword eax + 0x98] ; VA=0068479B
c3_at 0x3784, 1, ret ; VA=006847A1
opaque 0x3785, 0x283ba2, 0x2
c3_at 0x3787, 5, call near 0x705944 ; VA=006847A4
c3_at 0x378c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006847A9
c3_at 0x378f, 3, mov eax, dword [byte eax + 0x6c] ; VA=006847AC
c3_at 0x3792, 6, mov eax, dword [dword eax + 0x9c] ; VA=006847AF
c3_at 0x3798, 1, ret ; VA=006847B5
opaque 0x3799, 0x283bb6, 0x2
c3_at 0x379b, 1, push ebp ; VA=006847B8
c3_at 0x379c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006847B9
c3_at 0x379e, 5, call near 0x705944 ; VA=006847BB
c3_at 0x37a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006847C0
c3_at 0x37a6, 3, mov eax, dword [byte eax + 0x6c] ; VA=006847C3
c3_at 0x37a9, 6, mov edx, dword [dword eax + 0xa0] ; VA=006847C6
c3_at 0x37af, 3, mov eax, dword [byte ebp + 8] ; VA=006847CC
c3_at 0x37b2, 5, call near 0x405454 ; VA=006847CF
c3_at 0x37b7, 1, pop ebp ; VA=006847D4
c3_at 0x37b8, 3, ret 4 ; VA=006847D5
c3_at 0x37bb, 1, push ebp ; VA=006847D8
c3_at 0x37bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006847D9
c3_at 0x37be, 1, push ecx ; VA=006847DB
c3_at 0x37bf, 1, push ebx ; VA=006847DC
c3_at 0x37c0, 1, push esi ; VA=006847DD
c3_at 0x37c1, 1, push edi ; VA=006847DE
c3_at 0x37c2, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006847DF
c3_at 0x37c4, 1, push ebp ; VA=006847E1
c3_at 0x37c5, 5, push strict dword 0x68485a ; VA=006847E2
c3_at 0x37ca, 3, push dword fs:[edx] ; VA=006847E7
c3_at 0x37cd, 3, mov dword fs:[edx], esp ; VA=006847EA
c3_at 0x37d0, 5, call near 0x705944 ; VA=006847ED
c3_at 0x37d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006847F2
c3_at 0x37d8, 3, mov eax, dword [byte eax + 0x6c] ; VA=006847F5
c3_at 0x37db, 5, call near 0x5b72c0 ; VA=006847F8
c3_at 0x37e0, 2, c3rr 0x84, al, al ; test al, al ; VA=006847FD
c3_at 0x37e2, 2, jne short 0x68480b ; VA=006847FF
c3_at 0x37e4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684801
c3_at 0x37e6, 1, pop edx ; VA=00684803
c3_at 0x37e7, 1, pop ecx ; VA=00684804
c3_at 0x37e8, 1, pop ecx ; VA=00684805
c3_at 0x37e9, 3, mov dword fs:[eax], edx ; VA=00684806
c3_at 0x37ec, 2, jmp short 0x684864 ; VA=00684809
c3_at 0x37ee, 5, call near 0x705944 ; VA=0068480B
c3_at 0x37f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684810
c3_at 0x37f6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684813
c3_at 0x37f9, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684816
c3_at 0x37fc, 3, mov edx, dword [byte ebp + 8] ; VA=00684819
c3_at 0x37ff, 5, call near 0x5b35f4 ; VA=0068481C
c3_at 0x3804, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684821
c3_at 0x3806, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684823
c3_at 0x3808, 2, je short 0x68483c ; VA=00684825
c3_at 0x380a, 5, call near 0x705944 ; VA=00684827
c3_at 0x380f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068482C
c3_at 0x3812, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068482F
c3_at 0x3815, 3, mov edx, dword [byte ebx + 0x10] ; VA=00684832
c3_at 0x3818, 5, call near 0x5bab04 ; VA=00684835
c3_at 0x381d, 2, jmp short 0x68483e ; VA=0068483A
c3_at 0x381f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068483C
c3_at 0x3821, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068483E
c3_at 0x3823, 2, je short 0x68484b ; VA=00684840
c3_at 0x3825, 4, movsx eax, byte [byte eax + 0x14] ; VA=00684842
c3_at 0x3829, 3, mov dword [byte ebp - 4], eax ; VA=00684846
c3_at 0x382c, 2, jmp short 0x684850 ; VA=00684849
c3_at 0x382e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068484B
c3_at 0x3830, 3, mov dword [byte ebp - 4], eax ; VA=0068484D
c3_at 0x3833, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684850
c3_at 0x3835, 1, pop edx ; VA=00684852
c3_at 0x3836, 1, pop ecx ; VA=00684853
c3_at 0x3837, 1, pop ecx ; VA=00684854
c3_at 0x3838, 3, mov dword fs:[eax], edx ; VA=00684855
c3_at 0x383b, 2, jmp short 0x684864 ; VA=00684858
opaque 0x383d, 0x283c5a, 0xa
c3_at 0x3847, 3, mov eax, dword [byte ebp - 4] ; VA=00684864
c3_at 0x384a, 1, pop edi ; VA=00684867
c3_at 0x384b, 1, pop esi ; VA=00684868
c3_at 0x384c, 1, pop ebx ; VA=00684869
c3_at 0x384d, 1, pop ecx ; VA=0068486A
c3_at 0x384e, 1, pop ebp ; VA=0068486B
c3_at 0x384f, 3, ret 4 ; VA=0068486C
opaque 0x3852, 0x283c6f, 0x1
c3_at 0x3853, 1, push ebp ; VA=00684870
c3_at 0x3854, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684871
c3_at 0x3856, 1, push ecx ; VA=00684873
c3_at 0x3857, 1, push ebx ; VA=00684874
c3_at 0x3858, 1, push esi ; VA=00684875
c3_at 0x3859, 1, push edi ; VA=00684876
c3_at 0x385a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684877
c3_at 0x385c, 1, push ebp ; VA=00684879
c3_at 0x385d, 5, push strict dword 0x6848d2 ; VA=0068487A
c3_at 0x3862, 3, push dword fs:[edx] ; VA=0068487F
c3_at 0x3865, 3, mov dword fs:[edx], esp ; VA=00684882
c3_at 0x3868, 5, call near 0x705944 ; VA=00684885
c3_at 0x386d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068488A
c3_at 0x3870, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068488D
c3_at 0x3873, 5, call near 0x5b72c0 ; VA=00684890
c3_at 0x3878, 2, c3rr 0x84, al, al ; test al, al ; VA=00684895
c3_at 0x387a, 2, jne short 0x6848a3 ; VA=00684897
c3_at 0x387c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684899
c3_at 0x387e, 1, pop edx ; VA=0068489B
c3_at 0x387f, 1, pop ecx ; VA=0068489C
c3_at 0x3880, 1, pop ecx ; VA=0068489D
c3_at 0x3881, 3, mov dword fs:[eax], edx ; VA=0068489E
c3_at 0x3884, 2, jmp short 0x6848dc ; VA=006848A1
c3_at 0x3886, 5, call near 0x705944 ; VA=006848A3
c3_at 0x388b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006848A8
c3_at 0x388e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006848AB
c3_at 0x3891, 3, mov edx, dword [byte ebp + 8] ; VA=006848AE
c3_at 0x3894, 5, call near 0x5bab04 ; VA=006848B1
c3_at 0x3899, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006848B6
c3_at 0x389b, 2, je short 0x6848c3 ; VA=006848B8
c3_at 0x389d, 4, movsx eax, byte [byte eax + 0x14] ; VA=006848BA
c3_at 0x38a1, 3, mov dword [byte ebp - 4], eax ; VA=006848BE
c3_at 0x38a4, 2, jmp short 0x6848c8 ; VA=006848C1
c3_at 0x38a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006848C3
c3_at 0x38a8, 3, mov dword [byte ebp - 4], eax ; VA=006848C5
c3_at 0x38ab, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006848C8
c3_at 0x38ad, 1, pop edx ; VA=006848CA
c3_at 0x38ae, 1, pop ecx ; VA=006848CB
c3_at 0x38af, 1, pop ecx ; VA=006848CC
c3_at 0x38b0, 3, mov dword fs:[eax], edx ; VA=006848CD
c3_at 0x38b3, 2, jmp short 0x6848dc ; VA=006848D0
opaque 0x38b5, 0x283cd2, 0xa
c3_at 0x38bf, 3, mov eax, dword [byte ebp - 4] ; VA=006848DC
c3_at 0x38c2, 1, pop edi ; VA=006848DF
c3_at 0x38c3, 1, pop esi ; VA=006848E0
c3_at 0x38c4, 1, pop ebx ; VA=006848E1
c3_at 0x38c5, 1, pop ecx ; VA=006848E2
c3_at 0x38c6, 1, pop ebp ; VA=006848E3
c3_at 0x38c7, 3, ret 4 ; VA=006848E4
opaque 0x38ca, 0x283ce7, 0x1
c3_at 0x38cb, 1, push ebp ; VA=006848E8
c3_at 0x38cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006848E9
c3_at 0x38ce, 1, push ecx ; VA=006848EB
c3_at 0x38cf, 1, push ebx ; VA=006848EC
c3_at 0x38d0, 1, push esi ; VA=006848ED
c3_at 0x38d1, 1, push edi ; VA=006848EE
c3_at 0x38d2, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006848EF
c3_at 0x38d4, 1, push ebp ; VA=006848F1
c3_at 0x38d5, 5, push strict dword 0x684968 ; VA=006848F2
c3_at 0x38da, 3, push dword fs:[edx] ; VA=006848F7
c3_at 0x38dd, 3, mov dword fs:[edx], esp ; VA=006848FA
c3_at 0x38e0, 5, call near 0x705944 ; VA=006848FD
c3_at 0x38e5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684902
c3_at 0x38e8, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684905
c3_at 0x38eb, 5, call near 0x5b72c0 ; VA=00684908
c3_at 0x38f0, 2, c3rr 0x84, al, al ; test al, al ; VA=0068490D
c3_at 0x38f2, 2, jne short 0x68491b ; VA=0068490F
c3_at 0x38f4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684911
c3_at 0x38f6, 1, pop edx ; VA=00684913
c3_at 0x38f7, 1, pop ecx ; VA=00684914
c3_at 0x38f8, 1, pop ecx ; VA=00684915
c3_at 0x38f9, 3, mov dword fs:[eax], edx ; VA=00684916
c3_at 0x38fc, 2, jmp short 0x684972 ; VA=00684919
c3_at 0x38fe, 5, call near 0x705944 ; VA=0068491B
c3_at 0x3903, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684920
c3_at 0x3906, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684923
c3_at 0x3909, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684926
c3_at 0x390c, 3, mov edx, dword [byte ebp + 8] ; VA=00684929
c3_at 0x390f, 5, call near 0x5b35f4 ; VA=0068492C
c3_at 0x3914, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684931
c3_at 0x3916, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684933
c3_at 0x3918, 2, je short 0x68494c ; VA=00684935
c3_at 0x391a, 5, call near 0x705944 ; VA=00684937
c3_at 0x391f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068493C
c3_at 0x3922, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068493F
c3_at 0x3925, 3, mov edx, dword [byte ebx + 0x10] ; VA=00684942
c3_at 0x3928, 5, call near 0x5bab04 ; VA=00684945
c3_at 0x392d, 2, jmp short 0x68494e ; VA=0068494A
c3_at 0x392f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068494C
c3_at 0x3931, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068494E
c3_at 0x3933, 2, je short 0x68495a ; VA=00684950
c3_at 0x3935, 3, mov al, byte [byte eax + 0xc] ; VA=00684952
c3_at 0x3938, 3, mov byte [byte ebp - 1], al ; VA=00684955
c3_at 0x393b, 2, jmp short 0x68495e ; VA=00684958
c3_at 0x393d, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=0068495A
c3_at 0x3941, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068495E
c3_at 0x3943, 1, pop edx ; VA=00684960
c3_at 0x3944, 1, pop ecx ; VA=00684961
c3_at 0x3945, 1, pop ecx ; VA=00684962
c3_at 0x3946, 3, mov dword fs:[eax], edx ; VA=00684963
c3_at 0x3949, 2, jmp short 0x684972 ; VA=00684966
opaque 0x394b, 0x283d68, 0xa
c3_at 0x3955, 3, mov al, byte [byte ebp - 1] ; VA=00684972
c3_at 0x3958, 1, pop edi ; VA=00684975
c3_at 0x3959, 1, pop esi ; VA=00684976
c3_at 0x395a, 1, pop ebx ; VA=00684977
c3_at 0x395b, 1, pop ecx ; VA=00684978
c3_at 0x395c, 1, pop ebp ; VA=00684979
c3_at 0x395d, 3, ret 4 ; VA=0068497A
opaque 0x3960, 0x283d7d, 0x3
c3_at 0x3963, 1, push ebp ; VA=00684980
c3_at 0x3964, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684981
c3_at 0x3966, 1, push ecx ; VA=00684983
c3_at 0x3967, 1, push ebx ; VA=00684984
c3_at 0x3968, 1, push esi ; VA=00684985
c3_at 0x3969, 1, push edi ; VA=00684986
c3_at 0x396a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684987
c3_at 0x396c, 1, push ebp ; VA=00684989
c3_at 0x396d, 5, push strict dword 0x6849e0 ; VA=0068498A
c3_at 0x3972, 3, push dword fs:[edx] ; VA=0068498F
c3_at 0x3975, 3, mov dword fs:[edx], esp ; VA=00684992
c3_at 0x3978, 5, call near 0x705944 ; VA=00684995
c3_at 0x397d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068499A
c3_at 0x3980, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068499D
c3_at 0x3983, 5, call near 0x5b72c0 ; VA=006849A0
c3_at 0x3988, 2, c3rr 0x84, al, al ; test al, al ; VA=006849A5
c3_at 0x398a, 2, jne short 0x6849b3 ; VA=006849A7
c3_at 0x398c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006849A9
c3_at 0x398e, 1, pop edx ; VA=006849AB
c3_at 0x398f, 1, pop ecx ; VA=006849AC
c3_at 0x3990, 1, pop ecx ; VA=006849AD
c3_at 0x3991, 3, mov dword fs:[eax], edx ; VA=006849AE
c3_at 0x3994, 2, jmp short 0x6849ea ; VA=006849B1
c3_at 0x3996, 5, call near 0x705944 ; VA=006849B3
c3_at 0x399b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006849B8
c3_at 0x399e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006849BB
c3_at 0x39a1, 3, mov edx, dword [byte ebp + 8] ; VA=006849BE
c3_at 0x39a4, 5, call near 0x5bab04 ; VA=006849C1
c3_at 0x39a9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006849C6
c3_at 0x39ab, 2, je short 0x6849d2 ; VA=006849C8
c3_at 0x39ad, 3, mov al, byte [byte eax + 0xc] ; VA=006849CA
c3_at 0x39b0, 3, mov byte [byte ebp - 1], al ; VA=006849CD
c3_at 0x39b3, 2, jmp short 0x6849d6 ; VA=006849D0
c3_at 0x39b5, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006849D2
c3_at 0x39b9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006849D6
c3_at 0x39bb, 1, pop edx ; VA=006849D8
c3_at 0x39bc, 1, pop ecx ; VA=006849D9
c3_at 0x39bd, 1, pop ecx ; VA=006849DA
c3_at 0x39be, 3, mov dword fs:[eax], edx ; VA=006849DB
c3_at 0x39c1, 2, jmp short 0x6849ea ; VA=006849DE
opaque 0x39c3, 0x283de0, 0xa
c3_at 0x39cd, 3, mov al, byte [byte ebp - 1] ; VA=006849EA
c3_at 0x39d0, 1, pop edi ; VA=006849ED
c3_at 0x39d1, 1, pop esi ; VA=006849EE
c3_at 0x39d2, 1, pop ebx ; VA=006849EF
c3_at 0x39d3, 1, pop ecx ; VA=006849F0
c3_at 0x39d4, 1, pop ebp ; VA=006849F1
c3_at 0x39d5, 3, ret 4 ; VA=006849F2
opaque 0x39d8, 0x283df5, 0x3
c3_at 0x39db, 1, push ebp ; VA=006849F8
c3_at 0x39dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006849F9
c3_at 0x39de, 1, push ecx ; VA=006849FB
c3_at 0x39df, 1, push ebx ; VA=006849FC
c3_at 0x39e0, 1, push esi ; VA=006849FD
c3_at 0x39e1, 1, push edi ; VA=006849FE
c3_at 0x39e2, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006849FF
c3_at 0x39e6, 5, call near 0x705944 ; VA=00684A03
c3_at 0x39eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00684A08
c3_at 0x39ee, 5, call near 0x70643c ; VA=00684A0B
c3_at 0x39f3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684A10
c3_at 0x39f5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684A12
c3_at 0x39f7, 1, push ebp ; VA=00684A14
c3_at 0x39f8, 5, push strict dword 0x684a86 ; VA=00684A15
c3_at 0x39fd, 3, push dword fs:[eax] ; VA=00684A1A
c3_at 0x3a00, 3, mov dword fs:[eax], esp ; VA=00684A1D
c3_at 0x3a03, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684A20
c3_at 0x3a05, 2, jne short 0x684a2e ; VA=00684A22
c3_at 0x3a07, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684A24
c3_at 0x3a09, 1, pop edx ; VA=00684A26
c3_at 0x3a0a, 1, pop ecx ; VA=00684A27
c3_at 0x3a0b, 1, pop ecx ; VA=00684A28
c3_at 0x3a0c, 3, mov dword fs:[eax], edx ; VA=00684A29
c3_at 0x3a0f, 2, jmp short 0x684a90 ; VA=00684A2C
c3_at 0x3a11, 5, call near 0x705944 ; VA=00684A2E
c3_at 0x3a16, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684A33
c3_at 0x3a19, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684A36
c3_at 0x3a1c, 5, call near 0x5b72c0 ; VA=00684A39
c3_at 0x3a21, 2, c3rr 0x84, al, al ; test al, al ; VA=00684A3E
c3_at 0x3a23, 2, jne short 0x684a4c ; VA=00684A40
c3_at 0x3a25, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684A42
c3_at 0x3a27, 1, pop edx ; VA=00684A44
c3_at 0x3a28, 1, pop ecx ; VA=00684A45
c3_at 0x3a29, 1, pop ecx ; VA=00684A46
c3_at 0x3a2a, 3, mov dword fs:[eax], edx ; VA=00684A47
c3_at 0x3a2d, 2, jmp short 0x684a90 ; VA=00684A4A
c3_at 0x3a2f, 5, call near 0x705944 ; VA=00684A4C
c3_at 0x3a34, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684A51
c3_at 0x3a37, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684A54
c3_at 0x3a3a, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684A57
c3_at 0x3a3d, 3, mov edx, dword [byte ebp + 8] ; VA=00684A5A
c3_at 0x3a40, 5, call near 0x5b35f4 ; VA=00684A5D
c3_at 0x3a45, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00684A62
c3_at 0x3a47, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00684A64
c3_at 0x3a49, 2, je short 0x684a7c ; VA=00684A66
c3_at 0x3a4b, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00684A68
c3_at 0x3a4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00684A6C
c3_at 0x3a51, 5, call near 0x895878 ; VA=00684A6E
c3_at 0x3a56, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00684A73
c3_at 0x3a58, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684A75
c3_at 0x3a5a, 5, call near 0x5b3704 ; VA=00684A77
c3_at 0x3a5f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684A7C
c3_at 0x3a61, 1, pop edx ; VA=00684A7E
c3_at 0x3a62, 1, pop ecx ; VA=00684A7F
c3_at 0x3a63, 1, pop ecx ; VA=00684A80
c3_at 0x3a64, 3, mov dword fs:[eax], edx ; VA=00684A81
c3_at 0x3a67, 2, jmp short 0x684a90 ; VA=00684A84
opaque 0x3a69, 0x283e86, 0xa
c3_at 0x3a73, 3, mov al, byte [byte ebp - 1] ; VA=00684A90
c3_at 0x3a76, 1, pop edi ; VA=00684A93
c3_at 0x3a77, 1, pop esi ; VA=00684A94
c3_at 0x3a78, 1, pop ebx ; VA=00684A95
c3_at 0x3a79, 1, pop ecx ; VA=00684A96
c3_at 0x3a7a, 1, pop ebp ; VA=00684A97
c3_at 0x3a7b, 3, ret 8 ; VA=00684A98
opaque 0x3a7e, 0x283e9b, 0x1
c3_at 0x3a7f, 1, push ebp ; VA=00684A9C
c3_at 0x3a80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684A9D
c3_at 0x3a82, 3, mov eax, dword [byte ebp + 0xc] ; VA=00684A9F
c3_at 0x3a85, 1, push eax ; VA=00684AA2
c3_at 0x3a86, 3, mov eax, dword [byte ebp + 8] ; VA=00684AA3
c3_at 0x3a89, 1, push eax ; VA=00684AA6
c3_at 0x3a8a, 5, call near 0x685298 ; VA=00684AA7
c3_at 0x3a8f, 1, push eax ; VA=00684AAC
c3_at 0x3a90, 5, call near 0x6849f8 ; VA=00684AAD
c3_at 0x3a95, 1, pop ebp ; VA=00684AB2
c3_at 0x3a96, 3, ret 8 ; VA=00684AB3
opaque 0x3a99, 0x283eb6, 0x2
c3_at 0x3a9b, 1, push ebp ; VA=00684AB8
c3_at 0x3a9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684AB9
c3_at 0x3a9e, 1, push ebx ; VA=00684ABB
c3_at 0x3a9f, 1, push esi ; VA=00684ABC
c3_at 0x3aa0, 1, push edi ; VA=00684ABD
c3_at 0x3aa1, 3, mov esi, dword [byte ebp + 8] ; VA=00684ABE
c3_at 0x3aa4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684AC1
c3_at 0x3aa6, 1, push ebp ; VA=00684AC3
c3_at 0x3aa7, 5, push strict dword 0x684b26 ; VA=00684AC4
c3_at 0x3aac, 3, push dword fs:[eax] ; VA=00684AC9
c3_at 0x3aaf, 3, mov dword fs:[eax], esp ; VA=00684ACC
c3_at 0x3ab2, 5, call near 0x705944 ; VA=00684ACF
c3_at 0x3ab7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684AD4
c3_at 0x3aba, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684AD7
c3_at 0x3abd, 5, call near 0x5b72c0 ; VA=00684ADA
c3_at 0x3ac2, 2, c3rr 0x84, al, al ; test al, al ; VA=00684ADF
c3_at 0x3ac4, 2, jne short 0x684aed ; VA=00684AE1
c3_at 0x3ac6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684AE3
c3_at 0x3ac8, 1, pop edx ; VA=00684AE5
c3_at 0x3ac9, 1, pop ecx ; VA=00684AE6
c3_at 0x3aca, 1, pop ecx ; VA=00684AE7
c3_at 0x3acb, 3, mov dword fs:[eax], edx ; VA=00684AE8
c3_at 0x3ace, 2, jmp short 0x684b30 ; VA=00684AEB
c3_at 0x3ad0, 5, call near 0x705944 ; VA=00684AED
c3_at 0x3ad5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684AF2
c3_at 0x3ad8, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684AF5
c3_at 0x3adb, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684AF8
c3_at 0x3ade, 3, mov edx, dword [byte ebp + 0xc] ; VA=00684AFB
c3_at 0x3ae1, 5, call near 0x5b35f4 ; VA=00684AFE
c3_at 0x3ae6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684B03
c3_at 0x3ae8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684B05
c3_at 0x3aea, 2, je short 0x684b15 ; VA=00684B07
c3_at 0x3aec, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684B09
c3_at 0x3aee, 3, mov edx, dword [byte ebx + 8] ; VA=00684B0B
c3_at 0x3af1, 5, call near 0x405454 ; VA=00684B0E
c3_at 0x3af6, 2, jmp short 0x684b1c ; VA=00684B13
c3_at 0x3af8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684B15
c3_at 0x3afa, 5, call near 0x405400 ; VA=00684B17
c3_at 0x3aff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684B1C
c3_at 0x3b01, 1, pop edx ; VA=00684B1E
c3_at 0x3b02, 1, pop ecx ; VA=00684B1F
c3_at 0x3b03, 1, pop ecx ; VA=00684B20
c3_at 0x3b04, 3, mov dword fs:[eax], edx ; VA=00684B21
c3_at 0x3b07, 2, jmp short 0x684b30 ; VA=00684B24
opaque 0x3b09, 0x283f26, 0xa
c3_at 0x3b13, 1, pop edi ; VA=00684B30
c3_at 0x3b14, 1, pop esi ; VA=00684B31
c3_at 0x3b15, 1, pop ebx ; VA=00684B32
c3_at 0x3b16, 1, pop ebp ; VA=00684B33
c3_at 0x3b17, 3, ret 8 ; VA=00684B34
opaque 0x3b1a, 0x283f37, 0x1
c3_at 0x3b1b, 1, push ebp ; VA=00684B38
c3_at 0x3b1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684B39
c3_at 0x3b1e, 3, mov eax, dword [byte ebp + 0xc] ; VA=00684B3B
c3_at 0x3b21, 1, push eax ; VA=00684B3E
c3_at 0x3b22, 5, call near 0x685298 ; VA=00684B3F
c3_at 0x3b27, 1, push eax ; VA=00684B44
c3_at 0x3b28, 3, mov eax, dword [byte ebp + 8] ; VA=00684B45
c3_at 0x3b2b, 1, push eax ; VA=00684B48
c3_at 0x3b2c, 5, call near 0x684ab8 ; VA=00684B49
c3_at 0x3b31, 1, pop ebp ; VA=00684B4E
c3_at 0x3b32, 3, ret 8 ; VA=00684B4F
opaque 0x3b35, 0x283f52, 0x2
c3_at 0x3b37, 1, push ebp ; VA=00684B54
c3_at 0x3b38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684B55
c3_at 0x3b3a, 1, push ebx ; VA=00684B57
c3_at 0x3b3b, 1, push esi ; VA=00684B58
c3_at 0x3b3c, 1, push edi ; VA=00684B59
c3_at 0x3b3d, 3, mov esi, dword [byte ebp + 8] ; VA=00684B5A
c3_at 0x3b40, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684B5D
c3_at 0x3b42, 1, push ebp ; VA=00684B5F
c3_at 0x3b43, 5, push strict dword 0x684bc2 ; VA=00684B60
c3_at 0x3b48, 3, push dword fs:[eax] ; VA=00684B65
c3_at 0x3b4b, 3, mov dword fs:[eax], esp ; VA=00684B68
c3_at 0x3b4e, 5, call near 0x705944 ; VA=00684B6B
c3_at 0x3b53, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684B70
c3_at 0x3b56, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684B73
c3_at 0x3b59, 5, call near 0x5b72c0 ; VA=00684B76
c3_at 0x3b5e, 2, c3rr 0x84, al, al ; test al, al ; VA=00684B7B
c3_at 0x3b60, 2, jne short 0x684b89 ; VA=00684B7D
c3_at 0x3b62, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684B7F
c3_at 0x3b64, 1, pop edx ; VA=00684B81
c3_at 0x3b65, 1, pop ecx ; VA=00684B82
c3_at 0x3b66, 1, pop ecx ; VA=00684B83
c3_at 0x3b67, 3, mov dword fs:[eax], edx ; VA=00684B84
c3_at 0x3b6a, 2, jmp short 0x684bcc ; VA=00684B87
c3_at 0x3b6c, 5, call near 0x705944 ; VA=00684B89
c3_at 0x3b71, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684B8E
c3_at 0x3b74, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684B91
c3_at 0x3b77, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684B94
c3_at 0x3b7a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00684B97
c3_at 0x3b7d, 5, call near 0x5b35f4 ; VA=00684B9A
c3_at 0x3b82, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684B9F
c3_at 0x3b84, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684BA1
c3_at 0x3b86, 2, je short 0x684bb1 ; VA=00684BA3
c3_at 0x3b88, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684BA5
c3_at 0x3b8a, 3, mov edx, dword [byte ebx + 0xc] ; VA=00684BA7
c3_at 0x3b8d, 5, call near 0x405454 ; VA=00684BAA
c3_at 0x3b92, 2, jmp short 0x684bb8 ; VA=00684BAF
c3_at 0x3b94, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684BB1
c3_at 0x3b96, 5, call near 0x405400 ; VA=00684BB3
c3_at 0x3b9b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684BB8
c3_at 0x3b9d, 1, pop edx ; VA=00684BBA
c3_at 0x3b9e, 1, pop ecx ; VA=00684BBB
c3_at 0x3b9f, 1, pop ecx ; VA=00684BBC
c3_at 0x3ba0, 3, mov dword fs:[eax], edx ; VA=00684BBD
c3_at 0x3ba3, 2, jmp short 0x684bcc ; VA=00684BC0
opaque 0x3ba5, 0x283fc2, 0xa
c3_at 0x3baf, 1, pop edi ; VA=00684BCC
c3_at 0x3bb0, 1, pop esi ; VA=00684BCD
c3_at 0x3bb1, 1, pop ebx ; VA=00684BCE
c3_at 0x3bb2, 1, pop ebp ; VA=00684BCF
c3_at 0x3bb3, 3, ret 8 ; VA=00684BD0
opaque 0x3bb6, 0x283fd3, 0x1
c3_at 0x3bb7, 1, push ebp ; VA=00684BD4
c3_at 0x3bb8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684BD5
c3_at 0x3bba, 3, mov eax, dword [byte ebp + 0xc] ; VA=00684BD7
c3_at 0x3bbd, 1, push eax ; VA=00684BDA
c3_at 0x3bbe, 5, call near 0x685298 ; VA=00684BDB
c3_at 0x3bc3, 1, push eax ; VA=00684BE0
c3_at 0x3bc4, 3, mov eax, dword [byte ebp + 8] ; VA=00684BE1
c3_at 0x3bc7, 1, push eax ; VA=00684BE4
c3_at 0x3bc8, 5, call near 0x684b54 ; VA=00684BE5
c3_at 0x3bcd, 1, pop ebp ; VA=00684BEA
c3_at 0x3bce, 3, ret 8 ; VA=00684BEB
opaque 0x3bd1, 0x283fee, 0x2
c3_at 0x3bd3, 1, push ebp ; VA=00684BF0
c3_at 0x3bd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684BF1
c3_at 0x3bd6, 1, push ecx ; VA=00684BF3
c3_at 0x3bd7, 1, push ebx ; VA=00684BF4
c3_at 0x3bd8, 1, push esi ; VA=00684BF5
c3_at 0x3bd9, 1, push edi ; VA=00684BF6
c3_at 0x3bda, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684BF7
c3_at 0x3bdc, 1, push ebp ; VA=00684BF9
c3_at 0x3bdd, 5, push strict dword 0x684c54 ; VA=00684BFA
c3_at 0x3be2, 3, push dword fs:[edx] ; VA=00684BFF
c3_at 0x3be5, 3, mov dword fs:[edx], esp ; VA=00684C02
c3_at 0x3be8, 5, call near 0x705944 ; VA=00684C05
c3_at 0x3bed, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684C0A
c3_at 0x3bf0, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684C0D
c3_at 0x3bf3, 5, call near 0x5b72c0 ; VA=00684C10
c3_at 0x3bf8, 2, c3rr 0x84, al, al ; test al, al ; VA=00684C15
c3_at 0x3bfa, 2, jne short 0x684c23 ; VA=00684C17
c3_at 0x3bfc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684C19
c3_at 0x3bfe, 1, pop edx ; VA=00684C1B
c3_at 0x3bff, 1, pop ecx ; VA=00684C1C
c3_at 0x3c00, 1, pop ecx ; VA=00684C1D
c3_at 0x3c01, 3, mov dword fs:[eax], edx ; VA=00684C1E
c3_at 0x3c04, 2, jmp short 0x684c5e ; VA=00684C21
c3_at 0x3c06, 5, call near 0x705944 ; VA=00684C23
c3_at 0x3c0b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684C28
c3_at 0x3c0e, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684C2B
c3_at 0x3c11, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684C2E
c3_at 0x3c14, 3, mov edx, dword [byte ebp + 8] ; VA=00684C31
c3_at 0x3c17, 5, call near 0x5b35f4 ; VA=00684C34
c3_at 0x3c1c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00684C39
c3_at 0x3c1e, 2, je short 0x684c45 ; VA=00684C3B
c3_at 0x3c20, 3, mov eax, dword [byte eax + 0x10] ; VA=00684C3D
c3_at 0x3c23, 3, mov dword [byte ebp - 4], eax ; VA=00684C40
c3_at 0x3c26, 2, jmp short 0x684c4a ; VA=00684C43
c3_at 0x3c28, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684C45
c3_at 0x3c2a, 3, mov dword [byte ebp - 4], eax ; VA=00684C47
c3_at 0x3c2d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684C4A
c3_at 0x3c2f, 1, pop edx ; VA=00684C4C
c3_at 0x3c30, 1, pop ecx ; VA=00684C4D
c3_at 0x3c31, 1, pop ecx ; VA=00684C4E
c3_at 0x3c32, 3, mov dword fs:[eax], edx ; VA=00684C4F
c3_at 0x3c35, 2, jmp short 0x684c5e ; VA=00684C52
opaque 0x3c37, 0x284054, 0xa
c3_at 0x3c41, 3, mov eax, dword [byte ebp - 4] ; VA=00684C5E
c3_at 0x3c44, 1, pop edi ; VA=00684C61
c3_at 0x3c45, 1, pop esi ; VA=00684C62
c3_at 0x3c46, 1, pop ebx ; VA=00684C63
c3_at 0x3c47, 1, pop ecx ; VA=00684C64
c3_at 0x3c48, 1, pop ebp ; VA=00684C65
c3_at 0x3c49, 3, ret 4 ; VA=00684C66
opaque 0x3c4c, 0x284069, 0x3
c3_at 0x3c4f, 1, push ebp ; VA=00684C6C
c3_at 0x3c50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684C6D
c3_at 0x3c52, 1, push ecx ; VA=00684C6F
c3_at 0x3c53, 1, push ebx ; VA=00684C70
c3_at 0x3c54, 1, push esi ; VA=00684C71
c3_at 0x3c55, 1, push edi ; VA=00684C72
c3_at 0x3c56, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684C73
c3_at 0x3c58, 1, push ebp ; VA=00684C75
c3_at 0x3c59, 5, push strict dword 0x684cd0 ; VA=00684C76
c3_at 0x3c5e, 3, push dword fs:[edx] ; VA=00684C7B
c3_at 0x3c61, 3, mov dword fs:[edx], esp ; VA=00684C7E
c3_at 0x3c64, 5, call near 0x705944 ; VA=00684C81
c3_at 0x3c69, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684C86
c3_at 0x3c6c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684C89
c3_at 0x3c6f, 5, call near 0x5b72c0 ; VA=00684C8C
c3_at 0x3c74, 2, c3rr 0x84, al, al ; test al, al ; VA=00684C91
c3_at 0x3c76, 2, jne short 0x684c9f ; VA=00684C93
c3_at 0x3c78, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684C95
c3_at 0x3c7a, 1, pop edx ; VA=00684C97
c3_at 0x3c7b, 1, pop ecx ; VA=00684C98
c3_at 0x3c7c, 1, pop ecx ; VA=00684C99
c3_at 0x3c7d, 3, mov dword fs:[eax], edx ; VA=00684C9A
c3_at 0x3c80, 2, jmp short 0x684cda ; VA=00684C9D
c3_at 0x3c82, 5, call near 0x705944 ; VA=00684C9F
c3_at 0x3c87, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684CA4
c3_at 0x3c8a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684CA7
c3_at 0x3c8d, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684CAA
c3_at 0x3c90, 3, mov edx, dword [byte ebp + 8] ; VA=00684CAD
c3_at 0x3c93, 5, call near 0x5b35f4 ; VA=00684CB0
c3_at 0x3c98, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00684CB5
c3_at 0x3c9a, 2, je short 0x684cc1 ; VA=00684CB7
c3_at 0x3c9c, 3, mov eax, dword [byte eax + 0x14] ; VA=00684CB9
c3_at 0x3c9f, 3, mov dword [byte ebp - 4], eax ; VA=00684CBC
c3_at 0x3ca2, 2, jmp short 0x684cc6 ; VA=00684CBF
c3_at 0x3ca4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684CC1
c3_at 0x3ca6, 3, mov dword [byte ebp - 4], eax ; VA=00684CC3
c3_at 0x3ca9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684CC6
c3_at 0x3cab, 1, pop edx ; VA=00684CC8
c3_at 0x3cac, 1, pop ecx ; VA=00684CC9
c3_at 0x3cad, 1, pop ecx ; VA=00684CCA
c3_at 0x3cae, 3, mov dword fs:[eax], edx ; VA=00684CCB
c3_at 0x3cb1, 2, jmp short 0x684cda ; VA=00684CCE
opaque 0x3cb3, 0x2840d0, 0xa
c3_at 0x3cbd, 3, mov eax, dword [byte ebp - 4] ; VA=00684CDA
c3_at 0x3cc0, 1, pop edi ; VA=00684CDD
c3_at 0x3cc1, 1, pop esi ; VA=00684CDE
c3_at 0x3cc2, 1, pop ebx ; VA=00684CDF
c3_at 0x3cc3, 1, pop ecx ; VA=00684CE0
c3_at 0x3cc4, 1, pop ebp ; VA=00684CE1
c3_at 0x3cc5, 3, ret 4 ; VA=00684CE2
opaque 0x3cc8, 0x2840e5, 0x3
c3_at 0x3ccb, 1, push ebp ; VA=00684CE8
c3_at 0x3ccc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684CE9
c3_at 0x3cce, 3, mov eax, dword [byte ebp + 8] ; VA=00684CEB
c3_at 0x3cd1, 1, push eax ; VA=00684CEE
c3_at 0x3cd2, 5, call near 0x685298 ; VA=00684CEF
c3_at 0x3cd7, 1, push eax ; VA=00684CF4
c3_at 0x3cd8, 5, call near 0x684c6c ; VA=00684CF5
c3_at 0x3cdd, 1, pop ebp ; VA=00684CFA
c3_at 0x3cde, 3, ret 4 ; VA=00684CFB
opaque 0x3ce1, 0x2840fe, 0x2
c3_at 0x3ce3, 1, push ebp ; VA=00684D00
c3_at 0x3ce4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684D01
c3_at 0x3ce6, 1, push ebx ; VA=00684D03
c3_at 0x3ce7, 1, push esi ; VA=00684D04
c3_at 0x3ce8, 1, push edi ; VA=00684D05
c3_at 0x3ce9, 3, mov edi, dword [byte ebp + 0x14] ; VA=00684D06
c3_at 0x3cec, 3, mov esi, dword [byte ebp + 0x10] ; VA=00684D09
c3_at 0x3cef, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00684D0C
c3_at 0x3cf2, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684D0F
c3_at 0x3cf4, 1, push ebp ; VA=00684D11
c3_at 0x3cf5, 5, push strict dword 0x684d97 ; VA=00684D12
c3_at 0x3cfa, 3, push dword fs:[edx] ; VA=00684D17
c3_at 0x3cfd, 3, mov dword fs:[edx], esp ; VA=00684D1A
c3_at 0x3d00, 5, call near 0x705944 ; VA=00684D1D
c3_at 0x3d05, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684D22
c3_at 0x3d08, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684D25
c3_at 0x3d0b, 5, call near 0x5b72c0 ; VA=00684D28
c3_at 0x3d10, 2, c3rr 0x84, al, al ; test al, al ; VA=00684D2D
c3_at 0x3d12, 2, jne short 0x684d3b ; VA=00684D2F
c3_at 0x3d14, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684D31
c3_at 0x3d16, 1, pop edx ; VA=00684D33
c3_at 0x3d17, 1, pop ecx ; VA=00684D34
c3_at 0x3d18, 1, pop ecx ; VA=00684D35
c3_at 0x3d19, 3, mov dword fs:[eax], edx ; VA=00684D36
c3_at 0x3d1c, 2, jmp short 0x684da1 ; VA=00684D39
c3_at 0x3d1e, 5, call near 0x705944 ; VA=00684D3B
c3_at 0x3d23, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684D40
c3_at 0x3d26, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684D43
c3_at 0x3d29, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684D46
c3_at 0x3d2c, 3, mov edx, dword [byte ebp + 8] ; VA=00684D49
c3_at 0x3d2f, 5, call near 0x5b35f4 ; VA=00684D4C
c3_at 0x3d34, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00684D51
c3_at 0x3d36, 2, je short 0x684d7e ; VA=00684D53
c3_at 0x3d38, 4, test byte [byte eax + 0x18], strict byte 1 ; VA=00684D55
c3_at 0x3d3c, 3, setne dl ; VA=00684D59
c3_at 0x3d3f, 2, mov byte [ebx], dl ; VA=00684D5C
c3_at 0x3d41, 4, test byte [byte eax + 0x18], strict byte 2 ; VA=00684D5E
c3_at 0x3d45, 3, setne dl ; VA=00684D62
c3_at 0x3d48, 2, mov byte [esi], dl ; VA=00684D65
c3_at 0x3d4a, 4, test byte [byte eax + 0x18], strict byte 4 ; VA=00684D67
c3_at 0x3d4e, 3, setne dl ; VA=00684D6B
c3_at 0x3d51, 2, mov byte [edi], dl ; VA=00684D6E
c3_at 0x3d53, 4, test byte [byte eax + 0x18], strict byte 8 ; VA=00684D70
c3_at 0x3d57, 3, setne al ; VA=00684D74
c3_at 0x3d5a, 3, mov edx, dword [byte ebp + 0x18] ; VA=00684D77
c3_at 0x3d5d, 2, mov byte [edx], al ; VA=00684D7A
c3_at 0x3d5f, 2, jmp short 0x684d8d ; VA=00684D7C
c3_at 0x3d61, 3, mov byte [ebx], strict byte 0 ; VA=00684D7E
c3_at 0x3d64, 3, mov byte [esi], strict byte 0 ; VA=00684D81
c3_at 0x3d67, 3, mov byte [edi], strict byte 0 ; VA=00684D84
c3_at 0x3d6a, 3, mov eax, dword [byte ebp + 0x18] ; VA=00684D87
c3_at 0x3d6d, 3, mov byte [eax], strict byte 0 ; VA=00684D8A
c3_at 0x3d70, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684D8D
c3_at 0x3d72, 1, pop edx ; VA=00684D8F
c3_at 0x3d73, 1, pop ecx ; VA=00684D90
c3_at 0x3d74, 1, pop ecx ; VA=00684D91
c3_at 0x3d75, 3, mov dword fs:[eax], edx ; VA=00684D92
c3_at 0x3d78, 2, jmp short 0x684da1 ; VA=00684D95
opaque 0x3d7a, 0x284197, 0xa
c3_at 0x3d84, 1, pop edi ; VA=00684DA1
c3_at 0x3d85, 1, pop esi ; VA=00684DA2
c3_at 0x3d86, 1, pop ebx ; VA=00684DA3
c3_at 0x3d87, 1, pop ebp ; VA=00684DA4
c3_at 0x3d88, 3, ret 0x14 ; VA=00684DA5
c3_at 0x3d8b, 1, push ebp ; VA=00684DA8
c3_at 0x3d8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684DA9
c3_at 0x3d8e, 3, mov eax, dword [byte ebp + 0x18] ; VA=00684DAB
c3_at 0x3d91, 1, push eax ; VA=00684DAE
c3_at 0x3d92, 3, mov eax, dword [byte ebp + 0x14] ; VA=00684DAF
c3_at 0x3d95, 1, push eax ; VA=00684DB2
c3_at 0x3d96, 3, mov eax, dword [byte ebp + 0x10] ; VA=00684DB3
c3_at 0x3d99, 1, push eax ; VA=00684DB6
c3_at 0x3d9a, 3, mov eax, dword [byte ebp + 0xc] ; VA=00684DB7
c3_at 0x3d9d, 1, push eax ; VA=00684DBA
c3_at 0x3d9e, 3, mov eax, dword [byte ebp + 8] ; VA=00684DBB
c3_at 0x3da1, 1, push eax ; VA=00684DBE
c3_at 0x3da2, 5, call near 0x685298 ; VA=00684DBF
c3_at 0x3da7, 1, push eax ; VA=00684DC4
c3_at 0x3da8, 5, call near 0x684d00 ; VA=00684DC5
c3_at 0x3dad, 1, pop ebp ; VA=00684DCA
c3_at 0x3dae, 3, ret 0x14 ; VA=00684DCB
opaque 0x3db1, 0x2841ce, 0x2
c3_at 0x3db3, 1, push ebp ; VA=00684DD0
c3_at 0x3db4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684DD1
c3_at 0x3db6, 1, push ecx ; VA=00684DD3
c3_at 0x3db7, 1, push ebx ; VA=00684DD4
c3_at 0x3db8, 1, push esi ; VA=00684DD5
c3_at 0x3db9, 1, push edi ; VA=00684DD6
c3_at 0x3dba, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684DD7
c3_at 0x3dbc, 1, push ebp ; VA=00684DD9
c3_at 0x3dbd, 5, push strict dword 0x684e34 ; VA=00684DDA
c3_at 0x3dc2, 3, push dword fs:[edx] ; VA=00684DDF
c3_at 0x3dc5, 3, mov dword fs:[edx], esp ; VA=00684DE2
c3_at 0x3dc8, 5, call near 0x705944 ; VA=00684DE5
c3_at 0x3dcd, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684DEA
c3_at 0x3dd0, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684DED
c3_at 0x3dd3, 5, call near 0x5b72c0 ; VA=00684DF0
c3_at 0x3dd8, 2, c3rr 0x84, al, al ; test al, al ; VA=00684DF5
c3_at 0x3dda, 2, jne short 0x684e03 ; VA=00684DF7
c3_at 0x3ddc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684DF9
c3_at 0x3dde, 1, pop edx ; VA=00684DFB
c3_at 0x3ddf, 1, pop ecx ; VA=00684DFC
c3_at 0x3de0, 1, pop ecx ; VA=00684DFD
c3_at 0x3de1, 3, mov dword fs:[eax], edx ; VA=00684DFE
c3_at 0x3de4, 2, jmp short 0x684e3e ; VA=00684E01
c3_at 0x3de6, 5, call near 0x705944 ; VA=00684E03
c3_at 0x3deb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684E08
c3_at 0x3dee, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684E0B
c3_at 0x3df1, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684E0E
c3_at 0x3df4, 3, mov edx, dword [byte ebp + 8] ; VA=00684E11
c3_at 0x3df7, 5, call near 0x5b35f4 ; VA=00684E14
c3_at 0x3dfc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00684E19
c3_at 0x3dfe, 2, je short 0x684e25 ; VA=00684E1B
c3_at 0x3e00, 3, mov eax, dword [byte eax + 0x1c] ; VA=00684E1D
c3_at 0x3e03, 3, mov dword [byte ebp - 4], eax ; VA=00684E20
c3_at 0x3e06, 2, jmp short 0x684e2a ; VA=00684E23
c3_at 0x3e08, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684E25
c3_at 0x3e0a, 3, mov dword [byte ebp - 4], eax ; VA=00684E27
c3_at 0x3e0d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684E2A
c3_at 0x3e0f, 1, pop edx ; VA=00684E2C
c3_at 0x3e10, 1, pop ecx ; VA=00684E2D
c3_at 0x3e11, 1, pop ecx ; VA=00684E2E
c3_at 0x3e12, 3, mov dword fs:[eax], edx ; VA=00684E2F
c3_at 0x3e15, 2, jmp short 0x684e3e ; VA=00684E32
opaque 0x3e17, 0x284234, 0xa
c3_at 0x3e21, 3, mov eax, dword [byte ebp - 4] ; VA=00684E3E
c3_at 0x3e24, 1, pop edi ; VA=00684E41
c3_at 0x3e25, 1, pop esi ; VA=00684E42
c3_at 0x3e26, 1, pop ebx ; VA=00684E43
c3_at 0x3e27, 1, pop ecx ; VA=00684E44
c3_at 0x3e28, 1, pop ebp ; VA=00684E45
c3_at 0x3e29, 3, ret 4 ; VA=00684E46
opaque 0x3e2c, 0x284249, 0x3
c3_at 0x3e2f, 1, push ebp ; VA=00684E4C
c3_at 0x3e30, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684E4D
c3_at 0x3e32, 3, mov eax, dword [byte ebp + 8] ; VA=00684E4F
c3_at 0x3e35, 1, push eax ; VA=00684E52
c3_at 0x3e36, 5, call near 0x685298 ; VA=00684E53
c3_at 0x3e3b, 1, push eax ; VA=00684E58
c3_at 0x3e3c, 5, call near 0x684dd0 ; VA=00684E59
c3_at 0x3e41, 1, pop ebp ; VA=00684E5E
c3_at 0x3e42, 3, ret 4 ; VA=00684E5F
opaque 0x3e45, 0x284262, 0x2
c3_at 0x3e47, 1, push ebp ; VA=00684E64
c3_at 0x3e48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684E65
c3_at 0x3e4a, 1, push ecx ; VA=00684E67
c3_at 0x3e4b, 1, push ebx ; VA=00684E68
c3_at 0x3e4c, 1, push esi ; VA=00684E69
c3_at 0x3e4d, 1, push edi ; VA=00684E6A
c3_at 0x3e4e, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00684E6B
c3_at 0x3e50, 1, push ebp ; VA=00684E6D
c3_at 0x3e51, 5, push strict dword 0x684ec8 ; VA=00684E6E
c3_at 0x3e56, 3, push dword fs:[edx] ; VA=00684E73
c3_at 0x3e59, 3, mov dword fs:[edx], esp ; VA=00684E76
c3_at 0x3e5c, 5, call near 0x705944 ; VA=00684E79
c3_at 0x3e61, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684E7E
c3_at 0x3e64, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684E81
c3_at 0x3e67, 5, call near 0x5b72c0 ; VA=00684E84
c3_at 0x3e6c, 2, c3rr 0x84, al, al ; test al, al ; VA=00684E89
c3_at 0x3e6e, 2, jne short 0x684e97 ; VA=00684E8B
c3_at 0x3e70, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684E8D
c3_at 0x3e72, 1, pop edx ; VA=00684E8F
c3_at 0x3e73, 1, pop ecx ; VA=00684E90
c3_at 0x3e74, 1, pop ecx ; VA=00684E91
c3_at 0x3e75, 3, mov dword fs:[eax], edx ; VA=00684E92
c3_at 0x3e78, 2, jmp short 0x684ed2 ; VA=00684E95
c3_at 0x3e7a, 5, call near 0x705944 ; VA=00684E97
c3_at 0x3e7f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684E9C
c3_at 0x3e82, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684E9F
c3_at 0x3e85, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684EA2
c3_at 0x3e88, 3, mov edx, dword [byte ebp + 8] ; VA=00684EA5
c3_at 0x3e8b, 5, call near 0x5b35f4 ; VA=00684EA8
c3_at 0x3e90, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00684EAD
c3_at 0x3e92, 2, je short 0x684eb9 ; VA=00684EAF
c3_at 0x3e94, 3, mov eax, dword [byte eax + 0x20] ; VA=00684EB1
c3_at 0x3e97, 3, mov dword [byte ebp - 4], eax ; VA=00684EB4
c3_at 0x3e9a, 2, jmp short 0x684ebe ; VA=00684EB7
c3_at 0x3e9c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684EB9
c3_at 0x3e9e, 3, mov dword [byte ebp - 4], eax ; VA=00684EBB
c3_at 0x3ea1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684EBE
c3_at 0x3ea3, 1, pop edx ; VA=00684EC0
c3_at 0x3ea4, 1, pop ecx ; VA=00684EC1
c3_at 0x3ea5, 1, pop ecx ; VA=00684EC2
c3_at 0x3ea6, 3, mov dword fs:[eax], edx ; VA=00684EC3
c3_at 0x3ea9, 2, jmp short 0x684ed2 ; VA=00684EC6
opaque 0x3eab, 0x2842c8, 0xa
c3_at 0x3eb5, 3, mov eax, dword [byte ebp - 4] ; VA=00684ED2
c3_at 0x3eb8, 1, pop edi ; VA=00684ED5
c3_at 0x3eb9, 1, pop esi ; VA=00684ED6
c3_at 0x3eba, 1, pop ebx ; VA=00684ED7
c3_at 0x3ebb, 1, pop ecx ; VA=00684ED8
c3_at 0x3ebc, 1, pop ebp ; VA=00684ED9
c3_at 0x3ebd, 3, ret 4 ; VA=00684EDA
opaque 0x3ec0, 0x2842dd, 0x3
c3_at 0x3ec3, 1, push ebp ; VA=00684EE0
c3_at 0x3ec4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684EE1
c3_at 0x3ec6, 3, mov eax, dword [byte ebp + 8] ; VA=00684EE3
c3_at 0x3ec9, 1, push eax ; VA=00684EE6
c3_at 0x3eca, 5, call near 0x685298 ; VA=00684EE7
c3_at 0x3ecf, 1, push eax ; VA=00684EEC
c3_at 0x3ed0, 5, call near 0x684e64 ; VA=00684EED
c3_at 0x3ed5, 1, pop ebp ; VA=00684EF2
c3_at 0x3ed6, 3, ret 4 ; VA=00684EF3
opaque 0x3ed9, 0x2842f6, 0x2
c3_at 0x3edb, 1, push ebp ; VA=00684EF8
c3_at 0x3edc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684EF9
c3_at 0x3ede, 1, push ebx ; VA=00684EFB
c3_at 0x3edf, 1, push esi ; VA=00684EFC
c3_at 0x3ee0, 1, push edi ; VA=00684EFD
c3_at 0x3ee1, 3, mov esi, dword [byte ebp + 8] ; VA=00684EFE
c3_at 0x3ee4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684F01
c3_at 0x3ee6, 1, push ebp ; VA=00684F03
c3_at 0x3ee7, 5, push strict dword 0x684f69 ; VA=00684F04
c3_at 0x3eec, 3, push dword fs:[eax] ; VA=00684F09
c3_at 0x3eef, 3, mov dword fs:[eax], esp ; VA=00684F0C
c3_at 0x3ef2, 5, call near 0x705944 ; VA=00684F0F
c3_at 0x3ef7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684F14
c3_at 0x3efa, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684F17
c3_at 0x3efd, 5, call near 0x5b72c0 ; VA=00684F1A
c3_at 0x3f02, 2, c3rr 0x84, al, al ; test al, al ; VA=00684F1F
c3_at 0x3f04, 2, jne short 0x684f2d ; VA=00684F21
c3_at 0x3f06, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684F23
c3_at 0x3f08, 1, pop edx ; VA=00684F25
c3_at 0x3f09, 1, pop ecx ; VA=00684F26
c3_at 0x3f0a, 1, pop ecx ; VA=00684F27
c3_at 0x3f0b, 3, mov dword fs:[eax], edx ; VA=00684F28
c3_at 0x3f0e, 2, jmp short 0x684f73 ; VA=00684F2B
c3_at 0x3f10, 5, call near 0x705944 ; VA=00684F2D
c3_at 0x3f15, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684F32
c3_at 0x3f18, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684F35
c3_at 0x3f1b, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684F38
c3_at 0x3f1e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00684F3B
c3_at 0x3f21, 5, call near 0x5b35f4 ; VA=00684F3E
c3_at 0x3f26, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684F43
c3_at 0x3f28, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684F45
c3_at 0x3f2a, 2, je short 0x684f58 ; VA=00684F47
c3_at 0x3f2c, 3, push dword [byte ebx + 0x2c] ; VA=00684F49
c3_at 0x3f2f, 3, push dword [byte ebx + 0x28] ; VA=00684F4C
c3_at 0x3f32, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684F4F
c3_at 0x3f34, 5, call near 0x40fc6c ; VA=00684F51
c3_at 0x3f39, 2, jmp short 0x684f5f ; VA=00684F56
c3_at 0x3f3b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684F58
c3_at 0x3f3d, 5, call near 0x405400 ; VA=00684F5A
c3_at 0x3f42, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684F5F
c3_at 0x3f44, 1, pop edx ; VA=00684F61
c3_at 0x3f45, 1, pop ecx ; VA=00684F62
c3_at 0x3f46, 1, pop ecx ; VA=00684F63
c3_at 0x3f47, 3, mov dword fs:[eax], edx ; VA=00684F64
c3_at 0x3f4a, 2, jmp short 0x684f73 ; VA=00684F67
opaque 0x3f4c, 0x284369, 0xa
c3_at 0x3f56, 1, pop edi ; VA=00684F73
c3_at 0x3f57, 1, pop esi ; VA=00684F74
c3_at 0x3f58, 1, pop ebx ; VA=00684F75
c3_at 0x3f59, 1, pop ebp ; VA=00684F76
c3_at 0x3f5a, 3, ret 8 ; VA=00684F77
opaque 0x3f5d, 0x28437a, 0x2
c3_at 0x3f5f, 1, push ebp ; VA=00684F7C
c3_at 0x3f60, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684F7D
c3_at 0x3f62, 3, mov eax, dword [byte ebp + 0xc] ; VA=00684F7F
c3_at 0x3f65, 1, push eax ; VA=00684F82
c3_at 0x3f66, 5, call near 0x685298 ; VA=00684F83
c3_at 0x3f6b, 1, push eax ; VA=00684F88
c3_at 0x3f6c, 3, mov eax, dword [byte ebp + 8] ; VA=00684F89
c3_at 0x3f6f, 1, push eax ; VA=00684F8C
c3_at 0x3f70, 5, call near 0x684ef8 ; VA=00684F8D
c3_at 0x3f75, 1, pop ebp ; VA=00684F92
c3_at 0x3f76, 3, ret 8 ; VA=00684F93
opaque 0x3f79, 0x284396, 0x2
c3_at 0x3f7b, 1, push ebp ; VA=00684F98
c3_at 0x3f7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00684F99
c3_at 0x3f7e, 1, push ebx ; VA=00684F9B
c3_at 0x3f7f, 1, push esi ; VA=00684F9C
c3_at 0x3f80, 1, push edi ; VA=00684F9D
c3_at 0x3f81, 3, mov esi, dword [byte ebp + 8] ; VA=00684F9E
c3_at 0x3f84, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684FA1
c3_at 0x3f86, 1, push ebp ; VA=00684FA3
c3_at 0x3f87, 5, push strict dword 0x685006 ; VA=00684FA4
c3_at 0x3f8c, 3, push dword fs:[eax] ; VA=00684FA9
c3_at 0x3f8f, 3, mov dword fs:[eax], esp ; VA=00684FAC
c3_at 0x3f92, 5, call near 0x705944 ; VA=00684FAF
c3_at 0x3f97, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684FB4
c3_at 0x3f9a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684FB7
c3_at 0x3f9d, 5, call near 0x5b72c0 ; VA=00684FBA
c3_at 0x3fa2, 2, c3rr 0x84, al, al ; test al, al ; VA=00684FBF
c3_at 0x3fa4, 2, jne short 0x684fcd ; VA=00684FC1
c3_at 0x3fa6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684FC3
c3_at 0x3fa8, 1, pop edx ; VA=00684FC5
c3_at 0x3fa9, 1, pop ecx ; VA=00684FC6
c3_at 0x3faa, 1, pop ecx ; VA=00684FC7
c3_at 0x3fab, 3, mov dword fs:[eax], edx ; VA=00684FC8
c3_at 0x3fae, 2, jmp short 0x685010 ; VA=00684FCB
c3_at 0x3fb0, 5, call near 0x705944 ; VA=00684FCD
c3_at 0x3fb5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00684FD2
c3_at 0x3fb8, 3, mov eax, dword [byte eax + 0x6c] ; VA=00684FD5
c3_at 0x3fbb, 3, mov eax, dword [byte eax + 0x7c] ; VA=00684FD8
c3_at 0x3fbe, 3, mov edx, dword [byte ebp + 0xc] ; VA=00684FDB
c3_at 0x3fc1, 5, call near 0x5b35f4 ; VA=00684FDE
c3_at 0x3fc6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00684FE3
c3_at 0x3fc8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00684FE5
c3_at 0x3fca, 2, je short 0x684ff5 ; VA=00684FE7
c3_at 0x3fcc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684FE9
c3_at 0x3fce, 3, mov edx, dword [byte ebx + 0x30] ; VA=00684FEB
c3_at 0x3fd1, 5, call near 0x405454 ; VA=00684FEE
c3_at 0x3fd6, 2, jmp short 0x684ffc ; VA=00684FF3
c3_at 0x3fd8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00684FF5
c3_at 0x3fda, 5, call near 0x405400 ; VA=00684FF7
c3_at 0x3fdf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00684FFC
c3_at 0x3fe1, 1, pop edx ; VA=00684FFE
c3_at 0x3fe2, 1, pop ecx ; VA=00684FFF
c3_at 0x3fe3, 1, pop ecx ; VA=00685000
c3_at 0x3fe4, 3, mov dword fs:[eax], edx ; VA=00685001
c3_at 0x3fe7, 2, jmp short 0x685010 ; VA=00685004
opaque 0x3fe9, 0x284406, 0xa
c3_at 0x3ff3, 1, pop edi ; VA=00685010
c3_at 0x3ff4, 1, pop esi ; VA=00685011
c3_at 0x3ff5, 1, pop ebx ; VA=00685012
c3_at 0x3ff6, 1, pop ebp ; VA=00685013
c3_at 0x3ff7, 3, ret 8 ; VA=00685014
opaque 0x3ffa, 0x284417, 0x1
c3_at 0x3ffb, 1, push ebp ; VA=00685018
c3_at 0x3ffc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685019
c3_at 0x3ffe, 3, mov eax, dword [byte ebp + 0xc] ; VA=0068501B
c3_at 0x4001, 1, push eax ; VA=0068501E
c3_at 0x4002, 5, call near 0x685298 ; VA=0068501F
c3_at 0x4007, 1, push eax ; VA=00685024
c3_at 0x4008, 3, mov eax, dword [byte ebp + 8] ; VA=00685025
c3_at 0x400b, 1, push eax ; VA=00685028
c3_at 0x400c, 5, call near 0x684f98 ; VA=00685029
c3_at 0x4011, 1, pop ebp ; VA=0068502E
c3_at 0x4012, 3, ret 8 ; VA=0068502F
opaque 0x4015, 0x284432, 0x2
c3_at 0x4017, 1, push ebp ; VA=00685034
c3_at 0x4018, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685035
c3_at 0x401a, 1, push ecx ; VA=00685037
c3_at 0x401b, 1, push ebx ; VA=00685038
c3_at 0x401c, 1, push esi ; VA=00685039
c3_at 0x401d, 1, push edi ; VA=0068503A
c3_at 0x401e, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068503B
c3_at 0x4020, 1, push ebp ; VA=0068503D
c3_at 0x4021, 5, push strict dword 0x6850aa ; VA=0068503E
c3_at 0x4026, 3, push dword fs:[edx] ; VA=00685043
c3_at 0x4029, 3, mov dword fs:[edx], esp ; VA=00685046
c3_at 0x402c, 5, call near 0x705944 ; VA=00685049
c3_at 0x4031, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068504E
c3_at 0x4034, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685051
c3_at 0x4037, 5, call near 0x5b72c0 ; VA=00685054
c3_at 0x403c, 2, c3rr 0x84, al, al ; test al, al ; VA=00685059
c3_at 0x403e, 2, jne short 0x685067 ; VA=0068505B
c3_at 0x4040, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068505D
c3_at 0x4042, 1, pop edx ; VA=0068505F
c3_at 0x4043, 1, pop ecx ; VA=00685060
c3_at 0x4044, 1, pop ecx ; VA=00685061
c3_at 0x4045, 3, mov dword fs:[eax], edx ; VA=00685062
c3_at 0x4048, 2, jmp short 0x6850b4 ; VA=00685065
c3_at 0x404a, 5, call near 0x705944 ; VA=00685067
c3_at 0x404f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068506C
c3_at 0x4052, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068506F
c3_at 0x4055, 3, mov eax, dword [byte eax + 0x7c] ; VA=00685072
c3_at 0x4058, 3, mov edx, dword [byte ebp + 8] ; VA=00685075
c3_at 0x405b, 5, call near 0x5b35f4 ; VA=00685078
c3_at 0x4060, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068507D
c3_at 0x4062, 2, je short 0x68509b ; VA=0068507F
c3_at 0x4064, 3, fld qword [byte eax + 0x38] ; VA=00685081
c3_at 0x4067, 6, fmul dword [dword 0x6850c0] ; VA=00685084
c3_at 0x406d, 3, add esp, strict byte -4 ; VA=0068508A
c3_at 0x4070, 3, fstp dword [esp] ; VA=0068508D
c3_at 0x4073, 1, wait ; VA=00685090
c3_at 0x4074, 5, call near 0x4a6a5c ; VA=00685091
c3_at 0x4079, 3, mov dword [byte ebp - 4], eax ; VA=00685096
c3_at 0x407c, 2, jmp short 0x6850a0 ; VA=00685099
c3_at 0x407e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068509B
c3_at 0x4080, 3, mov dword [byte ebp - 4], eax ; VA=0068509D
c3_at 0x4083, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006850A0
c3_at 0x4085, 1, pop edx ; VA=006850A2
c3_at 0x4086, 1, pop ecx ; VA=006850A3
c3_at 0x4087, 1, pop ecx ; VA=006850A4
c3_at 0x4088, 3, mov dword fs:[eax], edx ; VA=006850A5
c3_at 0x408b, 2, jmp short 0x6850b4 ; VA=006850A8
opaque 0x408d, 0x2844aa, 0xa
c3_at 0x4097, 3, mov eax, dword [byte ebp - 4] ; VA=006850B4
c3_at 0x409a, 1, pop edi ; VA=006850B7
c3_at 0x409b, 1, pop esi ; VA=006850B8
c3_at 0x409c, 1, pop ebx ; VA=006850B9
c3_at 0x409d, 1, pop ecx ; VA=006850BA
c3_at 0x409e, 1, pop ebp ; VA=006850BB
c3_at 0x409f, 3, ret 4 ; VA=006850BC
    db C3AlignZero30 ; zero alignment before literal Single 86400000.0 read by Pascal 0x685034+82 (game-template-bodies-99-20261123)
opaque 0x40a3, 0x2844c0, 0x4
c3_at 0x40a7, 1, push ebp ; VA=006850C4
c3_at 0x40a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006850C5
c3_at 0x40aa, 3, mov eax, dword [byte ebp + 8] ; VA=006850C7
c3_at 0x40ad, 1, push eax ; VA=006850CA
c3_at 0x40ae, 5, call near 0x685298 ; VA=006850CB
c3_at 0x40b3, 1, push eax ; VA=006850D0
c3_at 0x40b4, 5, call near 0x685034 ; VA=006850D1
c3_at 0x40b9, 1, pop ebp ; VA=006850D6
c3_at 0x40ba, 3, ret 4 ; VA=006850D7
opaque 0x40bd, 0x2844da, 0x2
c3_at 0x40bf, 1, push ebp ; VA=006850DC
c3_at 0x40c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006850DD
c3_at 0x40c2, 1, push ecx ; VA=006850DF
c3_at 0x40c3, 1, push ebx ; VA=006850E0
c3_at 0x40c4, 1, push esi ; VA=006850E1
c3_at 0x40c5, 1, push edi ; VA=006850E2
c3_at 0x40c6, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006850E3
c3_at 0x40ca, 5, call near 0x705944 ; VA=006850E7
c3_at 0x40cf, 3, mov edx, dword [byte ebp + 0xc] ; VA=006850EC
c3_at 0x40d2, 5, call near 0x70643c ; VA=006850EF
c3_at 0x40d7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006850F4
c3_at 0x40d9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006850F6
c3_at 0x40db, 1, push ebp ; VA=006850F8
c3_at 0x40dc, 5, push strict dword 0x68516a ; VA=006850F9
c3_at 0x40e1, 3, push dword fs:[eax] ; VA=006850FE
c3_at 0x40e4, 3, mov dword fs:[eax], esp ; VA=00685101
c3_at 0x40e7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00685104
c3_at 0x40e9, 2, jne short 0x685112 ; VA=00685106
c3_at 0x40eb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685108
c3_at 0x40ed, 1, pop edx ; VA=0068510A
c3_at 0x40ee, 1, pop ecx ; VA=0068510B
c3_at 0x40ef, 1, pop ecx ; VA=0068510C
c3_at 0x40f0, 3, mov dword fs:[eax], edx ; VA=0068510D
c3_at 0x40f3, 2, jmp short 0x685174 ; VA=00685110
c3_at 0x40f5, 5, call near 0x705944 ; VA=00685112
c3_at 0x40fa, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685117
c3_at 0x40fd, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068511A
c3_at 0x4100, 5, call near 0x5b72c0 ; VA=0068511D
c3_at 0x4105, 2, c3rr 0x84, al, al ; test al, al ; VA=00685122
c3_at 0x4107, 2, jne short 0x685130 ; VA=00685124
c3_at 0x4109, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685126
c3_at 0x410b, 1, pop edx ; VA=00685128
c3_at 0x410c, 1, pop ecx ; VA=00685129
c3_at 0x410d, 1, pop ecx ; VA=0068512A
c3_at 0x410e, 3, mov dword fs:[eax], edx ; VA=0068512B
c3_at 0x4111, 2, jmp short 0x685174 ; VA=0068512E
c3_at 0x4113, 5, call near 0x705944 ; VA=00685130
c3_at 0x4118, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685135
c3_at 0x411b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685138
c3_at 0x411e, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068513B
c3_at 0x4121, 3, mov edx, dword [byte ebp + 8] ; VA=0068513E
c3_at 0x4124, 5, call near 0x5b3634 ; VA=00685141
c3_at 0x4129, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00685146
c3_at 0x412b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00685148
c3_at 0x412d, 2, je short 0x685160 ; VA=0068514A
c3_at 0x412f, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=0068514C
c3_at 0x4133, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00685150
c3_at 0x4135, 5, call near 0x895878 ; VA=00685152
c3_at 0x413a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685157
c3_at 0x413c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00685159
c3_at 0x413e, 5, call near 0x5b39c4 ; VA=0068515B
c3_at 0x4143, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685160
c3_at 0x4145, 1, pop edx ; VA=00685162
c3_at 0x4146, 1, pop ecx ; VA=00685163
c3_at 0x4147, 1, pop ecx ; VA=00685164
c3_at 0x4148, 3, mov dword fs:[eax], edx ; VA=00685165
c3_at 0x414b, 2, jmp short 0x685174 ; VA=00685168
opaque 0x414d, 0x28456a, 0xa
c3_at 0x4157, 3, mov al, byte [byte ebp - 1] ; VA=00685174
c3_at 0x415a, 1, pop edi ; VA=00685177
c3_at 0x415b, 1, pop esi ; VA=00685178
c3_at 0x415c, 1, pop ebx ; VA=00685179
c3_at 0x415d, 1, pop ecx ; VA=0068517A
c3_at 0x415e, 1, pop ebp ; VA=0068517B
c3_at 0x415f, 3, ret 8 ; VA=0068517C
opaque 0x4162, 0x28457f, 0x1
c3_at 0x4163, 1, push ebp ; VA=00685180
c3_at 0x4164, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685181
c3_at 0x4166, 3, mov eax, dword [byte ebp + 0xc] ; VA=00685183
c3_at 0x4169, 1, push eax ; VA=00685186
c3_at 0x416a, 3, mov eax, dword [byte ebp + 8] ; VA=00685187
c3_at 0x416d, 1, push eax ; VA=0068518A
c3_at 0x416e, 5, call near 0x685308 ; VA=0068518B
c3_at 0x4173, 1, push eax ; VA=00685190
c3_at 0x4174, 5, call near 0x6850dc ; VA=00685191
c3_at 0x4179, 1, pop ebp ; VA=00685196
c3_at 0x417a, 3, ret 8 ; VA=00685197
opaque 0x417d, 0x28459a, 0x2
c3_at 0x417f, 5, call near 0x705944 ; VA=0068519C
c3_at 0x4184, 3, mov eax, dword [byte eax + 0x4c] ; VA=006851A1
c3_at 0x4187, 3, mov eax, dword [byte eax + 0x6c] ; VA=006851A4
c3_at 0x418a, 6, mov eax, dword [dword eax + 0xa8] ; VA=006851A7
c3_at 0x4190, 1, ret ; VA=006851AD
opaque 0x4191, 0x2845ae, 0x2
c3_at 0x4193, 1, push ebp ; VA=006851B0
c3_at 0x4194, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006851B1
c3_at 0x4196, 5, call near 0x705944 ; VA=006851B3
c3_at 0x419b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006851B8
c3_at 0x419e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006851BB
c3_at 0x41a1, 6, mov edx, dword [dword eax + 0x90] ; VA=006851BE
c3_at 0x41a7, 3, mov eax, dword [byte ebp + 8] ; VA=006851C4
c3_at 0x41aa, 5, call near 0x405454 ; VA=006851C7
c3_at 0x41af, 1, pop ebp ; VA=006851CC
c3_at 0x41b0, 3, ret 4 ; VA=006851CD
c3_at 0x41b3, 5, call near 0x705944 ; VA=006851D0
c3_at 0x41b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006851D5
c3_at 0x41bb, 3, mov eax, dword [byte eax + 0x6c] ; VA=006851D8
c3_at 0x41be, 6, mov eax, dword [dword eax + 0xac] ; VA=006851DB
c3_at 0x41c4, 1, ret ; VA=006851E1
opaque 0x41c5, 0x2845e2, 0x2
c3_at 0x41c7, 5, call near 0x705944 ; VA=006851E4
c3_at 0x41cc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006851E9
c3_at 0x41cf, 3, mov eax, dword [byte eax + 0x6c] ; VA=006851EC
c3_at 0x41d2, 6, mov eax, dword [dword eax + 0xb0] ; VA=006851EF
c3_at 0x41d8, 1, ret ; VA=006851F5
opaque 0x41d9, 0x2845f6, 0x2
c3_at 0x41db, 1, push ebp ; VA=006851F8
c3_at 0x41dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006851F9
c3_at 0x41de, 5, call near 0x705944 ; VA=006851FB
c3_at 0x41e3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685200
c3_at 0x41e6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685203
c3_at 0x41e9, 6, push dword [dword eax + 0xbc] ; VA=00685206
c3_at 0x41ef, 6, push dword [dword eax + 0xb8] ; VA=0068520C
c3_at 0x41f5, 3, mov eax, dword [byte ebp + 8] ; VA=00685212
c3_at 0x41f8, 5, call near 0x40fc6c ; VA=00685215
c3_at 0x41fd, 1, pop ebp ; VA=0068521A
c3_at 0x41fe, 3, ret 4 ; VA=0068521B
opaque 0x4201, 0x28461e, 0x2
c3_at 0x4203, 1, push ebp ; VA=00685220
c3_at 0x4204, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685221
c3_at 0x4206, 5, call near 0x705944 ; VA=00685223
c3_at 0x420b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685228
c3_at 0x420e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068522B
c3_at 0x4211, 6, mov edx, dword [dword eax + 0xc0] ; VA=0068522E
c3_at 0x4217, 3, mov eax, dword [byte ebp + 8] ; VA=00685234
c3_at 0x421a, 5, call near 0x405454 ; VA=00685237
c3_at 0x421f, 1, pop ebp ; VA=0068523C
c3_at 0x4220, 3, ret 4 ; VA=0068523D
c3_at 0x4223, 5, call near 0x705944 ; VA=00685240
c3_at 0x4228, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685245
c3_at 0x422b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685248
c3_at 0x422e, 5, call near 0x5b72c0 ; VA=0068524B
c3_at 0x4233, 2, c3rr 0x84, al, al ; test al, al ; VA=00685250
c3_at 0x4235, 2, je short 0x685268 ; VA=00685252
c3_at 0x4237, 5, call near 0x705944 ; VA=00685254
c3_at 0x423c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685259
c3_at 0x423f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068525C
c3_at 0x4242, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068525F
c3_at 0x4245, 5, call near 0x5b362c ; VA=00685262
c3_at 0x424a, 1, ret ; VA=00685267
c3_at 0x424b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685268
c3_at 0x424d, 1, ret ; VA=0068526A
opaque 0x424e, 0x28466b, 0x1
c3_at 0x424f, 5, call near 0x705944 ; VA=0068526C
c3_at 0x4254, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685271
c3_at 0x4257, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685274
c3_at 0x425a, 5, call near 0x5b72c0 ; VA=00685277
c3_at 0x425f, 2, c3rr 0x84, al, al ; test al, al ; VA=0068527C
c3_at 0x4261, 2, je short 0x685294 ; VA=0068527E
c3_at 0x4263, 5, call near 0x705944 ; VA=00685280
c3_at 0x4268, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685285
c3_at 0x426b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685288
c3_at 0x426e, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068528B
c3_at 0x4271, 5, call near 0x5b36b4 ; VA=0068528E
c3_at 0x4276, 1, ret ; VA=00685293
c3_at 0x4277, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685294
c3_at 0x4279, 1, ret ; VA=00685296
opaque 0x427a, 0x284697, 0x1
c3_at 0x427b, 1, push ebp ; VA=00685298
c3_at 0x427c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685299
c3_at 0x427e, 5, call near 0x705944 ; VA=0068529B
c3_at 0x4283, 3, mov eax, dword [byte eax + 0x4c] ; VA=006852A0
c3_at 0x4286, 3, mov eax, dword [byte eax + 0x6c] ; VA=006852A3
c3_at 0x4289, 5, call near 0x5b72c0 ; VA=006852A6
c3_at 0x428e, 2, c3rr 0x84, al, al ; test al, al ; VA=006852AB
c3_at 0x4290, 2, je short 0x6852c7 ; VA=006852AD
c3_at 0x4292, 5, call near 0x705944 ; VA=006852AF
c3_at 0x4297, 3, mov eax, dword [byte eax + 0x4c] ; VA=006852B4
c3_at 0x429a, 3, mov eax, dword [byte eax + 0x6c] ; VA=006852B7
c3_at 0x429d, 3, mov eax, dword [byte eax + 0x7c] ; VA=006852BA
c3_at 0x42a0, 3, mov edx, dword [byte ebp + 8] ; VA=006852BD
c3_at 0x42a3, 5, call near 0x5b354c ; VA=006852C0
c3_at 0x42a8, 2, jmp short 0x6852ca ; VA=006852C5
c3_at 0x42aa, 3, or eax, strict byte 0xffffffff ; VA=006852C7
c3_at 0x42ad, 1, pop ebp ; VA=006852CA
c3_at 0x42ae, 3, ret 4 ; VA=006852CB
opaque 0x42b1, 0x2846ce, 0x2
c3_at 0x42b3, 1, push ebp ; VA=006852D0
c3_at 0x42b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006852D1
c3_at 0x42b6, 5, call near 0x705944 ; VA=006852D3
c3_at 0x42bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006852D8
c3_at 0x42be, 3, mov eax, dword [byte eax + 0x6c] ; VA=006852DB
c3_at 0x42c1, 5, call near 0x5b72c0 ; VA=006852DE
c3_at 0x42c6, 2, c3rr 0x84, al, al ; test al, al ; VA=006852E3
c3_at 0x42c8, 2, je short 0x6852ff ; VA=006852E5
c3_at 0x42ca, 5, call near 0x705944 ; VA=006852E7
c3_at 0x42cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006852EC
c3_at 0x42d2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006852EF
c3_at 0x42d5, 3, mov eax, dword [byte eax + 0x7c] ; VA=006852F2
c3_at 0x42d8, 3, mov edx, dword [byte ebp + 8] ; VA=006852F5
c3_at 0x42db, 5, call near 0x5b357c ; VA=006852F8
c3_at 0x42e0, 2, jmp short 0x685302 ; VA=006852FD
c3_at 0x42e2, 3, or eax, strict byte 0xffffffff ; VA=006852FF
c3_at 0x42e5, 1, pop ebp ; VA=00685302
c3_at 0x42e6, 3, ret 4 ; VA=00685303
opaque 0x42e9, 0x284706, 0x2
c3_at 0x42eb, 1, push ebp ; VA=00685308
c3_at 0x42ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685309
c3_at 0x42ee, 5, call near 0x705944 ; VA=0068530B
c3_at 0x42f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685310
c3_at 0x42f6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685313
c3_at 0x42f9, 5, call near 0x5b72c0 ; VA=00685316
c3_at 0x42fe, 2, c3rr 0x84, al, al ; test al, al ; VA=0068531B
c3_at 0x4300, 2, je short 0x685337 ; VA=0068531D
c3_at 0x4302, 5, call near 0x705944 ; VA=0068531F
c3_at 0x4307, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685324
c3_at 0x430a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685327
c3_at 0x430d, 3, mov eax, dword [byte eax + 0x7c] ; VA=0068532A
c3_at 0x4310, 3, mov edx, dword [byte ebp + 8] ; VA=0068532D
c3_at 0x4313, 5, call near 0x5b35b8 ; VA=00685330
c3_at 0x4318, 2, jmp short 0x68533a ; VA=00685335
c3_at 0x431a, 3, or eax, strict byte 0xffffffff ; VA=00685337
c3_at 0x431d, 1, pop ebp ; VA=0068533A
c3_at 0x431e, 3, ret 4 ; VA=0068533B
opaque 0x4321, 0x28473e, 0x2
c3_at 0x4323, 5, call near 0x705944 ; VA=00685340
c3_at 0x4328, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685345
c3_at 0x432b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685348
c3_at 0x432e, 5, call near 0x5b5768 ; VA=0068534B
c3_at 0x4333, 1, ret ; VA=00685350
opaque 0x4334, 0x284751, 0x3
c3_at 0x4337, 5, call near 0x705944 ; VA=00685354
c3_at 0x433c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685359
c3_at 0x433f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068535C
c3_at 0x4342, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068535F
c3_at 0x4344, 5, call near 0x5b58a4 ; VA=00685361
c3_at 0x4349, 1, ret ; VA=00685366
opaque 0x434a, 0x284767, 0x1
c3_at 0x434b, 5, call near 0x705944 ; VA=00685368
c3_at 0x4350, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068536D
c3_at 0x4353, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685370
c3_at 0x4356, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00685373
c3_at 0x4358, 5, call near 0x5b5ca8 ; VA=00685375
c3_at 0x435d, 1, ret ; VA=0068537A
opaque 0x435e, 0x28477b, 0x1
c3_at 0x435f, 1, push ebp ; VA=0068537C
c3_at 0x4360, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068537D
c3_at 0x4362, 3, mov eax, dword [byte ebp + 8] ; VA=0068537F
c3_at 0x4365, 5, call near 0x5a3da0 ; VA=00685382
c3_at 0x436a, 1, pop ebp ; VA=00685387
c3_at 0x436b, 3, ret 4 ; VA=00685388
opaque 0x436e, 0x28478b, 0x1
c3_at 0x436f, 5, call near 0x705944 ; VA=0068538C
c3_at 0x4374, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685391
c3_at 0x4377, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685394
c3_at 0x437a, 5, call near 0x5baf04 ; VA=00685397
c3_at 0x437f, 1, ret ; VA=0068539C
opaque 0x4380, 0x28479d, 0x3
c3_at 0x4383, 5, call near 0x705944 ; VA=006853A0
c3_at 0x4388, 3, mov eax, dword [byte eax + 0x4c] ; VA=006853A5
c3_at 0x438b, 3, mov eax, dword [byte eax + 0x6c] ; VA=006853A8
c3_at 0x438e, 6, mov eax, dword [dword eax + 0x80] ; VA=006853AB
c3_at 0x4394, 1, ret ; VA=006853B1
opaque 0x4395, 0x2847b2, 0x2
c3_at 0x4397, 5, call near 0x705944 ; VA=006853B4
c3_at 0x439c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006853B9
c3_at 0x439f, 3, mov eax, dword [byte eax + 0x6c] ; VA=006853BC
c3_at 0x43a2, 4, cmp byte [byte eax + 0x1c], strict byte 0 ; VA=006853BF
c3_at 0x43a6, 2, je short 0x6853db ; VA=006853C3
c3_at 0x43a8, 5, call near 0x705944 ; VA=006853C5
c3_at 0x43ad, 3, mov eax, dword [byte eax + 0x4c] ; VA=006853CA
c3_at 0x43b0, 3, mov eax, dword [byte eax + 0x6c] ; VA=006853CD
c3_at 0x43b3, 5, call near 0x736b08 ; VA=006853D0
c3_at 0x43b8, 4, cmp byte [byte eax + 0xc], strict byte 0 ; VA=006853D5
c3_at 0x43bc, 2, jne short 0x6853de ; VA=006853D9
c3_at 0x43be, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006853DB
c3_at 0x43c0, 1, ret ; VA=006853DD
c3_at 0x43c1, 2, mov al, strict byte 1 ; VA=006853DE
c3_at 0x43c3, 1, ret ; VA=006853E0
opaque 0x43c4, 0x2847e1, 0x3
c3_at 0x43c7, 1, push ebp ; VA=006853E4
c3_at 0x43c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006853E5
c3_at 0x43ca, 5, call near 0x705944 ; VA=006853E7
c3_at 0x43cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006853EC
c3_at 0x43d2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006853EF
c3_at 0x43d5, 6, mov edx, dword [dword eax + 0x84] ; VA=006853F2
c3_at 0x43db, 3, mov eax, dword [byte ebp + 8] ; VA=006853F8
c3_at 0x43de, 5, call near 0x405454 ; VA=006853FB
c3_at 0x43e3, 1, pop ebp ; VA=00685400
c3_at 0x43e4, 3, ret 4 ; VA=00685401
c3_at 0x43e7, 1, push ebp ; VA=00685404
c3_at 0x43e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685405
c3_at 0x43ea, 5, call near 0x705944 ; VA=00685407
c3_at 0x43ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068540C
c3_at 0x43f2, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068540F
c3_at 0x43f5, 5, call near 0x736b08 ; VA=00685412
c3_at 0x43fa, 3, mov edx, dword [byte eax + 4] ; VA=00685417
c3_at 0x43fd, 3, mov eax, dword [byte ebp + 8] ; VA=0068541A
c3_at 0x4400, 5, call near 0x405454 ; VA=0068541D
c3_at 0x4405, 1, pop ebp ; VA=00685422
c3_at 0x4406, 3, ret 4 ; VA=00685423
opaque 0x4409, 0x284826, 0x2
c3_at 0x440b, 1, push ebp ; VA=00685428
c3_at 0x440c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685429
c3_at 0x440e, 1, push ebx ; VA=0068542B
c3_at 0x440f, 1, push esi ; VA=0068542C
c3_at 0x4410, 1, push edi ; VA=0068542D
c3_at 0x4411, 3, mov esi, dword [byte ebp + 0xc] ; VA=0068542E
c3_at 0x4414, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00685431
c3_at 0x4416, 5, call near 0x705944 ; VA=00685433
c3_at 0x441b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685438
c3_at 0x441d, 5, call near 0x70643c ; VA=0068543A
c3_at 0x4422, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068543F
c3_at 0x4424, 2, je short 0x6854ae ; VA=00685441
c3_at 0x4426, 2, c3rr 0x8b, edi, esi ; mov edi, esi ; VA=00685443
c3_at 0x4428, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00685445
c3_at 0x442a, 5, call near 0x895878 ; VA=00685447
c3_at 0x442f, 5, call near 0x705944 ; VA=0068544C
c3_at 0x4434, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685451
c3_at 0x4437, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685454
c3_at 0x443a, 3, mov eax, dword [byte eax + 0x24] ; VA=00685457
c3_at 0x443d, 3, mov eax, dword [byte eax + 0x1c] ; VA=0068545A
c3_at 0x4440, 3, cmp eax, dword [byte ebp + 8] ; VA=0068545D
c3_at 0x4443, 2, jne short 0x68547b ; VA=00685460
c3_at 0x4445, 5, call near 0x705944 ; VA=00685462
c3_at 0x444a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685467
c3_at 0x444d, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068546A
c3_at 0x4450, 3, mov eax, dword [byte eax + 0x24] ; VA=0068546D
c3_at 0x4453, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00685470
c3_at 0x4455, 2, mov ecx, dword [eax] ; VA=00685472
c3_at 0x4457, 3, call dword [byte ecx + 0x10] ; VA=00685474
c3_at 0x445a, 2, mov bl, strict byte 1 ; VA=00685477
c3_at 0x445c, 2, jmp short 0x6854ae ; VA=00685479
c3_at 0x445e, 5, call near 0x705944 ; VA=0068547B
c3_at 0x4463, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685480
c3_at 0x4466, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685483
c3_at 0x4469, 3, mov edx, dword [byte ebp + 8] ; VA=00685486
c3_at 0x446c, 5, call near 0x5baab0 ; VA=00685489
c3_at 0x4471, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068548E
c3_at 0x4473, 2, je short 0x6854ae ; VA=00685490
c3_at 0x4475, 5, call near 0x705944 ; VA=00685492
c3_at 0x447a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685497
c3_at 0x447d, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068549A
c3_at 0x4480, 3, mov edx, dword [byte ebp + 8] ; VA=0068549D
c3_at 0x4483, 5, call near 0x5baab0 ; VA=006854A0
c3_at 0x4488, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006854A5
c3_at 0x448a, 2, mov ecx, dword [eax] ; VA=006854A7
c3_at 0x448c, 3, call dword [byte ecx + 0x10] ; VA=006854A9
c3_at 0x448f, 2, mov bl, strict byte 1 ; VA=006854AC
c3_at 0x4491, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006854AE
c3_at 0x4493, 1, pop edi ; VA=006854B0
c3_at 0x4494, 1, pop esi ; VA=006854B1
c3_at 0x4495, 1, pop ebx ; VA=006854B2
c3_at 0x4496, 1, pop ebp ; VA=006854B3
c3_at 0x4497, 3, ret 8 ; VA=006854B4
opaque 0x449a, 0x2848b7, 0x1
c3_at 0x449b, 1, push ebp ; VA=006854B8
c3_at 0x449c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006854B9
c3_at 0x449e, 3, mov edx, dword [byte ebp + 8] ; VA=006854BB
c3_at 0x44a1, 3, mov eax, dword [byte ebp + 0xc] ; VA=006854BE
c3_at 0x44a4, 5, call near 0x5b4cc4 ; VA=006854C1
c3_at 0x44a9, 1, pop ebp ; VA=006854C6
c3_at 0x44aa, 3, ret 8 ; VA=006854C7
opaque 0x44ad, 0x2848ca, 0x2
c3_at 0x44af, 1, push ebp ; VA=006854CC
c3_at 0x44b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006854CD
c3_at 0x44b2, 3, mov eax, dword [byte ebp + 8] ; VA=006854CF
c3_at 0x44b5, 5, call near 0x5b4cb0 ; VA=006854D2
c3_at 0x44ba, 1, pop ebp ; VA=006854D7
c3_at 0x44bb, 3, ret 4 ; VA=006854D8
opaque 0x44be, 0x2848db, 0x1
c3_at 0x44bf, 5, call near 0x705944 ; VA=006854DC
c3_at 0x44c4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006854E1
c3_at 0x44c7, 3, mov eax, dword [byte eax + 0x6c] ; VA=006854E4
c3_at 0x44ca, 4, cmp byte [byte eax + 0x1c], strict byte 0 ; VA=006854E7
c3_at 0x44ce, 2, je short 0x6854fe ; VA=006854EB
c3_at 0x44d0, 5, call near 0x705944 ; VA=006854ED
c3_at 0x44d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006854F2
c3_at 0x44d8, 3, mov eax, dword [byte eax + 0x6c] ; VA=006854F5
c3_at 0x44db, 5, call near 0x5bab34 ; VA=006854F8
c3_at 0x44e0, 1, ret ; VA=006854FD
c3_at 0x44e1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006854FE
c3_at 0x44e3, 1, ret ; VA=00685500
opaque 0x44e4, 0x284901, 0x3
c3_at 0x44e7, 1, push ebp ; VA=00685504
c3_at 0x44e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685505
c3_at 0x44ea, 1, push ebx ; VA=00685507
c3_at 0x44eb, 3, mov ebx, dword [byte ebp + 8] ; VA=00685508
c3_at 0x44ee, 5, call near 0x705944 ; VA=0068550B
c3_at 0x44f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685510
c3_at 0x44f6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685513
c3_at 0x44f9, 5, call near 0x5bab34 ; VA=00685516
c3_at 0x44fe, 1, cdq ; VA=0068551B
c3_at 0x44ff, 1, push edx ; VA=0068551C
c3_at 0x4500, 1, push eax ; VA=0068551D
c3_at 0x4501, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068551E
c3_at 0x4503, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00685520
c3_at 0x4505, 4, cmp edx, dword [byte esp + 4] ; VA=00685522
c3_at 0x4509, 2, jne short 0x685531 ; VA=00685526
c3_at 0x450b, 3, cmp eax, dword [esp] ; VA=00685528
c3_at 0x450e, 1, pop edx ; VA=0068552B
c3_at 0x450f, 1, pop eax ; VA=0068552C
c3_at 0x4510, 2, jae short 0x68554c ; VA=0068552D
c3_at 0x4512, 2, jmp short 0x685535 ; VA=0068552F
c3_at 0x4514, 1, pop edx ; VA=00685531
c3_at 0x4515, 1, pop eax ; VA=00685532
c3_at 0x4516, 2, jge short 0x68554c ; VA=00685533
c3_at 0x4518, 5, call near 0x705944 ; VA=00685535
c3_at 0x451d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068553A
c3_at 0x4520, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068553D
c3_at 0x4523, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685540
c3_at 0x4525, 5, call near 0x5baae0 ; VA=00685542
c3_at 0x452a, 3, mov eax, dword [byte eax + 0x10] ; VA=00685547
c3_at 0x452d, 2, jmp short 0x68554e ; VA=0068554A
c3_at 0x452f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068554C
c3_at 0x4531, 1, pop ebx ; VA=0068554E
c3_at 0x4532, 1, pop ebp ; VA=0068554F
c3_at 0x4533, 3, ret 4 ; VA=00685550
opaque 0x4536, 0x284953, 0x1
c3_at 0x4537, 1, push ebp ; VA=00685554
c3_at 0x4538, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685555
c3_at 0x453a, 1, push ebx ; VA=00685557
c3_at 0x453b, 1, push esi ; VA=00685558
c3_at 0x453c, 3, mov esi, dword [byte ebp + 8] ; VA=00685559
c3_at 0x453f, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0068555C
c3_at 0x4542, 5, call near 0x705944 ; VA=0068555F
c3_at 0x4547, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685564
c3_at 0x454a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685567
c3_at 0x454d, 5, call near 0x5bab34 ; VA=0068556A
c3_at 0x4552, 1, cdq ; VA=0068556F
c3_at 0x4553, 1, push edx ; VA=00685570
c3_at 0x4554, 1, push eax ; VA=00685571
c3_at 0x4555, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00685572
c3_at 0x4557, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00685574
c3_at 0x4559, 4, cmp edx, dword [byte esp + 4] ; VA=00685576
c3_at 0x455d, 2, jne short 0x685585 ; VA=0068557A
c3_at 0x455f, 3, cmp eax, dword [esp] ; VA=0068557C
c3_at 0x4562, 1, pop edx ; VA=0068557F
c3_at 0x4563, 1, pop eax ; VA=00685580
c3_at 0x4564, 2, jae short 0x6855a7 ; VA=00685581
c3_at 0x4566, 2, jmp short 0x685589 ; VA=00685583
c3_at 0x4568, 1, pop edx ; VA=00685585
c3_at 0x4569, 1, pop eax ; VA=00685586
c3_at 0x456a, 2, jge short 0x6855a7 ; VA=00685587
c3_at 0x456c, 5, call near 0x705944 ; VA=00685589
c3_at 0x4571, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068558E
c3_at 0x4574, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685591
c3_at 0x4577, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685594
c3_at 0x4579, 5, call near 0x5baae0 ; VA=00685596
c3_at 0x457e, 3, mov edx, dword [byte eax + 8] ; VA=0068559B
c3_at 0x4581, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068559E
c3_at 0x4583, 5, call near 0x405454 ; VA=006855A0
c3_at 0x4588, 2, jmp short 0x6855ae ; VA=006855A5
c3_at 0x458a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006855A7
c3_at 0x458c, 5, call near 0x405400 ; VA=006855A9
c3_at 0x4591, 1, pop esi ; VA=006855AE
c3_at 0x4592, 1, pop ebx ; VA=006855AF
c3_at 0x4593, 1, pop ebp ; VA=006855B0
c3_at 0x4594, 3, ret 8 ; VA=006855B1
c3_at 0x4597, 1, push ebp ; VA=006855B4
c3_at 0x4598, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006855B5
c3_at 0x459a, 1, push ebx ; VA=006855B7
c3_at 0x459b, 1, push esi ; VA=006855B8
c3_at 0x459c, 3, mov esi, dword [byte ebp + 8] ; VA=006855B9
c3_at 0x459f, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006855BC
c3_at 0x45a2, 5, call near 0x705944 ; VA=006855BF
c3_at 0x45a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006855C4
c3_at 0x45aa, 3, mov eax, dword [byte eax + 0x6c] ; VA=006855C7
c3_at 0x45ad, 5, call near 0x5bab34 ; VA=006855CA
c3_at 0x45b2, 1, cdq ; VA=006855CF
c3_at 0x45b3, 1, push edx ; VA=006855D0
c3_at 0x45b4, 1, push eax ; VA=006855D1
c3_at 0x45b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006855D2
c3_at 0x45b7, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006855D4
c3_at 0x45b9, 4, cmp edx, dword [byte esp + 4] ; VA=006855D6
c3_at 0x45bd, 2, jne short 0x6855e5 ; VA=006855DA
c3_at 0x45bf, 3, cmp eax, dword [esp] ; VA=006855DC
c3_at 0x45c2, 1, pop edx ; VA=006855DF
c3_at 0x45c3, 1, pop eax ; VA=006855E0
c3_at 0x45c4, 2, jae short 0x685607 ; VA=006855E1
c3_at 0x45c6, 2, jmp short 0x6855e9 ; VA=006855E3
c3_at 0x45c8, 1, pop edx ; VA=006855E5
c3_at 0x45c9, 1, pop eax ; VA=006855E6
c3_at 0x45ca, 2, jge short 0x685607 ; VA=006855E7
c3_at 0x45cc, 5, call near 0x705944 ; VA=006855E9
c3_at 0x45d1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006855EE
c3_at 0x45d4, 3, mov eax, dword [byte eax + 0x6c] ; VA=006855F1
c3_at 0x45d7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006855F4
c3_at 0x45d9, 5, call near 0x5baae0 ; VA=006855F6
c3_at 0x45de, 3, mov edx, dword [byte eax + 8] ; VA=006855FB
c3_at 0x45e1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006855FE
c3_at 0x45e3, 5, call near 0x405454 ; VA=00685600
c3_at 0x45e8, 2, jmp short 0x68560e ; VA=00685605
c3_at 0x45ea, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00685607
c3_at 0x45ec, 5, call near 0x405400 ; VA=00685609
c3_at 0x45f1, 1, pop esi ; VA=0068560E
c3_at 0x45f2, 1, pop ebx ; VA=0068560F
c3_at 0x45f3, 1, pop ebp ; VA=00685610
c3_at 0x45f4, 3, ret 8 ; VA=00685611
c3_at 0x45f7, 1, push ebp ; VA=00685614
c3_at 0x45f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685615
c3_at 0x45fa, 1, push ebx ; VA=00685617
c3_at 0x45fb, 3, mov ebx, dword [byte ebp + 8] ; VA=00685618
c3_at 0x45fe, 5, call near 0x705944 ; VA=0068561B
c3_at 0x4603, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685620
c3_at 0x4606, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685623
c3_at 0x4609, 5, call near 0x5bab34 ; VA=00685626
c3_at 0x460e, 1, cdq ; VA=0068562B
c3_at 0x460f, 1, push edx ; VA=0068562C
c3_at 0x4610, 1, push eax ; VA=0068562D
c3_at 0x4611, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068562E
c3_at 0x4613, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00685630
c3_at 0x4615, 4, cmp edx, dword [byte esp + 4] ; VA=00685632
c3_at 0x4619, 2, jne short 0x685641 ; VA=00685636
c3_at 0x461b, 3, cmp eax, dword [esp] ; VA=00685638
c3_at 0x461e, 1, pop edx ; VA=0068563B
c3_at 0x461f, 1, pop eax ; VA=0068563C
c3_at 0x4620, 2, jae short 0x68565c ; VA=0068563D
c3_at 0x4622, 2, jmp short 0x685645 ; VA=0068563F
c3_at 0x4624, 1, pop edx ; VA=00685641
c3_at 0x4625, 1, pop eax ; VA=00685642
c3_at 0x4626, 2, jge short 0x68565c ; VA=00685643
c3_at 0x4628, 5, call near 0x705944 ; VA=00685645
c3_at 0x462d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068564A
c3_at 0x4630, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068564D
c3_at 0x4633, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685650
c3_at 0x4635, 5, call near 0x5baae0 ; VA=00685652
c3_at 0x463a, 3, mov al, byte [byte eax + 0xc] ; VA=00685657
c3_at 0x463d, 2, jmp short 0x68565e ; VA=0068565A
c3_at 0x463f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068565C
c3_at 0x4641, 1, pop ebx ; VA=0068565E
c3_at 0x4642, 1, pop ebp ; VA=0068565F
c3_at 0x4643, 3, ret 4 ; VA=00685660
opaque 0x4646, 0x284a63, 0x1
c3_at 0x4647, 1, push ebp ; VA=00685664
c3_at 0x4648, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685665
c3_at 0x464a, 1, push ebx ; VA=00685667
c3_at 0x464b, 1, push esi ; VA=00685668
c3_at 0x464c, 3, mov esi, dword [byte ebp + 8] ; VA=00685669
c3_at 0x464f, 5, call near 0x705944 ; VA=0068566C
c3_at 0x4654, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685671
c3_at 0x4657, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685674
c3_at 0x465a, 5, call near 0x5bab34 ; VA=00685677
c3_at 0x465f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068567C
c3_at 0x4661, 1, dec ebx ; VA=0068567E
c3_at 0x4662, 3, cmp ebx, strict byte 0 ; VA=0068567F
c3_at 0x4665, 2, jl short 0x6856a1 ; VA=00685682
c3_at 0x4667, 5, call near 0x705944 ; VA=00685684
c3_at 0x466c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685689
c3_at 0x466f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068568C
c3_at 0x4672, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068568F
c3_at 0x4674, 5, call near 0x5baae0 ; VA=00685691
c3_at 0x4679, 3, cmp esi, dword [byte eax + 0x10] ; VA=00685696
c3_at 0x467c, 2, je short 0x6856a4 ; VA=00685699
c3_at 0x467e, 1, dec ebx ; VA=0068569B
c3_at 0x467f, 3, cmp ebx, strict byte -1 ; VA=0068569C
c3_at 0x4682, 2, jne short 0x685684 ; VA=0068569F
c3_at 0x4684, 3, or ebx, strict byte 0xffffffff ; VA=006856A1
c3_at 0x4687, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006856A4
c3_at 0x4689, 1, pop esi ; VA=006856A6
c3_at 0x468a, 1, pop ebx ; VA=006856A7
c3_at 0x468b, 1, pop ebp ; VA=006856A8
c3_at 0x468c, 3, ret 4 ; VA=006856A9
c3_at 0x468f, 1, push ebp ; VA=006856AC
c3_at 0x4690, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006856AD
c3_at 0x4692, 1, push ebx ; VA=006856AF
c3_at 0x4693, 1, push esi ; VA=006856B0
c3_at 0x4694, 3, mov esi, dword [byte ebp + 8] ; VA=006856B1
c3_at 0x4697, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006856B4
c3_at 0x469a, 5, call near 0x705944 ; VA=006856B7
c3_at 0x469f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006856BC
c3_at 0x46a2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006856BF
c3_at 0x46a5, 5, call near 0x5bab34 ; VA=006856C2
c3_at 0x46aa, 1, cdq ; VA=006856C7
c3_at 0x46ab, 1, push edx ; VA=006856C8
c3_at 0x46ac, 1, push eax ; VA=006856C9
c3_at 0x46ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006856CA
c3_at 0x46af, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006856CC
c3_at 0x46b1, 4, cmp edx, dword [byte esp + 4] ; VA=006856CE
c3_at 0x46b5, 2, jne short 0x6856dd ; VA=006856D2
c3_at 0x46b7, 3, cmp eax, dword [esp] ; VA=006856D4
c3_at 0x46ba, 1, pop edx ; VA=006856D7
c3_at 0x46bb, 1, pop eax ; VA=006856D8
c3_at 0x46bc, 2, jae short 0x6856ff ; VA=006856D9
c3_at 0x46be, 2, jmp short 0x6856e1 ; VA=006856DB
c3_at 0x46c0, 1, pop edx ; VA=006856DD
c3_at 0x46c1, 1, pop eax ; VA=006856DE
c3_at 0x46c2, 2, jge short 0x6856ff ; VA=006856DF
c3_at 0x46c4, 5, call near 0x705944 ; VA=006856E1
c3_at 0x46c9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006856E6
c3_at 0x46cc, 3, mov eax, dword [byte eax + 0x6c] ; VA=006856E9
c3_at 0x46cf, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006856EC
c3_at 0x46d1, 5, call near 0x5baae0 ; VA=006856EE
c3_at 0x46d6, 3, mov edx, dword [byte eax + 4] ; VA=006856F3
c3_at 0x46d9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006856F6
c3_at 0x46db, 5, call near 0x405454 ; VA=006856F8
c3_at 0x46e0, 2, jmp short 0x685706 ; VA=006856FD
c3_at 0x46e2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006856FF
c3_at 0x46e4, 5, call near 0x405400 ; VA=00685701
c3_at 0x46e9, 1, pop esi ; VA=00685706
c3_at 0x46ea, 1, pop ebx ; VA=00685707
c3_at 0x46eb, 1, pop ebp ; VA=00685708
c3_at 0x46ec, 3, ret 8 ; VA=00685709
c3_at 0x46ef, 1, push ebp ; VA=0068570C
c3_at 0x46f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068570D
c3_at 0x46f2, 1, push ebx ; VA=0068570F
c3_at 0x46f3, 3, mov ebx, dword [byte ebp + 8] ; VA=00685710
c3_at 0x46f6, 5, call near 0x705944 ; VA=00685713
c3_at 0x46fb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685718
c3_at 0x46fe, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068571B
c3_at 0x4701, 5, call near 0x5bab34 ; VA=0068571E
c3_at 0x4706, 1, cdq ; VA=00685723
c3_at 0x4707, 1, push edx ; VA=00685724
c3_at 0x4708, 1, push eax ; VA=00685725
c3_at 0x4709, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00685726
c3_at 0x470b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00685728
c3_at 0x470d, 4, cmp edx, dword [byte esp + 4] ; VA=0068572A
c3_at 0x4711, 2, jne short 0x685739 ; VA=0068572E
c3_at 0x4713, 3, cmp eax, dword [esp] ; VA=00685730
c3_at 0x4716, 1, pop edx ; VA=00685733
c3_at 0x4717, 1, pop eax ; VA=00685734
c3_at 0x4718, 2, jae short 0x68575a ; VA=00685735
c3_at 0x471a, 2, jmp short 0x68573d ; VA=00685737
c3_at 0x471c, 1, pop edx ; VA=00685739
c3_at 0x471d, 1, pop eax ; VA=0068573A
c3_at 0x471e, 2, jge short 0x68575a ; VA=0068573B
c3_at 0x4720, 5, call near 0x705944 ; VA=0068573D
c3_at 0x4725, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685742
c3_at 0x4728, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685745
c3_at 0x472b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685748
c3_at 0x472d, 5, call near 0x5baae0 ; VA=0068574A
c3_at 0x4732, 3, add eax, strict byte 4 ; VA=0068574F
c3_at 0x4735, 3, mov edx, dword [byte ebp + 0xc] ; VA=00685752
c3_at 0x4738, 5, call near 0x405454 ; VA=00685755
c3_at 0x473d, 1, pop ebx ; VA=0068575A
c3_at 0x473e, 1, pop ebp ; VA=0068575B
c3_at 0x473f, 3, ret 8 ; VA=0068575C
opaque 0x4742, 0x284b5f, 0x1
c3_at 0x4743, 1, push ebp ; VA=00685760
c3_at 0x4744, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685761
c3_at 0x4746, 1, push ebx ; VA=00685763
c3_at 0x4747, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00685764
c3_at 0x474a, 5, call near 0x705944 ; VA=00685767
c3_at 0x474f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068576C
c3_at 0x4751, 5, call near 0x70643c ; VA=0068576E
c3_at 0x4756, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00685773
c3_at 0x4758, 2, je short 0x68578c ; VA=00685775
c3_at 0x475a, 5, call near 0x705944 ; VA=00685777
c3_at 0x475f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068577C
c3_at 0x4762, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068577F
c3_at 0x4765, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=00685782
c3_at 0x4767, 3, mov edx, dword [byte ebp + 8] ; VA=00685784
c3_at 0x476a, 5, call near 0x5bae28 ; VA=00685787
c3_at 0x476f, 1, pop ebx ; VA=0068578C
c3_at 0x4770, 1, pop ebp ; VA=0068578D
c3_at 0x4771, 3, ret 8 ; VA=0068578E
opaque 0x4774, 0x284b91, 0x3
c3_at 0x4777, 1, push ebx ; VA=00685794
c3_at 0x4778, 5, call near 0x705944 ; VA=00685795
c3_at 0x477d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068579A
c3_at 0x4780, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068579D
c3_at 0x4783, 3, mov ebx, dword [byte eax + 0x74] ; VA=006857A0
c3_at 0x4786, 5, call near 0x705944 ; VA=006857A3
c3_at 0x478b, 3, mov dword [byte eax + 0x74], ebx ; VA=006857A8
c3_at 0x478e, 5, call near 0x705944 ; VA=006857AB
c3_at 0x4793, 3, mov eax, dword [byte eax + 0x74] ; VA=006857B0
c3_at 0x4796, 1, pop ebx ; VA=006857B3
c3_at 0x4797, 1, ret ; VA=006857B4
opaque 0x4798, 0x284bb5, 0x3
c3_at 0x479b, 5, call near 0x705944 ; VA=006857B8
c3_at 0x47a0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006857BD
c3_at 0x47a3, 3, mov eax, dword [byte eax + 0x6c] ; VA=006857C0
c3_at 0x47a6, 3, mov eax, dword [byte eax + 0x78] ; VA=006857C3
c3_at 0x47a9, 1, ret ; VA=006857C6
opaque 0x47aa, 0x284bc7, 0x1
c3_at 0x47ab, 5, call near 0x705944 ; VA=006857C8
c3_at 0x47b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006857CD
c3_at 0x47b3, 3, mov eax, dword [byte eax + 0x6c] ; VA=006857D0
c3_at 0x47b6, 6, mov al, byte [dword eax + 0x130] ; VA=006857D3
c3_at 0x47bc, 1, ret ; VA=006857D9
opaque 0x47bd, 0x284bda, 0x2
c3_at 0x47bf, 1, push ebp ; VA=006857DC
c3_at 0x47c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006857DD
c3_at 0x47c2, 5, call near 0x705944 ; VA=006857DF
c3_at 0x47c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006857E4
c3_at 0x47ca, 3, mov eax, dword [byte eax + 0x6c] ; VA=006857E7
c3_at 0x47cd, 3, mov dl, byte [byte ebp + 8] ; VA=006857EA
c3_at 0x47d0, 6, mov byte [dword eax + 0x130], dl ; VA=006857ED
c3_at 0x47d6, 1, pop ebp ; VA=006857F3
c3_at 0x47d7, 3, ret 4 ; VA=006857F4
opaque 0x47da, 0x284bf7, 0x1
c3_at 0x47db, 5, call near 0x705944 ; VA=006857F8
c3_at 0x47e0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006857FD
c3_at 0x47e3, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685800
c3_at 0x47e6, 6, mov al, byte [dword eax + 0x132] ; VA=00685803
c3_at 0x47ec, 1, ret ; VA=00685809
opaque 0x47ed, 0x284c0a, 0x2
c3_at 0x47ef, 1, push ebp ; VA=0068580C
c3_at 0x47f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068580D
c3_at 0x47f2, 5, call near 0x705944 ; VA=0068580F
c3_at 0x47f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685814
c3_at 0x47fa, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685817
c3_at 0x47fd, 3, mov dl, byte [byte ebp + 8] ; VA=0068581A
c3_at 0x4800, 6, mov byte [dword eax + 0x132], dl ; VA=0068581D
c3_at 0x4806, 1, pop ebp ; VA=00685823
c3_at 0x4807, 3, ret 4 ; VA=00685824
opaque 0x480a, 0x284c27, 0x1
c3_at 0x480b, 5, call near 0x705944 ; VA=00685828
c3_at 0x4810, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068582D
c3_at 0x4813, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685830
c3_at 0x4816, 6, mov al, byte [dword eax + 0x131] ; VA=00685833
c3_at 0x481c, 1, ret ; VA=00685839
opaque 0x481d, 0x284c3a, 0x2
c3_at 0x481f, 1, push ebp ; VA=0068583C
c3_at 0x4820, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068583D
c3_at 0x4822, 5, call near 0x705944 ; VA=0068583F
c3_at 0x4827, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685844
c3_at 0x482a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685847
c3_at 0x482d, 3, mov dl, byte [byte ebp + 8] ; VA=0068584A
c3_at 0x4830, 6, mov byte [dword eax + 0x131], dl ; VA=0068584D
c3_at 0x4836, 1, pop ebp ; VA=00685853
c3_at 0x4837, 3, ret 4 ; VA=00685854
opaque 0x483a, 0x284c57, 0x1
c3_at 0x483b, 5, call near 0x705944 ; VA=00685858
c3_at 0x4840, 3, mov eax, dword [byte eax + 0x50] ; VA=0068585D
c3_at 0x4843, 1, push eax ; VA=00685860
c3_at 0x4844, 5, call near 0x705944 ; VA=00685861
c3_at 0x4849, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685866
c3_at 0x484c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685869
c3_at 0x484f, 1, pop edx ; VA=0068586C
c3_at 0x4850, 5, call near 0x733828 ; VA=0068586D
c3_at 0x4855, 1, ret ; VA=00685872
opaque 0x4856, 0x284c73, 0x1
c3_at 0x4857, 1, push ebp ; VA=00685874
c3_at 0x4858, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685875
c3_at 0x485a, 1, push ebx ; VA=00685877
c3_at 0x485b, 1, push esi ; VA=00685878
c3_at 0x485c, 3, mov esi, dword [byte ebp + 8] ; VA=00685879
c3_at 0x485f, 5, call near 0x705944 ; VA=0068587C
c3_at 0x4864, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685881
c3_at 0x4866, 5, call near 0x7060d8 ; VA=00685883
c3_at 0x486b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685888
c3_at 0x486d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068588A
c3_at 0x486f, 2, je short 0x6858a3 ; VA=0068588C
c3_at 0x4871, 5, call near 0x705944 ; VA=0068588E
c3_at 0x4876, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685893
c3_at 0x4879, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685896
c3_at 0x487c, 3, mov edx, dword [byte ebx + 0x18] ; VA=00685899
c3_at 0x487f, 5, call near 0x733828 ; VA=0068589C
c3_at 0x4884, 2, jmp short 0x6858f5 ; VA=006858A1
c3_at 0x4886, 5, call near 0x705944 ; VA=006858A3
c3_at 0x488b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006858A8
c3_at 0x488d, 5, call near 0x706090 ; VA=006858AA
c3_at 0x4892, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006858AF
c3_at 0x4894, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006858B1
c3_at 0x4896, 2, je short 0x6858d0 ; VA=006858B3
c3_at 0x4898, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006858B5
c3_at 0x489a, 5, call near 0x7c32ec ; VA=006858B7
c3_at 0x489f, 1, push eax ; VA=006858BC
c3_at 0x48a0, 5, call near 0x705944 ; VA=006858BD
c3_at 0x48a5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006858C2
c3_at 0x48a8, 3, mov eax, dword [byte eax + 0x6c] ; VA=006858C5
c3_at 0x48ab, 1, pop edx ; VA=006858C8
c3_at 0x48ac, 5, call near 0x733828 ; VA=006858C9
c3_at 0x48b1, 2, jmp short 0x6858f5 ; VA=006858CE
c3_at 0x48b3, 5, call near 0x705944 ; VA=006858D0
c3_at 0x48b8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006858D5
c3_at 0x48ba, 5, call near 0x706180 ; VA=006858D7
c3_at 0x48bf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006858DC
c3_at 0x48c1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006858DE
c3_at 0x48c3, 2, je short 0x6858f5 ; VA=006858E0
c3_at 0x48c5, 5, call near 0x705944 ; VA=006858E2
c3_at 0x48ca, 3, mov eax, dword [byte eax + 0x4c] ; VA=006858E7
c3_at 0x48cd, 3, mov eax, dword [byte eax + 0x6c] ; VA=006858EA
c3_at 0x48d0, 3, mov edx, dword [byte ebx + 0x24] ; VA=006858ED
c3_at 0x48d3, 5, call near 0x733828 ; VA=006858F0
c3_at 0x48d8, 1, pop esi ; VA=006858F5
c3_at 0x48d9, 1, pop ebx ; VA=006858F6
c3_at 0x48da, 1, pop ebp ; VA=006858F7
c3_at 0x48db, 3, ret 4 ; VA=006858F8
opaque 0x48de, 0x284cfb, 0x1
c3_at 0x48df, 5, call near 0x705944 ; VA=006858FC
c3_at 0x48e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685901
c3_at 0x48e7, 5, call near 0x710248 ; VA=00685904
c3_at 0x48ec, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00685909
c3_at 0x48f2, 1, push eax ; VA=0068590F
c3_at 0x48f3, 5, call near 0x705944 ; VA=00685910
c3_at 0x48f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685915
c3_at 0x48fb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685918
c3_at 0x48fe, 1, pop edx ; VA=0068591B
c3_at 0x48ff, 5, call near 0x733828 ; VA=0068591C
c3_at 0x4904, 1, ret ; VA=00685921
opaque 0x4905, 0x284d22, 0x2
c3_at 0x4907, 5, call near 0x705944 ; VA=00685924
c3_at 0x490c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685929
c3_at 0x490f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068592C
c3_at 0x4912, 3, mov eax, dword [byte eax + 0x58] ; VA=0068592F
c3_at 0x4915, 1, push eax ; VA=00685932
c3_at 0x4916, 5, call near 0x705944 ; VA=00685933
c3_at 0x491b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685938
c3_at 0x491e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068593B
c3_at 0x4921, 1, pop edx ; VA=0068593E
c3_at 0x4922, 5, call near 0x733828 ; VA=0068593F
c3_at 0x4927, 1, ret ; VA=00685944
opaque 0x4928, 0x284d45, 0x3
c3_at 0x492b, 5, call near 0x705944 ; VA=00685948
c3_at 0x4930, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068594D
c3_at 0x4933, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685950
c3_at 0x4936, 5, call near 0x733b68 ; VA=00685953
c3_at 0x493b, 1, ret ; VA=00685958
opaque 0x493c, 0x284d59, 0x3
c3_at 0x493f, 1, push ebp ; VA=0068595C
c3_at 0x4940, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068595D
c3_at 0x4942, 1, push ebx ; VA=0068595F
c3_at 0x4943, 3, mov ebx, dword [byte ebp + 8] ; VA=00685960
c3_at 0x4946, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00685963
c3_at 0x4948, 2, jne short 0x685974 ; VA=00685965
c3_at 0x494a, 5, call near 0x705944 ; VA=00685967
c3_at 0x494f, 3, mov eax, dword [byte eax + 0x50] ; VA=0068596C
c3_at 0x4952, 3, mov ebx, dword [byte eax + 0xc] ; VA=0068596F
c3_at 0x4955, 2, jmp short 0x685985 ; VA=00685972
c3_at 0x4957, 5, call near 0x705944 ; VA=00685974
c3_at 0x495c, 3, mov eax, dword [byte eax + 0x50] ; VA=00685979
c3_at 0x495f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068597C
c3_at 0x4961, 5, call near 0x863c3c ; VA=0068597E
c3_at 0x4966, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685983
c3_at 0x4968, 5, call near 0x705944 ; VA=00685985
c3_at 0x496d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068598A
c3_at 0x4970, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068598D
c3_at 0x4973, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685990
c3_at 0x4975, 5, call near 0x7340e4 ; VA=00685992
c3_at 0x497a, 1, pop ebx ; VA=00685997
c3_at 0x497b, 1, pop ebp ; VA=00685998
c3_at 0x497c, 3, ret 4 ; VA=00685999
c3_at 0x497f, 1, push ebp ; VA=0068599C
c3_at 0x4980, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068599D
c3_at 0x4982, 5, call near 0x705944 ; VA=0068599F
c3_at 0x4987, 3, mov eax, dword [byte eax + 0x4c] ; VA=006859A4
c3_at 0x498a, 3, mov eax, dword [byte eax + 0x6c] ; VA=006859A7
c3_at 0x498d, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006859AA
c3_at 0x498f, 3, mov edx, dword [byte ebp + 8] ; VA=006859AC
c3_at 0x4992, 5, call near 0x733bb4 ; VA=006859AF
c3_at 0x4997, 1, pop ebp ; VA=006859B4
c3_at 0x4998, 3, ret 4 ; VA=006859B5
c3_at 0x499b, 1, push ebp ; VA=006859B8
c3_at 0x499c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006859B9
c3_at 0x499e, 5, call near 0x705944 ; VA=006859BB
c3_at 0x49a3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006859C0
c3_at 0x49a6, 3, mov eax, dword [byte eax + 0x6c] ; VA=006859C3
c3_at 0x49a9, 2, mov cl, strict byte 1 ; VA=006859C6
c3_at 0x49ab, 3, mov edx, dword [byte ebp + 8] ; VA=006859C8
c3_at 0x49ae, 5, call near 0x733bb4 ; VA=006859CB
c3_at 0x49b3, 1, pop ebp ; VA=006859D0
c3_at 0x49b4, 3, ret 4 ; VA=006859D1
c3_at 0x49b7, 1, push ebp ; VA=006859D4
c3_at 0x49b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006859D5
c3_at 0x49ba, 5, call near 0x705944 ; VA=006859D7
c3_at 0x49bf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006859DC
c3_at 0x49c2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006859DF
c3_at 0x49c5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006859E2
c3_at 0x49c7, 3, mov edx, dword [byte ebp + 8] ; VA=006859E4
c3_at 0x49ca, 5, call near 0x733c28 ; VA=006859E7
c3_at 0x49cf, 1, pop ebp ; VA=006859EC
c3_at 0x49d0, 3, ret 4 ; VA=006859ED
c3_at 0x49d3, 1, push ebp ; VA=006859F0
c3_at 0x49d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006859F1
c3_at 0x49d6, 5, call near 0x705944 ; VA=006859F3
c3_at 0x49db, 3, mov eax, dword [byte eax + 0x4c] ; VA=006859F8
c3_at 0x49de, 3, mov eax, dword [byte eax + 0x6c] ; VA=006859FB
c3_at 0x49e1, 2, mov cl, strict byte 1 ; VA=006859FE
c3_at 0x49e3, 3, mov edx, dword [byte ebp + 8] ; VA=00685A00
c3_at 0x49e6, 5, call near 0x733c28 ; VA=00685A03
c3_at 0x49eb, 1, pop ebp ; VA=00685A08
c3_at 0x49ec, 3, ret 4 ; VA=00685A09
c3_at 0x49ef, 1, push ebp ; VA=00685A0C
c3_at 0x49f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685A0D
c3_at 0x49f2, 5, call near 0x705944 ; VA=00685A0F
c3_at 0x49f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685A14
c3_at 0x49fa, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685A17
c3_at 0x49fd, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00685A1A
c3_at 0x49ff, 3, mov edx, dword [byte ebp + 8] ; VA=00685A1C
c3_at 0x4a02, 5, call near 0x733ca0 ; VA=00685A1F
c3_at 0x4a07, 1, pop ebp ; VA=00685A24
c3_at 0x4a08, 3, ret 4 ; VA=00685A25
c3_at 0x4a0b, 1, push ebp ; VA=00685A28
c3_at 0x4a0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685A29
c3_at 0x4a0e, 5, call near 0x705944 ; VA=00685A2B
c3_at 0x4a13, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685A30
c3_at 0x4a16, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685A33
c3_at 0x4a19, 2, mov cl, strict byte 1 ; VA=00685A36
c3_at 0x4a1b, 3, mov edx, dword [byte ebp + 8] ; VA=00685A38
c3_at 0x4a1e, 5, call near 0x733ca0 ; VA=00685A3B
c3_at 0x4a23, 1, pop ebp ; VA=00685A40
c3_at 0x4a24, 3, ret 4 ; VA=00685A41
c3_at 0x4a27, 1, push ebp ; VA=00685A44
c3_at 0x4a28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685A45
c3_at 0x4a2a, 1, push ebx ; VA=00685A47
c3_at 0x4a2b, 5, call near 0x705944 ; VA=00685A48
c3_at 0x4a30, 3, mov eax, dword [byte eax + 0x50] ; VA=00685A4D
c3_at 0x4a33, 3, mov eax, dword [byte eax + 0x18] ; VA=00685A50
c3_at 0x4a36, 3, mov edx, dword [byte ebp + 8] ; VA=00685A53
c3_at 0x4a39, 5, call near 0x865338 ; VA=00685A56
c3_at 0x4a3e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685A5B
c3_at 0x4a40, 5, call near 0x705944 ; VA=00685A5D
c3_at 0x4a45, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685A62
c3_at 0x4a48, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685A65
c3_at 0x4a4b, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00685A68
c3_at 0x4a4d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685A6A
c3_at 0x4a4f, 5, call near 0x733bb4 ; VA=00685A6C
c3_at 0x4a54, 1, pop ebx ; VA=00685A71
c3_at 0x4a55, 1, pop ebp ; VA=00685A72
c3_at 0x4a56, 3, ret 4 ; VA=00685A73
opaque 0x4a59, 0x284e76, 0x2
c3_at 0x4a5b, 1, push ebp ; VA=00685A78
c3_at 0x4a5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685A79
c3_at 0x4a5e, 1, push ebx ; VA=00685A7B
c3_at 0x4a5f, 5, call near 0x705944 ; VA=00685A7C
c3_at 0x4a64, 3, mov eax, dword [byte eax + 0x50] ; VA=00685A81
c3_at 0x4a67, 3, mov eax, dword [byte eax + 0x18] ; VA=00685A84
c3_at 0x4a6a, 3, mov edx, dword [byte ebp + 8] ; VA=00685A87
c3_at 0x4a6d, 5, call near 0x865338 ; VA=00685A8A
c3_at 0x4a72, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685A8F
c3_at 0x4a74, 5, call near 0x705944 ; VA=00685A91
c3_at 0x4a79, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685A96
c3_at 0x4a7c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685A99
c3_at 0x4a7f, 2, mov cl, strict byte 1 ; VA=00685A9C
c3_at 0x4a81, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685A9E
c3_at 0x4a83, 5, call near 0x733bb4 ; VA=00685AA0
c3_at 0x4a88, 1, pop ebx ; VA=00685AA5
c3_at 0x4a89, 1, pop ebp ; VA=00685AA6
c3_at 0x4a8a, 3, ret 4 ; VA=00685AA7
opaque 0x4a8d, 0x284eaa, 0x2
c3_at 0x4a8f, 1, push ebp ; VA=00685AAC
c3_at 0x4a90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685AAD
c3_at 0x4a92, 1, push ebx ; VA=00685AAF
c3_at 0x4a93, 5, call near 0x705944 ; VA=00685AB0
c3_at 0x4a98, 3, mov eax, dword [byte eax + 0x50] ; VA=00685AB5
c3_at 0x4a9b, 3, mov eax, dword [byte eax + 0x18] ; VA=00685AB8
c3_at 0x4a9e, 3, mov edx, dword [byte ebp + 8] ; VA=00685ABB
c3_at 0x4aa1, 5, call near 0x865338 ; VA=00685ABE
c3_at 0x4aa6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685AC3
c3_at 0x4aa8, 5, call near 0x705944 ; VA=00685AC5
c3_at 0x4aad, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685ACA
c3_at 0x4ab0, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685ACD
c3_at 0x4ab3, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00685AD0
c3_at 0x4ab5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685AD2
c3_at 0x4ab7, 5, call near 0x733c28 ; VA=00685AD4
c3_at 0x4abc, 1, pop ebx ; VA=00685AD9
c3_at 0x4abd, 1, pop ebp ; VA=00685ADA
c3_at 0x4abe, 3, ret 4 ; VA=00685ADB
opaque 0x4ac1, 0x284ede, 0x2
c3_at 0x4ac3, 1, push ebp ; VA=00685AE0
c3_at 0x4ac4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685AE1
c3_at 0x4ac6, 1, push ebx ; VA=00685AE3
c3_at 0x4ac7, 5, call near 0x705944 ; VA=00685AE4
c3_at 0x4acc, 3, mov eax, dword [byte eax + 0x50] ; VA=00685AE9
c3_at 0x4acf, 3, mov eax, dword [byte eax + 0x18] ; VA=00685AEC
c3_at 0x4ad2, 3, mov edx, dword [byte ebp + 8] ; VA=00685AEF
c3_at 0x4ad5, 5, call near 0x865338 ; VA=00685AF2
c3_at 0x4ada, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685AF7
c3_at 0x4adc, 5, call near 0x705944 ; VA=00685AF9
c3_at 0x4ae1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685AFE
c3_at 0x4ae4, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685B01
c3_at 0x4ae7, 2, mov cl, strict byte 1 ; VA=00685B04
c3_at 0x4ae9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685B06
c3_at 0x4aeb, 5, call near 0x733c28 ; VA=00685B08
c3_at 0x4af0, 1, pop ebx ; VA=00685B0D
c3_at 0x4af1, 1, pop ebp ; VA=00685B0E
c3_at 0x4af2, 3, ret 4 ; VA=00685B0F
opaque 0x4af5, 0x284f12, 0x2
c3_at 0x4af7, 1, push ebp ; VA=00685B14
c3_at 0x4af8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685B15
c3_at 0x4afa, 1, push ebx ; VA=00685B17
c3_at 0x4afb, 5, call near 0x705944 ; VA=00685B18
c3_at 0x4b00, 3, mov eax, dword [byte eax + 0x50] ; VA=00685B1D
c3_at 0x4b03, 3, mov eax, dword [byte eax + 0x18] ; VA=00685B20
c3_at 0x4b06, 3, mov edx, dword [byte ebp + 8] ; VA=00685B23
c3_at 0x4b09, 5, call near 0x865338 ; VA=00685B26
c3_at 0x4b0e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685B2B
c3_at 0x4b10, 5, call near 0x705944 ; VA=00685B2D
c3_at 0x4b15, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685B32
c3_at 0x4b18, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685B35
c3_at 0x4b1b, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00685B38
c3_at 0x4b1d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685B3A
c3_at 0x4b1f, 5, call near 0x733ca0 ; VA=00685B3C
c3_at 0x4b24, 1, pop ebx ; VA=00685B41
c3_at 0x4b25, 1, pop ebp ; VA=00685B42
c3_at 0x4b26, 3, ret 4 ; VA=00685B43
opaque 0x4b29, 0x284f46, 0x2
c3_at 0x4b2b, 1, push ebp ; VA=00685B48
c3_at 0x4b2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685B49
c3_at 0x4b2e, 1, push ebx ; VA=00685B4B
c3_at 0x4b2f, 5, call near 0x705944 ; VA=00685B4C
c3_at 0x4b34, 3, mov eax, dword [byte eax + 0x50] ; VA=00685B51
c3_at 0x4b37, 3, mov eax, dword [byte eax + 0x18] ; VA=00685B54
c3_at 0x4b3a, 3, mov edx, dword [byte ebp + 8] ; VA=00685B57
c3_at 0x4b3d, 5, call near 0x865338 ; VA=00685B5A
c3_at 0x4b42, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685B5F
c3_at 0x4b44, 5, call near 0x705944 ; VA=00685B61
c3_at 0x4b49, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685B66
c3_at 0x4b4c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685B69
c3_at 0x4b4f, 2, mov cl, strict byte 1 ; VA=00685B6C
c3_at 0x4b51, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685B6E
c3_at 0x4b53, 5, call near 0x733ca0 ; VA=00685B70
c3_at 0x4b58, 1, pop ebx ; VA=00685B75
c3_at 0x4b59, 1, pop ebp ; VA=00685B76
c3_at 0x4b5a, 3, ret 4 ; VA=00685B77
opaque 0x4b5d, 0x284f7a, 0x2
c3_at 0x4b5f, 1, push ebp ; VA=00685B7C
c3_at 0x4b60, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685B7D
c3_at 0x4b62, 5, call near 0x705944 ; VA=00685B7F
c3_at 0x4b67, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685B84
c3_at 0x4b6a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685B87
c3_at 0x4b6d, 3, mov edx, dword [byte ebp + 8] ; VA=00685B8A
c3_at 0x4b70, 5, call near 0x733e7c ; VA=00685B8D
c3_at 0x4b75, 1, pop ebp ; VA=00685B92
c3_at 0x4b76, 3, ret 4 ; VA=00685B93
opaque 0x4b79, 0x284f96, 0x2
c3_at 0x4b7b, 1, push ebp ; VA=00685B98
c3_at 0x4b7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685B99
c3_at 0x4b7e, 5, call near 0x705944 ; VA=00685B9B
c3_at 0x4b83, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685BA0
c3_at 0x4b86, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685BA3
c3_at 0x4b89, 3, mov edx, dword [byte ebp + 8] ; VA=00685BA6
c3_at 0x4b8c, 5, call near 0x733d50 ; VA=00685BA9
c3_at 0x4b91, 1, pop ebp ; VA=00685BAE
c3_at 0x4b92, 3, ret 4 ; VA=00685BAF
opaque 0x4b95, 0x284fb2, 0x2
c3_at 0x4b97, 1, push ebp ; VA=00685BB4
c3_at 0x4b98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685BB5
c3_at 0x4b9a, 5, call near 0x705944 ; VA=00685BB7
c3_at 0x4b9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685BBC
c3_at 0x4ba2, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685BBF
c3_at 0x4ba5, 3, mov edx, dword [byte ebp + 8] ; VA=00685BC2
c3_at 0x4ba8, 5, call near 0x733fb0 ; VA=00685BC5
c3_at 0x4bad, 1, pop ebp ; VA=00685BCA
c3_at 0x4bae, 3, ret 4 ; VA=00685BCB
opaque 0x4bb1, 0x284fce, 0x2
c3_at 0x4bb3, 5, call near 0x705944 ; VA=00685BD0
c3_at 0x4bb8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685BD5
c3_at 0x4bbb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685BD8
c3_at 0x4bbe, 6, mov eax, dword [dword eax + 0xc4] ; VA=00685BDB
c3_at 0x4bc4, 5, call near 0x5bb308 ; VA=00685BE1
c3_at 0x4bc9, 1, ret ; VA=00685BE6
opaque 0x4bca, 0x284fe7, 0x1
c3_at 0x4bcb, 1, push ebp ; VA=00685BE8
c3_at 0x4bcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685BE9
c3_at 0x4bce, 5, call near 0x705944 ; VA=00685BEB
c3_at 0x4bd3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685BF0
c3_at 0x4bd6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685BF3
c3_at 0x4bd9, 6, mov eax, dword [dword eax + 0xc4] ; VA=00685BF6
c3_at 0x4bdf, 3, mov edx, dword [byte ebp + 8] ; VA=00685BFC
c3_at 0x4be2, 3, mov dword [byte eax + 0x48], edx ; VA=00685BFF
c3_at 0x4be5, 1, pop ebp ; VA=00685C02
c3_at 0x4be6, 3, ret 4 ; VA=00685C03
opaque 0x4be9, 0x285006, 0x2
c3_at 0x4beb, 5, call near 0x705944 ; VA=00685C08
c3_at 0x4bf0, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685C0D
c3_at 0x4bf3, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685C10
c3_at 0x4bf6, 6, mov al, byte [dword eax + 0x133] ; VA=00685C13
c3_at 0x4bfc, 1, ret ; VA=00685C19
opaque 0x4bfd, 0x28501a, 0x2
c3_at 0x4bff, 1, push ebp ; VA=00685C1C
c3_at 0x4c00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685C1D
c3_at 0x4c02, 5, call near 0x705944 ; VA=00685C1F
c3_at 0x4c07, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685C24
c3_at 0x4c0a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685C27
c3_at 0x4c0d, 3, mov dl, byte [byte ebp + 8] ; VA=00685C2A
c3_at 0x4c10, 6, mov byte [dword eax + 0x133], dl ; VA=00685C2D
c3_at 0x4c16, 1, pop ebp ; VA=00685C33
c3_at 0x4c17, 3, ret 4 ; VA=00685C34
opaque 0x4c1a, 0x285037, 0x1
c3_at 0x4c1b, 1, push ebp ; VA=00685C38
c3_at 0x4c1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685C39
c3_at 0x4c1e, 5, call near 0x705944 ; VA=00685C3B
c3_at 0x4c23, 3, mov eax, dword [byte eax + 0x50] ; VA=00685C40
c3_at 0x4c26, 3, mov edx, dword [byte ebp + 8] ; VA=00685C43
c3_at 0x4c29, 5, call near 0x863c3c ; VA=00685C46
c3_at 0x4c2e, 1, push eax ; VA=00685C4B
c3_at 0x4c2f, 5, call near 0x705944 ; VA=00685C4C
c3_at 0x4c34, 3, mov eax, dword [byte eax + 0x50] ; VA=00685C51
c3_at 0x4c37, 1, push eax ; VA=00685C54
c3_at 0x4c38, 5, call near 0x705944 ; VA=00685C55
c3_at 0x4c3d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685C5A
c3_at 0x4c40, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685C5D
c3_at 0x4c43, 1, pop edx ; VA=00685C60
c3_at 0x4c44, 1, pop ecx ; VA=00685C61
c3_at 0x4c45, 5, call near 0x733590 ; VA=00685C62
c3_at 0x4c4a, 1, pop ebp ; VA=00685C67
c3_at 0x4c4b, 3, ret 4 ; VA=00685C68
opaque 0x4c4e, 0x28506b, 0x1
c3_at 0x4c4f, 1, push ebp ; VA=00685C6C
c3_at 0x4c50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685C6D
c3_at 0x4c52, 1, push ecx ; VA=00685C6F
c3_at 0x4c53, 1, push ebx ; VA=00685C70
c3_at 0x4c54, 1, push esi ; VA=00685C71
c3_at 0x4c55, 1, push edi ; VA=00685C72
c3_at 0x4c56, 3, mov edi, dword [byte ebp + 0xc] ; VA=00685C73
c3_at 0x4c59, 3, mov esi, dword [byte ebp + 8] ; VA=00685C76
c3_at 0x4c5c, 5, call near 0x705944 ; VA=00685C79
c3_at 0x4c61, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685C7E
c3_at 0x4c63, 5, call near 0x7060d8 ; VA=00685C80
c3_at 0x4c68, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685C85
c3_at 0x4c6a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00685C87
c3_at 0x4c6c, 2, je short 0x685cb0 ; VA=00685C89
c3_at 0x4c6e, 3, mov esi, dword [byte ebx + 0x18] ; VA=00685C8B
c3_at 0x4c71, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00685C8E
c3_at 0x4c73, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00685C90
c3_at 0x4c75, 5, call near 0x863c3c ; VA=00685C92
c3_at 0x4c7a, 1, push eax ; VA=00685C97
c3_at 0x4c7b, 5, call near 0x705944 ; VA=00685C98
c3_at 0x4c80, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685C9D
c3_at 0x4c83, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685CA0
c3_at 0x4c86, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685CA3
c3_at 0x4c88, 1, pop ecx ; VA=00685CA5
c3_at 0x4c89, 5, call near 0x733590 ; VA=00685CA6
c3_at 0x4c8e, 3, mov byte [byte ebp - 1], al ; VA=00685CAB
c3_at 0x4c91, 2, jmp short 0x685d27 ; VA=00685CAE
c3_at 0x4c93, 5, call near 0x705944 ; VA=00685CB0
c3_at 0x4c98, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685CB5
c3_at 0x4c9a, 5, call near 0x706090 ; VA=00685CB7
c3_at 0x4c9f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685CBC
c3_at 0x4ca1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00685CBE
c3_at 0x4ca3, 2, je short 0x685cef ; VA=00685CC0
c3_at 0x4ca5, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00685CC2
c3_at 0x4ca7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00685CC4
c3_at 0x4ca9, 5, call near 0x7c32ec ; VA=00685CC6
c3_at 0x4cae, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00685CCB
c3_at 0x4cb0, 5, call near 0x863c3c ; VA=00685CCD
c3_at 0x4cb5, 1, push eax ; VA=00685CD2
c3_at 0x4cb6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00685CD3
c3_at 0x4cb8, 5, call near 0x7c32ec ; VA=00685CD5
c3_at 0x4cbd, 1, push eax ; VA=00685CDA
c3_at 0x4cbe, 5, call near 0x705944 ; VA=00685CDB
c3_at 0x4cc3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685CE0
c3_at 0x4cc6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685CE3
c3_at 0x4cc9, 1, pop edx ; VA=00685CE6
c3_at 0x4cca, 1, pop ecx ; VA=00685CE7
c3_at 0x4ccb, 5, call near 0x733590 ; VA=00685CE8
c3_at 0x4cd0, 2, jmp short 0x685d27 ; VA=00685CED
c3_at 0x4cd2, 5, call near 0x705944 ; VA=00685CEF
c3_at 0x4cd7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685CF4
c3_at 0x4cd9, 5, call near 0x706180 ; VA=00685CF6
c3_at 0x4cde, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685CFB
c3_at 0x4ce0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00685CFD
c3_at 0x4ce2, 2, je short 0x685d23 ; VA=00685CFF
c3_at 0x4ce4, 3, mov esi, dword [byte ebx + 0x24] ; VA=00685D01
c3_at 0x4ce7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00685D04
c3_at 0x4ce9, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00685D06
c3_at 0x4ceb, 5, call near 0x863c3c ; VA=00685D08
c3_at 0x4cf0, 1, push eax ; VA=00685D0D
c3_at 0x4cf1, 5, call near 0x705944 ; VA=00685D0E
c3_at 0x4cf6, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685D13
c3_at 0x4cf9, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685D16
c3_at 0x4cfc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00685D19
c3_at 0x4cfe, 1, pop ecx ; VA=00685D1B
c3_at 0x4cff, 5, call near 0x733590 ; VA=00685D1C
c3_at 0x4d04, 2, jmp short 0x685d27 ; VA=00685D21
c3_at 0x4d06, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=00685D23
c3_at 0x4d0a, 3, mov al, byte [byte ebp - 1] ; VA=00685D27
c3_at 0x4d0d, 1, pop edi ; VA=00685D2A
c3_at 0x4d0e, 1, pop esi ; VA=00685D2B
c3_at 0x4d0f, 1, pop ebx ; VA=00685D2C
c3_at 0x4d10, 1, pop ecx ; VA=00685D2D
c3_at 0x4d11, 1, pop ebp ; VA=00685D2E
c3_at 0x4d12, 3, ret 8 ; VA=00685D2F
opaque 0x4d15, 0x285132, 0x2
c3_at 0x4d17, 1, push ebp ; VA=00685D34
c3_at 0x4d18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685D35
c3_at 0x4d1a, 1, push ebx ; VA=00685D37
c3_at 0x4d1b, 5, call near 0x705944 ; VA=00685D38
c3_at 0x4d20, 3, mov edx, dword [byte ebp + 8] ; VA=00685D3D
c3_at 0x4d23, 5, call near 0x706000 ; VA=00685D40
c3_at 0x4d28, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00685D45
c3_at 0x4d2a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00685D47
c3_at 0x4d2c, 2, je short 0x685d6b ; VA=00685D49
c3_at 0x4d2e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00685D4B
c3_at 0x4d31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00685D4E
c3_at 0x4d33, 5, call near 0x863c3c ; VA=00685D50
c3_at 0x4d38, 1, push eax ; VA=00685D55
c3_at 0x4d39, 5, call near 0x705944 ; VA=00685D56
c3_at 0x4d3e, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685D5B
c3_at 0x4d41, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685D5E
c3_at 0x4d44, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00685D61
c3_at 0x4d46, 1, pop ecx ; VA=00685D63
c3_at 0x4d47, 5, call near 0x733590 ; VA=00685D64
c3_at 0x4d4c, 2, jmp short 0x685d6d ; VA=00685D69
c3_at 0x4d4e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685D6B
c3_at 0x4d50, 1, pop ebx ; VA=00685D6D
c3_at 0x4d51, 1, pop ebp ; VA=00685D6E
c3_at 0x4d52, 3, ret 8 ; VA=00685D6F
opaque 0x4d55, 0x285172, 0x2
c3_at 0x4d57, 1, push ebp ; VA=00685D74
c3_at 0x4d58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685D75
c3_at 0x4d5a, 5, call near 0x705944 ; VA=00685D77
c3_at 0x4d5f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685D7C
c3_at 0x4d62, 5, call near 0x710248 ; VA=00685D7F
c3_at 0x4d67, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00685D84
c3_at 0x4d6d, 3, mov edx, dword [byte ebp + 8] ; VA=00685D8A
c3_at 0x4d70, 5, call near 0x863c3c ; VA=00685D8D
c3_at 0x4d75, 1, push eax ; VA=00685D92
c3_at 0x4d76, 5, call near 0x705944 ; VA=00685D93
c3_at 0x4d7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685D98
c3_at 0x4d7e, 5, call near 0x710248 ; VA=00685D9B
c3_at 0x4d83, 6, mov eax, dword [dword eax + 0x2c0] ; VA=00685DA0
c3_at 0x4d89, 1, push eax ; VA=00685DA6
c3_at 0x4d8a, 5, call near 0x705944 ; VA=00685DA7
c3_at 0x4d8f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685DAC
c3_at 0x4d92, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685DAF
c3_at 0x4d95, 1, pop edx ; VA=00685DB2
c3_at 0x4d96, 1, pop ecx ; VA=00685DB3
c3_at 0x4d97, 5, call near 0x733590 ; VA=00685DB4
c3_at 0x4d9c, 1, pop ebp ; VA=00685DB9
c3_at 0x4d9d, 3, ret 4 ; VA=00685DBA
opaque 0x4da0, 0x2851bd, 0x3
c3_at 0x4da3, 1, push ebp ; VA=00685DC0
c3_at 0x4da4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685DC1
c3_at 0x4da6, 5, call near 0x705944 ; VA=00685DC3
c3_at 0x4dab, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685DC8
c3_at 0x4dae, 3, mov eax, dword [byte eax + 0x5c] ; VA=00685DCB
c3_at 0x4db1, 3, mov eax, dword [byte eax + 0x58] ; VA=00685DCE
c3_at 0x4db4, 3, mov edx, dword [byte ebp + 8] ; VA=00685DD1
c3_at 0x4db7, 5, call near 0x863c3c ; VA=00685DD4
c3_at 0x4dbc, 1, push eax ; VA=00685DD9
c3_at 0x4dbd, 5, call near 0x705944 ; VA=00685DDA
c3_at 0x4dc2, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685DDF
c3_at 0x4dc5, 3, mov eax, dword [byte eax + 0x5c] ; VA=00685DE2
c3_at 0x4dc8, 3, mov eax, dword [byte eax + 0x58] ; VA=00685DE5
c3_at 0x4dcb, 1, push eax ; VA=00685DE8
c3_at 0x4dcc, 5, call near 0x705944 ; VA=00685DE9
c3_at 0x4dd1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685DEE
c3_at 0x4dd4, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685DF1
c3_at 0x4dd7, 1, pop edx ; VA=00685DF4
c3_at 0x4dd8, 1, pop ecx ; VA=00685DF5
c3_at 0x4dd9, 5, call near 0x733590 ; VA=00685DF6
c3_at 0x4dde, 1, pop ebp ; VA=00685DFB
c3_at 0x4ddf, 3, ret 4 ; VA=00685DFC
opaque 0x4de2, 0x2851ff, 0x1
c3_at 0x4de3, 5, call near 0x705944 ; VA=00685E00
c3_at 0x4de8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E05
c3_at 0x4deb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E08
c3_at 0x4dee, 5, call near 0x7337dc ; VA=00685E0B
c3_at 0x4df3, 1, ret ; VA=00685E10
opaque 0x4df4, 0x285211, 0x3
c3_at 0x4df7, 5, call near 0x705944 ; VA=00685E14
c3_at 0x4dfc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E19
c3_at 0x4dff, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E1C
c3_at 0x4e02, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685E1F
c3_at 0x4e09, 2, je short 0x685e3f ; VA=00685E26
c3_at 0x4e0b, 5, call near 0x705944 ; VA=00685E28
c3_at 0x4e10, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E2D
c3_at 0x4e13, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E30
c3_at 0x4e16, 6, mov eax, dword [dword eax + 0x118] ; VA=00685E33
c3_at 0x4e1c, 5, call near 0x5b4568 ; VA=00685E39
c3_at 0x4e21, 1, ret ; VA=00685E3E
c3_at 0x4e22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685E3F
c3_at 0x4e24, 1, ret ; VA=00685E41
opaque 0x4e25, 0x285242, 0x2
c3_at 0x4e27, 1, push ebp ; VA=00685E44
c3_at 0x4e28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685E45
c3_at 0x4e2a, 5, call near 0x705944 ; VA=00685E47
c3_at 0x4e2f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E4C
c3_at 0x4e32, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E4F
c3_at 0x4e35, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685E52
c3_at 0x4e3c, 2, je short 0x685e76 ; VA=00685E59
c3_at 0x4e3e, 5, call near 0x705944 ; VA=00685E5B
c3_at 0x4e43, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E60
c3_at 0x4e46, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E63
c3_at 0x4e49, 6, mov eax, dword [dword eax + 0x118] ; VA=00685E66
c3_at 0x4e4f, 3, mov dl, byte [byte ebp + 8] ; VA=00685E6C
c3_at 0x4e52, 5, call near 0x5b4874 ; VA=00685E6F
c3_at 0x4e57, 2, jmp short 0x685e78 ; VA=00685E74
c3_at 0x4e59, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685E76
c3_at 0x4e5b, 1, pop ebp ; VA=00685E78
c3_at 0x4e5c, 3, ret 4 ; VA=00685E79
c3_at 0x4e5f, 5, call near 0x705944 ; VA=00685E7C
c3_at 0x4e64, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E81
c3_at 0x4e67, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E84
c3_at 0x4e6a, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685E87
c3_at 0x4e71, 2, je short 0x685ea7 ; VA=00685E8E
c3_at 0x4e73, 5, call near 0x705944 ; VA=00685E90
c3_at 0x4e78, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685E95
c3_at 0x4e7b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685E98
c3_at 0x4e7e, 6, mov eax, dword [dword eax + 0x118] ; VA=00685E9B
c3_at 0x4e84, 5, call near 0x5b4574 ; VA=00685EA1
c3_at 0x4e89, 1, ret ; VA=00685EA6
c3_at 0x4e8a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685EA7
c3_at 0x4e8c, 1, ret ; VA=00685EA9
opaque 0x4e8d, 0x2852aa, 0x2
c3_at 0x4e8f, 1, push ebp ; VA=00685EAC
c3_at 0x4e90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685EAD
c3_at 0x4e92, 5, call near 0x705944 ; VA=00685EAF
c3_at 0x4e97, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685EB4
c3_at 0x4e9a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685EB7
c3_at 0x4e9d, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685EBA
c3_at 0x4ea4, 2, je short 0x685ede ; VA=00685EC1
c3_at 0x4ea6, 5, call near 0x705944 ; VA=00685EC3
c3_at 0x4eab, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685EC8
c3_at 0x4eae, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685ECB
c3_at 0x4eb1, 6, mov eax, dword [dword eax + 0x118] ; VA=00685ECE
c3_at 0x4eb7, 3, mov edx, dword [byte ebp + 8] ; VA=00685ED4
c3_at 0x4eba, 5, call near 0x5b47b0 ; VA=00685ED7
c3_at 0x4ebf, 2, jmp short 0x685ee0 ; VA=00685EDC
c3_at 0x4ec1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685EDE
c3_at 0x4ec3, 1, pop ebp ; VA=00685EE0
c3_at 0x4ec4, 3, ret 4 ; VA=00685EE1
c3_at 0x4ec7, 1, push ebp ; VA=00685EE4
c3_at 0x4ec8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685EE5
c3_at 0x4eca, 5, call near 0x705944 ; VA=00685EE7
c3_at 0x4ecf, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685EEC
c3_at 0x4ed2, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685EEF
c3_at 0x4ed5, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685EF2
c3_at 0x4edc, 2, je short 0x685f16 ; VA=00685EF9
c3_at 0x4ede, 5, call near 0x705944 ; VA=00685EFB
c3_at 0x4ee3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685F00
c3_at 0x4ee6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685F03
c3_at 0x4ee9, 6, mov eax, dword [dword eax + 0x118] ; VA=00685F06
c3_at 0x4eef, 3, mov edx, dword [byte ebp + 8] ; VA=00685F0C
c3_at 0x4ef2, 5, call near 0x5b47f4 ; VA=00685F0F
c3_at 0x4ef7, 2, jmp short 0x685f18 ; VA=00685F14
c3_at 0x4ef9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685F16
c3_at 0x4efb, 1, pop ebp ; VA=00685F18
c3_at 0x4efc, 3, ret 4 ; VA=00685F19
c3_at 0x4eff, 1, push ebp ; VA=00685F1C
c3_at 0x4f00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685F1D
c3_at 0x4f02, 5, call near 0x705944 ; VA=00685F1F
c3_at 0x4f07, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685F24
c3_at 0x4f0a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685F27
c3_at 0x4f0d, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685F2A
c3_at 0x4f14, 2, je short 0x685f4e ; VA=00685F31
c3_at 0x4f16, 5, call near 0x705944 ; VA=00685F33
c3_at 0x4f1b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685F38
c3_at 0x4f1e, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685F3B
c3_at 0x4f21, 6, mov eax, dword [dword eax + 0x118] ; VA=00685F3E
c3_at 0x4f27, 3, mov edx, dword [byte ebp + 8] ; VA=00685F44
c3_at 0x4f2a, 5, call near 0x5b4774 ; VA=00685F47
c3_at 0x4f2f, 2, jmp short 0x685f50 ; VA=00685F4C
c3_at 0x4f31, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685F4E
c3_at 0x4f33, 1, pop ebp ; VA=00685F50
c3_at 0x4f34, 3, ret 4 ; VA=00685F51
c3_at 0x4f37, 1, push ebp ; VA=00685F54
c3_at 0x4f38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685F55
c3_at 0x4f3a, 5, call near 0x705944 ; VA=00685F57
c3_at 0x4f3f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685F5C
c3_at 0x4f42, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685F5F
c3_at 0x4f45, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685F62
c3_at 0x4f4c, 2, je short 0x685f86 ; VA=00685F69
c3_at 0x4f4e, 5, call near 0x705944 ; VA=00685F6B
c3_at 0x4f53, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685F70
c3_at 0x4f56, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685F73
c3_at 0x4f59, 6, mov eax, dword [dword eax + 0x118] ; VA=00685F76
c3_at 0x4f5f, 3, mov edx, dword [byte ebp + 8] ; VA=00685F7C
c3_at 0x4f62, 5, call near 0x5b4788 ; VA=00685F7F
c3_at 0x4f67, 2, jmp short 0x685f88 ; VA=00685F84
c3_at 0x4f69, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685F86
c3_at 0x4f6b, 1, pop ebp ; VA=00685F88
c3_at 0x4f6c, 3, ret 4 ; VA=00685F89
c3_at 0x4f6f, 1, push ebp ; VA=00685F8C
c3_at 0x4f70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685F8D
c3_at 0x4f72, 5, call near 0x705944 ; VA=00685F8F
c3_at 0x4f77, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685F94
c3_at 0x4f7a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685F97
c3_at 0x4f7d, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685F9A
c3_at 0x4f84, 2, je short 0x685fbf ; VA=00685FA1
c3_at 0x4f86, 5, call near 0x705944 ; VA=00685FA3
c3_at 0x4f8b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685FA8
c3_at 0x4f8e, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685FAB
c3_at 0x4f91, 6, mov eax, dword [dword eax + 0x118] ; VA=00685FAE
c3_at 0x4f97, 4, mov dx, word [byte ebp + 8] ; VA=00685FB4
c3_at 0x4f9b, 5, call near 0x5b479c ; VA=00685FB8
c3_at 0x4fa0, 2, jmp short 0x685fc1 ; VA=00685FBD
c3_at 0x4fa2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685FBF
c3_at 0x4fa4, 1, pop ebp ; VA=00685FC1
c3_at 0x4fa5, 3, ret 4 ; VA=00685FC2
opaque 0x4fa8, 0x2853c5, 0x3
c3_at 0x4fab, 1, push ebp ; VA=00685FC8
c3_at 0x4fac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00685FC9
c3_at 0x4fae, 5, call near 0x705944 ; VA=00685FCB
c3_at 0x4fb3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685FD0
c3_at 0x4fb6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685FD3
c3_at 0x4fb9, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00685FD6
c3_at 0x4fc0, 2, je short 0x685ffb ; VA=00685FDD
c3_at 0x4fc2, 5, call near 0x705944 ; VA=00685FDF
c3_at 0x4fc7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00685FE4
c3_at 0x4fca, 3, mov eax, dword [byte eax + 0x6c] ; VA=00685FE7
c3_at 0x4fcd, 6, mov eax, dword [dword eax + 0x118] ; VA=00685FEA
c3_at 0x4fd3, 4, mov dx, word [byte ebp + 8] ; VA=00685FF0
c3_at 0x4fd7, 5, call near 0x5b4860 ; VA=00685FF4
c3_at 0x4fdc, 2, jmp short 0x685ffd ; VA=00685FF9
c3_at 0x4fde, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00685FFB
c3_at 0x4fe0, 1, pop ebp ; VA=00685FFD
c3_at 0x4fe1, 3, ret 4 ; VA=00685FFE
opaque 0x4fe4, 0x285401, 0x3
c3_at 0x4fe7, 1, push ebp ; VA=00686004
c3_at 0x4fe8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686005
c3_at 0x4fea, 5, call near 0x705944 ; VA=00686007
c3_at 0x4fef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068600C
c3_at 0x4ff2, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068600F
c3_at 0x4ff5, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00686012
c3_at 0x4ffc, 2, je short 0x686036 ; VA=00686019
c3_at 0x4ffe, 5, call near 0x705944 ; VA=0068601B
c3_at 0x5003, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686020
c3_at 0x5006, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686023
c3_at 0x5009, 6, mov eax, dword [dword eax + 0x118] ; VA=00686026
c3_at 0x500f, 3, mov dl, byte [byte ebp + 8] ; VA=0068602C
c3_at 0x5012, 5, call near 0x5b4838 ; VA=0068602F
c3_at 0x5017, 2, jmp short 0x686038 ; VA=00686034
c3_at 0x5019, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686036
c3_at 0x501b, 1, pop ebp ; VA=00686038
c3_at 0x501c, 3, ret 4 ; VA=00686039
c3_at 0x501f, 1, push ebp ; VA=0068603C
c3_at 0x5020, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068603D
c3_at 0x5022, 5, call near 0x705944 ; VA=0068603F
c3_at 0x5027, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686044
c3_at 0x502a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686047
c3_at 0x502d, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=0068604A
c3_at 0x5034, 2, je short 0x68606e ; VA=00686051
c3_at 0x5036, 5, call near 0x705944 ; VA=00686053
c3_at 0x503b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686058
c3_at 0x503e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068605B
c3_at 0x5041, 6, mov eax, dword [dword eax + 0x118] ; VA=0068605E
c3_at 0x5047, 3, mov dl, byte [byte ebp + 8] ; VA=00686064
c3_at 0x504a, 5, call near 0x5b4760 ; VA=00686067
c3_at 0x504f, 2, jmp short 0x686070 ; VA=0068606C
c3_at 0x5051, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068606E
c3_at 0x5053, 1, pop ebp ; VA=00686070
c3_at 0x5054, 3, ret 4 ; VA=00686071
c3_at 0x5057, 1, push ebp ; VA=00686074
c3_at 0x5058, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686075
c3_at 0x505a, 5, call near 0x705944 ; VA=00686077
c3_at 0x505f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068607C
c3_at 0x5062, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068607F
c3_at 0x5065, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=00686082
c3_at 0x506c, 2, je short 0x6860a6 ; VA=00686089
c3_at 0x506e, 3, push dword [byte ebp + 8] ; VA=0068608B
c3_at 0x5071, 5, call near 0x705944 ; VA=0068608E
c3_at 0x5076, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686093
c3_at 0x5079, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686096
c3_at 0x507c, 6, mov eax, dword [dword eax + 0x118] ; VA=00686099
c3_at 0x5082, 5, call near 0x5b468c ; VA=0068609F
c3_at 0x5087, 2, jmp short 0x6860a8 ; VA=006860A4
c3_at 0x5089, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006860A6
c3_at 0x508b, 1, pop ebp ; VA=006860A8
c3_at 0x508c, 3, ret 4 ; VA=006860A9
c3_at 0x508f, 1, push ebp ; VA=006860AC
c3_at 0x5090, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006860AD
c3_at 0x5092, 5, call near 0x705944 ; VA=006860AF
c3_at 0x5097, 3, mov eax, dword [byte eax + 0x4c] ; VA=006860B4
c3_at 0x509a, 3, mov eax, dword [byte eax + 0x6c] ; VA=006860B7
c3_at 0x509d, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=006860BA
c3_at 0x50a4, 2, je short 0x6860e4 ; VA=006860C1
c3_at 0x50a6, 3, push dword [byte ebp + 8] ; VA=006860C3
c3_at 0x50a9, 3, push dword [byte ebp + 0xc] ; VA=006860C6
c3_at 0x50ac, 3, push dword [byte ebp + 0x10] ; VA=006860C9
c3_at 0x50af, 5, call near 0x705944 ; VA=006860CC
c3_at 0x50b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006860D1
c3_at 0x50b7, 3, mov eax, dword [byte eax + 0x6c] ; VA=006860D4
c3_at 0x50ba, 6, mov eax, dword [dword eax + 0x118] ; VA=006860D7
c3_at 0x50c0, 5, call near 0x5b46e0 ; VA=006860DD
c3_at 0x50c5, 2, jmp short 0x6860e6 ; VA=006860E2
c3_at 0x50c7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006860E4
c3_at 0x50c9, 1, pop ebp ; VA=006860E6
c3_at 0x50ca, 3, ret 0xc ; VA=006860E7
opaque 0x50cd, 0x2854ea, 0x2
c3_at 0x50cf, 1, push ebp ; VA=006860EC
c3_at 0x50d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006860ED
c3_at 0x50d2, 5, call near 0x705944 ; VA=006860EF
c3_at 0x50d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006860F4
c3_at 0x50da, 3, mov eax, dword [byte eax + 0x6c] ; VA=006860F7
c3_at 0x50dd, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=006860FA
c3_at 0x50e4, 2, je short 0x686121 ; VA=00686101
c3_at 0x50e6, 5, call near 0x705944 ; VA=00686103
c3_at 0x50eb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686108
c3_at 0x50ee, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068610B
c3_at 0x50f1, 6, mov eax, dword [dword eax + 0x118] ; VA=0068610E
c3_at 0x50f7, 3, mov edx, dword [byte ebp + 8] ; VA=00686114
c3_at 0x50fa, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686117
c3_at 0x50fd, 5, call near 0x5b4620 ; VA=0068611A
c3_at 0x5102, 2, jmp short 0x686123 ; VA=0068611F
c3_at 0x5104, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686121
c3_at 0x5106, 1, pop ebp ; VA=00686123
c3_at 0x5107, 3, ret 8 ; VA=00686124
opaque 0x510a, 0x285527, 0x1
c3_at 0x510b, 5, call near 0x705944 ; VA=00686128
c3_at 0x5110, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068612D
c3_at 0x5113, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686130
c3_at 0x5116, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=00686133
c3_at 0x511d, 2, je short 0x686153 ; VA=0068613A
c3_at 0x511f, 5, call near 0x705944 ; VA=0068613C
c3_at 0x5124, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686141
c3_at 0x5127, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686144
c3_at 0x512a, 6, mov eax, dword [dword eax + 0x128] ; VA=00686147
c3_at 0x5130, 5, call near 0x5b3e6c ; VA=0068614D
c3_at 0x5135, 1, ret ; VA=00686152
c3_at 0x5136, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686153
c3_at 0x5138, 1, ret ; VA=00686155
opaque 0x5139, 0x285556, 0x2
c3_at 0x513b, 5, call near 0x705944 ; VA=00686158
c3_at 0x5140, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068615D
c3_at 0x5143, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686160
c3_at 0x5146, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=00686163
c3_at 0x514d, 2, je short 0x686183 ; VA=0068616A
c3_at 0x514f, 5, call near 0x705944 ; VA=0068616C
c3_at 0x5154, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686171
c3_at 0x5157, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686174
c3_at 0x515a, 6, mov eax, dword [dword eax + 0x128] ; VA=00686177
c3_at 0x5160, 5, call near 0x5b40e4 ; VA=0068617D
c3_at 0x5165, 1, ret ; VA=00686182
c3_at 0x5166, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686183
c3_at 0x5168, 1, ret ; VA=00686185
opaque 0x5169, 0x285586, 0x2
c3_at 0x516b, 5, call near 0x705944 ; VA=00686188
c3_at 0x5170, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068618D
c3_at 0x5173, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686190
c3_at 0x5176, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=00686193
c3_at 0x517d, 2, je short 0x6861b3 ; VA=0068619A
c3_at 0x517f, 5, call near 0x705944 ; VA=0068619C
c3_at 0x5184, 3, mov eax, dword [byte eax + 0x4c] ; VA=006861A1
c3_at 0x5187, 3, mov eax, dword [byte eax + 0x6c] ; VA=006861A4
c3_at 0x518a, 6, mov eax, dword [dword eax + 0x128] ; VA=006861A7
c3_at 0x5190, 5, call near 0x5b3e78 ; VA=006861AD
c3_at 0x5195, 1, ret ; VA=006861B2
c3_at 0x5196, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006861B3
c3_at 0x5198, 1, ret ; VA=006861B5
opaque 0x5199, 0x2855b6, 0x2
c3_at 0x519b, 1, push ebp ; VA=006861B8
c3_at 0x519c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006861B9
c3_at 0x519e, 1, push ebx ; VA=006861BB
c3_at 0x519f, 3, mov ebx, dword [byte ebp + 8] ; VA=006861BC
c3_at 0x51a2, 5, call near 0x705944 ; VA=006861BF
c3_at 0x51a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006861C4
c3_at 0x51aa, 3, mov eax, dword [byte eax + 0x6c] ; VA=006861C7
c3_at 0x51ad, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=006861CA
c3_at 0x51b4, 2, je short 0x6861ed ; VA=006861D1
c3_at 0x51b6, 5, call near 0x705944 ; VA=006861D3
c3_at 0x51bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=006861D8
c3_at 0x51be, 3, mov eax, dword [byte eax + 0x6c] ; VA=006861DB
c3_at 0x51c1, 6, mov eax, dword [dword eax + 0x128] ; VA=006861DE
c3_at 0x51c7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006861E4
c3_at 0x51c9, 5, call near 0x5b4194 ; VA=006861E6
c3_at 0x51ce, 2, jmp short 0x6861f4 ; VA=006861EB
c3_at 0x51d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006861ED
c3_at 0x51d2, 5, call near 0x405400 ; VA=006861EF
c3_at 0x51d7, 1, pop ebx ; VA=006861F4
c3_at 0x51d8, 1, pop ebp ; VA=006861F5
c3_at 0x51d9, 3, ret 4 ; VA=006861F6
opaque 0x51dc, 0x2855f9, 0x3
c3_at 0x51df, 1, push ebp ; VA=006861FC
c3_at 0x51e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006861FD
c3_at 0x51e2, 1, push ebx ; VA=006861FF
c3_at 0x51e3, 3, mov ebx, dword [byte ebp + 8] ; VA=00686200
c3_at 0x51e6, 5, call near 0x705944 ; VA=00686203
c3_at 0x51eb, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686208
c3_at 0x51ee, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068620B
c3_at 0x51f1, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068620E
c3_at 0x51f8, 2, je short 0x686231 ; VA=00686215
c3_at 0x51fa, 5, call near 0x705944 ; VA=00686217
c3_at 0x51ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068621C
c3_at 0x5202, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068621F
c3_at 0x5205, 6, mov eax, dword [dword eax + 0x128] ; VA=00686222
c3_at 0x520b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00686228
c3_at 0x520d, 5, call near 0x5b419c ; VA=0068622A
c3_at 0x5212, 2, jmp short 0x686238 ; VA=0068622F
c3_at 0x5214, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686231
c3_at 0x5216, 5, call near 0x405400 ; VA=00686233
c3_at 0x521b, 1, pop ebx ; VA=00686238
c3_at 0x521c, 1, pop ebp ; VA=00686239
c3_at 0x521d, 3, ret 4 ; VA=0068623A
opaque 0x5220, 0x28563d, 0x3
c3_at 0x5223, 5, call near 0x705944 ; VA=00686240
c3_at 0x5228, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686245
c3_at 0x522b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686248
c3_at 0x522e, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068624B
c3_at 0x5235, 2, je short 0x68626b ; VA=00686252
c3_at 0x5237, 5, call near 0x705944 ; VA=00686254
c3_at 0x523c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686259
c3_at 0x523f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068625C
c3_at 0x5242, 6, mov eax, dword [dword eax + 0x128] ; VA=0068625F
c3_at 0x5248, 5, call near 0x5b415c ; VA=00686265
c3_at 0x524d, 1, ret ; VA=0068626A
c3_at 0x524e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068626B
c3_at 0x5250, 1, ret ; VA=0068626D
opaque 0x5251, 0x28566e, 0x2
c3_at 0x5253, 5, call near 0x705944 ; VA=00686270
c3_at 0x5258, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686275
c3_at 0x525b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686278
c3_at 0x525e, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068627B
c3_at 0x5265, 2, je short 0x68629b ; VA=00686282
c3_at 0x5267, 5, call near 0x705944 ; VA=00686284
c3_at 0x526c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686289
c3_at 0x526f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068628C
c3_at 0x5272, 6, mov eax, dword [dword eax + 0x128] ; VA=0068628F
c3_at 0x5278, 5, call near 0x5b4170 ; VA=00686295
c3_at 0x527d, 1, ret ; VA=0068629A
c3_at 0x527e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068629B
c3_at 0x5280, 1, ret ; VA=0068629D
opaque 0x5281, 0x28569e, 0x2
c3_at 0x5283, 5, call near 0x705944 ; VA=006862A0
c3_at 0x5288, 3, mov eax, dword [byte eax + 0x4c] ; VA=006862A5
c3_at 0x528b, 3, mov eax, dword [byte eax + 0x6c] ; VA=006862A8
c3_at 0x528e, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=006862AB
c3_at 0x5295, 2, je short 0x6862cb ; VA=006862B2
c3_at 0x5297, 5, call near 0x705944 ; VA=006862B4
c3_at 0x529c, 3, mov eax, dword [byte eax + 0x4c] ; VA=006862B9
c3_at 0x529f, 3, mov eax, dword [byte eax + 0x6c] ; VA=006862BC
c3_at 0x52a2, 6, mov eax, dword [dword eax + 0x128] ; VA=006862BF
c3_at 0x52a8, 5, call near 0x5b4180 ; VA=006862C5
c3_at 0x52ad, 1, ret ; VA=006862CA
c3_at 0x52ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006862CB
c3_at 0x52b0, 1, ret ; VA=006862CD
opaque 0x52b1, 0x2856ce, 0x2
c3_at 0x52b3, 5, call near 0x705944 ; VA=006862D0
c3_at 0x52b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006862D5
c3_at 0x52bb, 3, mov eax, dword [byte eax + 0x6c] ; VA=006862D8
c3_at 0x52be, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=006862DB
c3_at 0x52c5, 2, je short 0x6862fb ; VA=006862E2
c3_at 0x52c7, 5, call near 0x705944 ; VA=006862E4
c3_at 0x52cc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006862E9
c3_at 0x52cf, 3, mov eax, dword [byte eax + 0x6c] ; VA=006862EC
c3_at 0x52d2, 6, mov eax, dword [dword eax + 0x128] ; VA=006862EF
c3_at 0x52d8, 5, call near 0x5b41a4 ; VA=006862F5
c3_at 0x52dd, 1, ret ; VA=006862FA
c3_at 0x52de, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006862FB
c3_at 0x52e0, 1, ret ; VA=006862FD
opaque 0x52e1, 0x2856fe, 0x2
c3_at 0x52e3, 5, call near 0x705944 ; VA=00686300
c3_at 0x52e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686305
c3_at 0x52eb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686308
c3_at 0x52ee, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068630B
c3_at 0x52f5, 2, je short 0x68632b ; VA=00686312
c3_at 0x52f7, 5, call near 0x705944 ; VA=00686314
c3_at 0x52fc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686319
c3_at 0x52ff, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068631C
c3_at 0x5302, 6, mov eax, dword [dword eax + 0x128] ; VA=0068631F
c3_at 0x5308, 5, call near 0x5b40bc ; VA=00686325
c3_at 0x530d, 1, ret ; VA=0068632A
c3_at 0x530e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068632B
c3_at 0x5310, 1, ret ; VA=0068632D
opaque 0x5311, 0x28572e, 0x2
c3_at 0x5313, 5, call near 0x705944 ; VA=00686330
c3_at 0x5318, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686335
c3_at 0x531b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686338
c3_at 0x531e, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068633B
c3_at 0x5325, 2, je short 0x68635b ; VA=00686342
c3_at 0x5327, 5, call near 0x705944 ; VA=00686344
c3_at 0x532c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686349
c3_at 0x532f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068634C
c3_at 0x5332, 6, mov eax, dword [dword eax + 0x128] ; VA=0068634F
c3_at 0x5338, 5, call near 0x5b40a8 ; VA=00686355
c3_at 0x533d, 1, ret ; VA=0068635A
c3_at 0x533e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068635B
c3_at 0x5340, 1, ret ; VA=0068635D
opaque 0x5341, 0x28575e, 0x2
c3_at 0x5343, 1, push ecx ; VA=00686360
c3_at 0x5344, 5, call near 0x705944 ; VA=00686361
c3_at 0x5349, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686366
c3_at 0x534c, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686369
c3_at 0x534f, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068636C
c3_at 0x5356, 2, je short 0x686391 ; VA=00686373
c3_at 0x5358, 5, call near 0x705944 ; VA=00686375
c3_at 0x535d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068637A
c3_at 0x5360, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068637D
c3_at 0x5363, 6, mov eax, dword [dword eax + 0x128] ; VA=00686380
c3_at 0x5369, 5, call near 0x5b4148 ; VA=00686386
c3_at 0x536e, 3, fstp dword [esp] ; VA=0068638B
c3_at 0x5371, 1, wait ; VA=0068638E
c3_at 0x5372, 2, jmp short 0x686396 ; VA=0068638F
c3_at 0x5374, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686391
c3_at 0x5376, 3, mov dword [esp], eax ; VA=00686393
c3_at 0x5379, 3, fld dword [esp] ; VA=00686396
c3_at 0x537c, 1, pop edx ; VA=00686399
c3_at 0x537d, 1, ret ; VA=0068639A
opaque 0x537e, 0x28579b, 0x1
c3_at 0x537f, 1, push ebp ; VA=0068639C
c3_at 0x5380, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068639D
c3_at 0x5382, 1, push ecx ; VA=0068639F
c3_at 0x5383, 5, call near 0x705944 ; VA=006863A0
c3_at 0x5388, 3, mov eax, dword [byte eax + 0x4c] ; VA=006863A5
c3_at 0x538b, 3, mov eax, dword [byte eax + 0x6c] ; VA=006863A8
c3_at 0x538e, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=006863AB
c3_at 0x5395, 2, je short 0x6863d6 ; VA=006863B2
c3_at 0x5397, 3, push dword [byte ebp + 8] ; VA=006863B4
c3_at 0x539a, 3, push dword [byte ebp + 0xc] ; VA=006863B7
c3_at 0x539d, 5, call near 0x705944 ; VA=006863BA
c3_at 0x53a2, 3, mov eax, dword [byte eax + 0x4c] ; VA=006863BF
c3_at 0x53a5, 3, mov eax, dword [byte eax + 0x6c] ; VA=006863C2
c3_at 0x53a8, 6, mov eax, dword [dword eax + 0x128] ; VA=006863C5
c3_at 0x53ae, 5, call near 0x5b40f4 ; VA=006863CB
c3_at 0x53b3, 3, fstp dword [byte ebp - 4] ; VA=006863D0
c3_at 0x53b6, 1, wait ; VA=006863D3
c3_at 0x53b7, 2, jmp short 0x6863db ; VA=006863D4
c3_at 0x53b9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006863D6
c3_at 0x53bb, 3, mov dword [byte ebp - 4], eax ; VA=006863D8
c3_at 0x53be, 3, fld dword [byte ebp - 4] ; VA=006863DB
c3_at 0x53c1, 1, pop ecx ; VA=006863DE
c3_at 0x53c2, 1, pop ebp ; VA=006863DF
c3_at 0x53c3, 3, ret 8 ; VA=006863E0
opaque 0x53c6, 0x2857e3, 0x1
c3_at 0x53c7, 1, push ebp ; VA=006863E4
c3_at 0x53c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006863E5
c3_at 0x53ca, 5, call near 0x705944 ; VA=006863E7
c3_at 0x53cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006863EC
c3_at 0x53d2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006863EF
c3_at 0x53d5, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=006863F2
c3_at 0x53dc, 2, je short 0x686419 ; VA=006863F9
c3_at 0x53de, 5, call near 0x705944 ; VA=006863FB
c3_at 0x53e3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686400
c3_at 0x53e6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686403
c3_at 0x53e9, 6, mov eax, dword [dword eax + 0x128] ; VA=00686406
c3_at 0x53ef, 3, mov edx, dword [byte ebp + 8] ; VA=0068640C
c3_at 0x53f2, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0068640F
c3_at 0x53f5, 5, call near 0x5b3e84 ; VA=00686412
c3_at 0x53fa, 2, jmp short 0x68641b ; VA=00686417
c3_at 0x53fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686419
c3_at 0x53fe, 1, pop ebp ; VA=0068641B
c3_at 0x53ff, 3, ret 8 ; VA=0068641C
opaque 0x5402, 0x28581f, 0x1
c3_at 0x5403, 5, call near 0x705944 ; VA=00686420
c3_at 0x5408, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686425
c3_at 0x540b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686428
c3_at 0x540e, 7, cmp dword [dword eax + 0x128], strict byte 0 ; VA=0068642B
c3_at 0x5415, 2, je short 0x68644b ; VA=00686432
c3_at 0x5417, 5, call near 0x705944 ; VA=00686434
c3_at 0x541c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686439
c3_at 0x541f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068643C
c3_at 0x5422, 6, mov eax, dword [dword eax + 0x128] ; VA=0068643F
c3_at 0x5428, 5, call near 0x5b3e30 ; VA=00686445
c3_at 0x542d, 1, ret ; VA=0068644A
c3_at 0x542e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068644B
c3_at 0x5430, 1, ret ; VA=0068644D
opaque 0x5431, 0x28584e, 0x2
c3_at 0x5433, 5, call near 0x705944 ; VA=00686450
c3_at 0x5438, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686455
c3_at 0x543b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686458
c3_at 0x543e, 7, cmp dword [dword eax + 0x118], strict byte 0 ; VA=0068645B
c3_at 0x5445, 2, je short 0x68647b ; VA=00686462
c3_at 0x5447, 5, call near 0x705944 ; VA=00686464
c3_at 0x544c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686469
c3_at 0x544f, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068646C
c3_at 0x5452, 6, mov eax, dword [dword eax + 0x118] ; VA=0068646F
c3_at 0x5458, 5, call near 0x5b3e30 ; VA=00686475
c3_at 0x545d, 1, ret ; VA=0068647A
c3_at 0x545e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068647B
c3_at 0x5460, 1, ret ; VA=0068647D
opaque 0x5461, 0x28587e, 0x2
c3_at 0x5463, 1, push ebp ; VA=00686480
c3_at 0x5464, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686481
c3_at 0x5466, 5, call near 0x705944 ; VA=00686483
c3_at 0x546b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686488
c3_at 0x546e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068648B
c3_at 0x5471, 3, mov dl, byte [byte ebp + 8] ; VA=0068648E
c3_at 0x5474, 5, call near 0x5ba098 ; VA=00686491
c3_at 0x5479, 1, pop ebp ; VA=00686496
c3_at 0x547a, 3, ret 4 ; VA=00686497
opaque 0x547d, 0x28589a, 0x2
c3_at 0x547f, 5, call near 0x705944 ; VA=0068649C
c3_at 0x5484, 3, mov eax, dword [byte eax + 0x4c] ; VA=006864A1
c3_at 0x5487, 3, mov eax, dword [byte eax + 0x6c] ; VA=006864A4
c3_at 0x548a, 6, mov al, byte [dword eax + 0xc8] ; VA=006864A7
c3_at 0x5490, 1, ret ; VA=006864AD
opaque 0x5491, 0x2858ae, 0x2
c3_at 0x5493, 1, push ebp ; VA=006864B0
c3_at 0x5494, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006864B1
c3_at 0x5496, 5, call near 0x705944 ; VA=006864B3
c3_at 0x549b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006864B8
c3_at 0x549e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006864BB
c3_at 0x54a1, 3, mov dl, byte [byte ebp + 8] ; VA=006864BE
c3_at 0x54a4, 6, mov byte [dword eax + 0xc9], dl ; VA=006864C1
c3_at 0x54aa, 1, pop ebp ; VA=006864C7
c3_at 0x54ab, 3, ret 4 ; VA=006864C8
opaque 0x54ae, 0x2858cb, 0x1
c3_at 0x54af, 5, call near 0x705944 ; VA=006864CC
c3_at 0x54b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006864D1
c3_at 0x54b7, 3, mov eax, dword [byte eax + 0x6c] ; VA=006864D4
c3_at 0x54ba, 6, mov al, byte [dword eax + 0xc9] ; VA=006864D7
c3_at 0x54c0, 1, ret ; VA=006864DD
opaque 0x54c1, 0x2858de, 0x2
c3_at 0x54c3, 5, call near 0x705944 ; VA=006864E0
c3_at 0x54c8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006864E5
c3_at 0x54cb, 3, mov eax, dword [byte eax + 0x6c] ; VA=006864E8
c3_at 0x54ce, 6, mov eax, dword [dword eax + 0xcc] ; VA=006864EB
c3_at 0x54d4, 1, ret ; VA=006864F1
opaque 0x54d5, 0x2858f2, 0x2
c3_at 0x54d7, 1, push ebp ; VA=006864F4
c3_at 0x54d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006864F5
c3_at 0x54da, 5, call near 0x705944 ; VA=006864F7
c3_at 0x54df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006864FC
c3_at 0x54e2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006864FF
c3_at 0x54e5, 3, mov edx, dword [byte ebp + 8] ; VA=00686502
c3_at 0x54e8, 6, mov dword [dword eax + 0xd0], edx ; VA=00686505
c3_at 0x54ee, 1, pop ebp ; VA=0068650B
c3_at 0x54ef, 3, ret 4 ; VA=0068650C
opaque 0x54f2, 0x28590f, 0x1
c3_at 0x54f3, 5, call near 0x705944 ; VA=00686510
c3_at 0x54f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686515
c3_at 0x54fb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686518
c3_at 0x54fe, 6, mov eax, dword [dword eax + 0xd0] ; VA=0068651B
c3_at 0x5504, 1, ret ; VA=00686521
opaque 0x5505, 0x285922, 0x2
c3_at 0x5507, 1, push ebp ; VA=00686524
c3_at 0x5508, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686525
c3_at 0x550a, 5, call near 0x705944 ; VA=00686527
c3_at 0x550f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068652C
c3_at 0x5512, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068652F
c3_at 0x5515, 3, mov edx, dword [byte ebp + 8] ; VA=00686532
c3_at 0x5518, 6, mov dword [dword eax + 0x13c], edx ; VA=00686535
c3_at 0x551e, 1, pop ebp ; VA=0068653B
c3_at 0x551f, 3, ret 4 ; VA=0068653C
opaque 0x5522, 0x28593f, 0x1
c3_at 0x5523, 5, call near 0x705944 ; VA=00686540
c3_at 0x5528, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686545
c3_at 0x552b, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686548
c3_at 0x552e, 6, mov eax, dword [dword eax + 0x13c] ; VA=0068654B
c3_at 0x5534, 1, ret ; VA=00686551
opaque 0x5535, 0x285952, 0x2
c3_at 0x5537, 1, push ebp ; VA=00686554
c3_at 0x5538, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686555
c3_at 0x553a, 5, mov eax, dword [dword 0x8fca70] ; VA=00686557
c3_at 0x553f, 3, mov edx, dword [byte ebp + 8] ; VA=0068655C
c3_at 0x5542, 2, mov dword [eax], edx ; VA=0068655F
c3_at 0x5544, 1, pop ebp ; VA=00686561
c3_at 0x5545, 3, ret 4 ; VA=00686562
opaque 0x5548, 0x285965, 0x3
c3_at 0x554b, 5, mov eax, dword [dword 0x8fca70] ; VA=00686568
c3_at 0x5550, 2, mov eax, dword [eax] ; VA=0068656D
c3_at 0x5552, 1, ret ; VA=0068656F
c3_at 0x5553, 1, push ebp ; VA=00686570
c3_at 0x5554, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686571
c3_at 0x5556, 5, call near 0x705944 ; VA=00686573
c3_at 0x555b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686578
c3_at 0x555e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068657B
c3_at 0x5561, 3, mov edx, dword [byte ebp + 8] ; VA=0068657E
c3_at 0x5564, 6, mov dword [dword eax + 0x140], edx ; VA=00686581
c3_at 0x556a, 5, call near 0x705944 ; VA=00686587
c3_at 0x556f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068658C
c3_at 0x5572, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068658F
c3_at 0x5575, 3, mov edx, dword [byte ebp + 0xc] ; VA=00686592
c3_at 0x5578, 6, mov dword [dword eax + 0x144], edx ; VA=00686595
c3_at 0x557e, 1, pop ebp ; VA=0068659B
c3_at 0x557f, 3, ret 8 ; VA=0068659C
opaque 0x5582, 0x28599f, 0x1
c3_at 0x5583, 1, push ebp ; VA=006865A0
c3_at 0x5584, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006865A1
c3_at 0x5586, 5, call near 0x705944 ; VA=006865A3
c3_at 0x558b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006865A8
c3_at 0x558e, 3, mov eax, dword [byte eax + 0x6c] ; VA=006865AB
c3_at 0x5591, 6, mov eax, dword [dword eax + 0x140] ; VA=006865AE
c3_at 0x5597, 3, mov edx, dword [byte ebp + 8] ; VA=006865B4
c3_at 0x559a, 2, mov dword [edx], eax ; VA=006865B7
c3_at 0x559c, 5, call near 0x705944 ; VA=006865B9
c3_at 0x55a1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006865BE
c3_at 0x55a4, 3, mov eax, dword [byte eax + 0x6c] ; VA=006865C1
c3_at 0x55a7, 6, mov eax, dword [dword eax + 0x144] ; VA=006865C4
c3_at 0x55ad, 3, mov edx, dword [byte ebp + 0xc] ; VA=006865CA
c3_at 0x55b0, 2, mov dword [edx], eax ; VA=006865CD
c3_at 0x55b2, 1, pop ebp ; VA=006865CF
c3_at 0x55b3, 3, ret 8 ; VA=006865D0
opaque 0x55b6, 0x2859d3, 0x1
c3_at 0x55b7, 1, push ebp ; VA=006865D4
c3_at 0x55b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006865D5
c3_at 0x55ba, 5, mov eax, dword [dword 0x8fc53c] ; VA=006865D7
c3_at 0x55bf, 3, mov edx, dword [byte ebp + 8] ; VA=006865DC
c3_at 0x55c2, 2, mov dword [eax], edx ; VA=006865DF
c3_at 0x55c4, 5, mov eax, dword [dword 0x8fc490] ; VA=006865E1
c3_at 0x55c9, 3, mov edx, dword [byte ebp + 0xc] ; VA=006865E6
c3_at 0x55cc, 2, mov dword [eax], edx ; VA=006865E9
c3_at 0x55ce, 1, pop ebp ; VA=006865EB
c3_at 0x55cf, 3, ret 8 ; VA=006865EC
opaque 0x55d2, 0x2859ef, 0x1
c3_at 0x55d3, 1, push ebp ; VA=006865F0
c3_at 0x55d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006865F1
c3_at 0x55d6, 5, mov eax, dword [dword 0x8fc53c] ; VA=006865F3
c3_at 0x55db, 2, mov eax, dword [eax] ; VA=006865F8
c3_at 0x55dd, 3, mov edx, dword [byte ebp + 8] ; VA=006865FA
c3_at 0x55e0, 2, mov dword [edx], eax ; VA=006865FD
c3_at 0x55e2, 5, mov eax, dword [dword 0x8fc490] ; VA=006865FF
c3_at 0x55e7, 2, mov eax, dword [eax] ; VA=00686604
c3_at 0x55e9, 3, mov edx, dword [byte ebp + 0xc] ; VA=00686606
c3_at 0x55ec, 2, mov dword [edx], eax ; VA=00686609
c3_at 0x55ee, 1, pop ebp ; VA=0068660B
c3_at 0x55ef, 3, ret 8 ; VA=0068660C
opaque 0x55f2, 0x285a0f, 0x1
c3_at 0x55f3, 5, call near 0x705944 ; VA=00686610
c3_at 0x55f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686615
c3_at 0x55fb, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686618
c3_at 0x55fe, 6, mov eax, dword [dword eax + 0xfc] ; VA=0068661B
c3_at 0x5604, 3, mov eax, dword [byte eax + 0xc] ; VA=00686621
c3_at 0x5607, 1, ret ; VA=00686624
opaque 0x5608, 0x285a25, 0x3
c3_at 0x560b, 5, call near 0x705944 ; VA=00686628
c3_at 0x5610, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068662D
c3_at 0x5613, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686630
c3_at 0x5616, 6, mov eax, dword [dword eax + 0x100] ; VA=00686633
c3_at 0x561c, 1, ret ; VA=00686639
opaque 0x561d, 0x285a3a, 0x2
c3_at 0x561f, 1, push ebp ; VA=0068663C
c3_at 0x5620, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068663D
c3_at 0x5622, 1, push ebx ; VA=0068663F
c3_at 0x5623, 3, mov ebx, dword [byte ebp + 8] ; VA=00686640
c3_at 0x5626, 5, call near 0x705944 ; VA=00686643
c3_at 0x562b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686648
c3_at 0x562e, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068664B
c3_at 0x5631, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068664E
c3_at 0x5633, 5, call near 0x736774 ; VA=00686650
c3_at 0x5638, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00686655
c3_at 0x563a, 2, je short 0x686672 ; VA=00686657
c3_at 0x563c, 5, call near 0x705944 ; VA=00686659
c3_at 0x5641, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068665E
c3_at 0x5644, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686661
c3_at 0x5647, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00686664
c3_at 0x5649, 5, call near 0x736774 ; VA=00686666
c3_at 0x564e, 5, call near 0x5b3e30 ; VA=0068666B
c3_at 0x5653, 2, jmp short 0x686674 ; VA=00686670
c3_at 0x5655, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686672
c3_at 0x5657, 1, pop ebx ; VA=00686674
c3_at 0x5658, 1, pop ebp ; VA=00686675
c3_at 0x5659, 3, ret 4 ; VA=00686676
opaque 0x565c, 0x285a79, 0x3
c3_at 0x565f, 5, call near 0x705944 ; VA=0068667C
c3_at 0x5664, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686681
c3_at 0x5667, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686684
c3_at 0x566a, 5, call near 0x7367a0 ; VA=00686687
c3_at 0x566f, 1, ret ; VA=0068668C
opaque 0x5670, 0x285a8d, 0x3
c3_at 0x5673, 1, push ebp ; VA=00686690
c3_at 0x5674, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686691
c3_at 0x5676, 1, push ebx ; VA=00686693
c3_at 0x5677, 1, push esi ; VA=00686694
c3_at 0x5678, 1, push edi ; VA=00686695
c3_at 0x5679, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686696
c3_at 0x567b, 1, push ebp ; VA=00686698
c3_at 0x567c, 5, push strict dword 0x6866c8 ; VA=00686699
c3_at 0x5681, 3, push dword fs:[eax] ; VA=0068669E
c3_at 0x5684, 3, mov dword fs:[eax], esp ; VA=006866A1
c3_at 0x5687, 3, mov eax, dword [byte ebp + 0x18] ; VA=006866A4
c3_at 0x568a, 1, push eax ; VA=006866A7
c3_at 0x568b, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006866A8
c3_at 0x568e, 1, push eax ; VA=006866AB
c3_at 0x568f, 3, mov eax, dword [byte ebp + 8] ; VA=006866AC
c3_at 0x5692, 1, push eax ; VA=006866AF
c3_at 0x5693, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006866B0
c3_at 0x5696, 3, mov edx, dword [byte ebp + 0x10] ; VA=006866B3
c3_at 0x5699, 3, mov eax, dword [byte ebp + 0xc] ; VA=006866B6
c3_at 0x569c, 5, call near 0x67e180 ; VA=006866B9
c3_at 0x56a1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006866BE
c3_at 0x56a3, 1, pop edx ; VA=006866C0
c3_at 0x56a4, 1, pop ecx ; VA=006866C1
c3_at 0x56a5, 1, pop ecx ; VA=006866C2
c3_at 0x56a6, 3, mov dword fs:[eax], edx ; VA=006866C3
c3_at 0x56a9, 2, jmp short 0x6866d2 ; VA=006866C6
opaque 0x56ab, 0x285ac8, 0xa
c3_at 0x56b5, 1, pop edi ; VA=006866D2
c3_at 0x56b6, 1, pop esi ; VA=006866D3
c3_at 0x56b7, 1, pop ebx ; VA=006866D4
c3_at 0x56b8, 1, pop ebp ; VA=006866D5
c3_at 0x56b9, 3, ret 0x18 ; VA=006866D6
opaque 0x56bc, 0x285ad9, 0x3
c3_at 0x56bf, 1, push ebp ; VA=006866DC
c3_at 0x56c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006866DD
c3_at 0x56c2, 3, add esp, strict byte -8 ; VA=006866DF
c3_at 0x56c5, 1, push ebx ; VA=006866E2
c3_at 0x56c6, 1, push esi ; VA=006866E3
c3_at 0x56c7, 1, push edi ; VA=006866E4
c3_at 0x56c8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006866E5
c3_at 0x56ca, 3, mov dword [byte ebp - 4], eax ; VA=006866E7
c3_at 0x56cd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006866EA
c3_at 0x56cf, 1, push ebp ; VA=006866EC
c3_at 0x56d0, 5, push strict dword 0x686794 ; VA=006866ED
c3_at 0x56d5, 3, push dword fs:[eax] ; VA=006866F2
c3_at 0x56d8, 3, mov dword fs:[eax], esp ; VA=006866F5
c3_at 0x56db, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006866F8
c3_at 0x56dd, 1, push ebp ; VA=006866FA
c3_at 0x56de, 5, push strict dword 0x686774 ; VA=006866FB
c3_at 0x56e3, 3, push dword fs:[eax] ; VA=00686700
c3_at 0x56e6, 3, mov dword fs:[eax], esp ; VA=00686703
c3_at 0x56e9, 3, mov eax, dword [byte ebp + 0x18] ; VA=00686706
c3_at 0x56ec, 1, push eax ; VA=00686709
c3_at 0x56ed, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0068670A
c3_at 0x56f0, 1, push eax ; VA=0068670D
c3_at 0x56f1, 3, lea eax, [byte ebp - 4] ; VA=0068670E
c3_at 0x56f4, 1, push eax ; VA=00686711
c3_at 0x56f5, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00686712
c3_at 0x56f8, 3, mov edx, dword [byte ebp + 0x10] ; VA=00686715
c3_at 0x56fb, 3, mov eax, dword [byte ebp + 0xc] ; VA=00686718
c3_at 0x56fe, 5, call near 0x67e180 ; VA=0068671B
c3_at 0x5703, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686720
c3_at 0x5705, 1, push ebp ; VA=00686722
c3_at 0x5706, 5, push strict dword 0x686763 ; VA=00686723
c3_at 0x570b, 3, push dword fs:[eax] ; VA=00686728
c3_at 0x570e, 3, mov dword fs:[eax], esp ; VA=0068672B
c3_at 0x5711, 3, mov ebx, dword [byte ebp + 8] ; VA=0068672E
c3_at 0x5714, 3, mov ecx, dword [byte ebp - 4] ; VA=00686731
c3_at 0x5717, 2, mov dl, strict byte 1 ; VA=00686734
c3_at 0x5719, 5, mov eax, dword [dword 0x422d78] ; VA=00686736
c3_at 0x571e, 5, call near 0x42861c ; VA=0068673B
c3_at 0x5723, 3, mov dword [byte ebp - 8], eax ; VA=00686740
c3_at 0x5726, 3, mov edx, dword [byte ebp - 8] ; VA=00686743
c3_at 0x5729, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686746
c3_at 0x572b, 5, call near 0x8983a4 ; VA=00686748
c3_at 0x5730, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068674D
c3_at 0x5732, 1, pop edx ; VA=0068674F
c3_at 0x5733, 1, pop ecx ; VA=00686750
c3_at 0x5734, 1, pop ecx ; VA=00686751
c3_at 0x5735, 3, mov dword fs:[eax], edx ; VA=00686752
c3_at 0x5738, 5, push strict dword 0x68676a ; VA=00686755
c3_at 0x573d, 3, mov eax, dword [byte ebp - 8] ; VA=0068675A
c3_at 0x5740, 5, call near 0x404574 ; VA=0068675D
c3_at 0x5745, 1, ret ; VA=00686762
opaque 0x5746, 0x285b63, 0x41
c3_at 0x5787, 1, push ebp ; VA=006867A4
c3_at 0x5788, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006867A5
c3_at 0x578a, 5, call near 0x705944 ; VA=006867A7
c3_at 0x578f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006867AC
c3_at 0x5792, 3, mov eax, dword [byte eax + 0x6c] ; VA=006867AF
c3_at 0x5795, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006867B2
c3_at 0x5798, 3, mov edx, dword [byte ebp + 8] ; VA=006867B5
c3_at 0x579b, 5, call near 0x5b65a4 ; VA=006867B8
c3_at 0x57a0, 1, pop ebp ; VA=006867BD
c3_at 0x57a1, 3, ret 8 ; VA=006867BE
opaque 0x57a4, 0x285bc1, 0x3
c3_at 0x57a7, 1, push ebp ; VA=006867C4
c3_at 0x57a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006867C5
c3_at 0x57aa, 5, call near 0x705944 ; VA=006867C7
c3_at 0x57af, 3, mov eax, dword [byte eax + 0x4c] ; VA=006867CC
c3_at 0x57b2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006867CF
c3_at 0x57b5, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006867D2
c3_at 0x57b8, 3, mov edx, dword [byte ebp + 8] ; VA=006867D5
c3_at 0x57bb, 5, call near 0x5b662c ; VA=006867D8
c3_at 0x57c0, 1, pop ebp ; VA=006867DD
c3_at 0x57c1, 3, ret 8 ; VA=006867DE
opaque 0x57c4, 0x285be1, 0x3
c3_at 0x57c7, 1, push ebp ; VA=006867E4
c3_at 0x57c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006867E5
c3_at 0x57ca, 5, call near 0x705944 ; VA=006867E7
c3_at 0x57cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006867EC
c3_at 0x57d2, 3, mov eax, dword [byte eax + 0x6c] ; VA=006867EF
c3_at 0x57d5, 3, mov edx, dword [byte ebp + 8] ; VA=006867F2
c3_at 0x57d8, 5, call near 0x5b66b4 ; VA=006867F5
c3_at 0x57dd, 1, pop ebp ; VA=006867FA
c3_at 0x57de, 3, ret 4 ; VA=006867FB
opaque 0x57e1, 0x285bfe, 0x2
c3_at 0x57e3, 1, push ebp ; VA=00686800
c3_at 0x57e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686801
c3_at 0x57e6, 3, mov eax, dword [byte ebp + 0x10] ; VA=00686803
c3_at 0x57e9, 1, push eax ; VA=00686806
c3_at 0x57ea, 3, mov eax, dword [byte ebp + 0x14] ; VA=00686807
c3_at 0x57ed, 1, push eax ; VA=0068680A
c3_at 0x57ee, 5, call near 0x705944 ; VA=0068680B
c3_at 0x57f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686810
c3_at 0x57f6, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686813
c3_at 0x57f9, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686816
c3_at 0x57fc, 3, mov edx, dword [byte ebp + 8] ; VA=00686819
c3_at 0x57ff, 5, call near 0x5b672c ; VA=0068681C
c3_at 0x5804, 1, pop ebp ; VA=00686821
c3_at 0x5805, 3, ret 0x10 ; VA=00686822
opaque 0x5808, 0x285c25, 0x3
c3_at 0x580b, 1, push ebp ; VA=00686828
c3_at 0x580c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686829
c3_at 0x580e, 3, mov eax, dword [byte ebp + 0x10] ; VA=0068682B
c3_at 0x5811, 5, call near 0x4058b0 ; VA=0068682E
c3_at 0x5816, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686833
c3_at 0x5818, 1, push ebp ; VA=00686835
c3_at 0x5819, 5, push strict dword 0x686871 ; VA=00686836
c3_at 0x581e, 3, push dword fs:[eax] ; VA=0068683B
c3_at 0x5821, 3, mov dword fs:[eax], esp ; VA=0068683E
c3_at 0x5824, 3, mov eax, dword [byte ebp + 0x10] ; VA=00686841
c3_at 0x5827, 1, push eax ; VA=00686844
c3_at 0x5828, 5, call near 0x705944 ; VA=00686845
c3_at 0x582d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068684A
c3_at 0x5830, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068684D
c3_at 0x5833, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686850
c3_at 0x5836, 3, mov edx, dword [byte ebp + 8] ; VA=00686853
c3_at 0x5839, 5, call near 0x5b67cc ; VA=00686856
c3_at 0x583e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068685B
c3_at 0x5840, 1, pop edx ; VA=0068685D
c3_at 0x5841, 1, pop ecx ; VA=0068685E
c3_at 0x5842, 1, pop ecx ; VA=0068685F
c3_at 0x5843, 3, mov dword fs:[eax], edx ; VA=00686860
c3_at 0x5846, 5, push strict dword 0x686878 ; VA=00686863
c3_at 0x584b, 3, lea eax, [byte ebp + 0x10] ; VA=00686868
c3_at 0x584e, 5, call near 0x405400 ; VA=0068686B
c3_at 0x5853, 1, ret ; VA=00686870
c3_at 0x5854, 5, jmp near 0x404d1c ; VA=00686871
c3_at 0x5859, 2, jmp short 0x686868 ; VA=00686876
c3_at 0x585b, 1, pop ebp ; VA=00686878
c3_at 0x585c, 3, ret 0xc ; VA=00686879
c3_at 0x585f, 1, push ebp ; VA=0068687C
c3_at 0x5860, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068687D
c3_at 0x5862, 5, call near 0x705944 ; VA=0068687F
c3_at 0x5867, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686884
c3_at 0x586a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686887
c3_at 0x586d, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0068688A
c3_at 0x5870, 3, mov edx, dword [byte ebp + 8] ; VA=0068688D
c3_at 0x5873, 5, call near 0x5b6894 ; VA=00686890
c3_at 0x5878, 1, pop ebp ; VA=00686895
c3_at 0x5879, 3, ret 8 ; VA=00686896
opaque 0x587c, 0x285c99, 0x3
c3_at 0x587f, 1, push ebp ; VA=0068689C
c3_at 0x5880, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068689D
c3_at 0x5882, 5, call near 0x705944 ; VA=0068689F
c3_at 0x5887, 3, mov eax, dword [byte eax + 0x4c] ; VA=006868A4
c3_at 0x588a, 3, mov eax, dword [byte eax + 0x6c] ; VA=006868A7
c3_at 0x588d, 3, mov edx, dword [byte ebp + 8] ; VA=006868AA
c3_at 0x5890, 5, call near 0x5b691c ; VA=006868AD
c3_at 0x5895, 1, pop ebp ; VA=006868B2
c3_at 0x5896, 3, ret 4 ; VA=006868B3
opaque 0x5899, 0x285cb6, 0x2
c3_at 0x589b, 1, push ebp ; VA=006868B8
c3_at 0x589c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006868B9
c3_at 0x589e, 3, mov eax, dword [byte ebp + 0x10] ; VA=006868BB
c3_at 0x58a1, 1, push eax ; VA=006868BE
c3_at 0x58a2, 3, mov eax, dword [byte ebp + 0x14] ; VA=006868BF
c3_at 0x58a5, 1, push eax ; VA=006868C2
c3_at 0x58a6, 5, call near 0x705944 ; VA=006868C3
c3_at 0x58ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006868C8
c3_at 0x58ae, 3, mov eax, dword [byte eax + 0x6c] ; VA=006868CB
c3_at 0x58b1, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006868CE
c3_at 0x58b4, 3, mov edx, dword [byte ebp + 8] ; VA=006868D1
c3_at 0x58b7, 5, call near 0x5b6994 ; VA=006868D4
c3_at 0x58bc, 1, pop ebp ; VA=006868D9
c3_at 0x58bd, 3, ret 0x10 ; VA=006868DA
opaque 0x58c0, 0x285cdd, 0x3
c3_at 0x58c3, 1, push ebp ; VA=006868E0
c3_at 0x58c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006868E1
c3_at 0x58c6, 3, mov eax, dword [byte ebp + 8] ; VA=006868E3
c3_at 0x58c9, 5, call near 0x4058b0 ; VA=006868E6
c3_at 0x58ce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006868EB
c3_at 0x58d0, 1, push ebp ; VA=006868ED
c3_at 0x58d1, 5, push strict dword 0x686925 ; VA=006868EE
c3_at 0x58d6, 3, push dword fs:[eax] ; VA=006868F3
c3_at 0x58d9, 3, mov dword fs:[eax], esp ; VA=006868F6
c3_at 0x58dc, 5, call near 0x705944 ; VA=006868F9
c3_at 0x58e1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006868FE
c3_at 0x58e4, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686901
c3_at 0x58e7, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686904
c3_at 0x58ea, 3, mov edx, dword [byte ebp + 8] ; VA=00686907
c3_at 0x58ed, 5, call near 0x5b6a34 ; VA=0068690A
c3_at 0x58f2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068690F
c3_at 0x58f4, 1, pop edx ; VA=00686911
c3_at 0x58f5, 1, pop ecx ; VA=00686912
c3_at 0x58f6, 1, pop ecx ; VA=00686913
c3_at 0x58f7, 3, mov dword fs:[eax], edx ; VA=00686914
c3_at 0x58fa, 5, push strict dword 0x68692c ; VA=00686917
c3_at 0x58ff, 3, lea eax, [byte ebp + 8] ; VA=0068691C
c3_at 0x5902, 5, call near 0x405400 ; VA=0068691F
c3_at 0x5907, 1, ret ; VA=00686924
c3_at 0x5908, 5, jmp near 0x404d1c ; VA=00686925
c3_at 0x590d, 2, jmp short 0x68691c ; VA=0068692A
c3_at 0x590f, 1, pop ebp ; VA=0068692C
c3_at 0x5910, 3, ret 8 ; VA=0068692D
c3_at 0x5913, 1, push ebp ; VA=00686930
c3_at 0x5914, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686931
c3_at 0x5916, 3, mov eax, dword [byte ebp + 0x10] ; VA=00686933
c3_at 0x5919, 5, call near 0x4058b0 ; VA=00686936
c3_at 0x591e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068693B
c3_at 0x5920, 1, push ebp ; VA=0068693D
c3_at 0x5921, 5, push strict dword 0x686979 ; VA=0068693E
c3_at 0x5926, 3, push dword fs:[eax] ; VA=00686943
c3_at 0x5929, 3, mov dword fs:[eax], esp ; VA=00686946
c3_at 0x592c, 3, mov eax, dword [byte ebp + 0x10] ; VA=00686949
c3_at 0x592f, 1, push eax ; VA=0068694C
c3_at 0x5930, 5, call near 0x705944 ; VA=0068694D
c3_at 0x5935, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686952
c3_at 0x5938, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686955
c3_at 0x593b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686958
c3_at 0x593e, 3, mov edx, dword [byte ebp + 8] ; VA=0068695B
c3_at 0x5941, 5, call near 0x5b6af0 ; VA=0068695E
c3_at 0x5946, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686963
c3_at 0x5948, 1, pop edx ; VA=00686965
c3_at 0x5949, 1, pop ecx ; VA=00686966
c3_at 0x594a, 1, pop ecx ; VA=00686967
c3_at 0x594b, 3, mov dword fs:[eax], edx ; VA=00686968
c3_at 0x594e, 5, push strict dword 0x686980 ; VA=0068696B
c3_at 0x5953, 3, lea eax, [byte ebp + 0x10] ; VA=00686970
c3_at 0x5956, 5, call near 0x405400 ; VA=00686973
c3_at 0x595b, 1, ret ; VA=00686978
c3_at 0x595c, 5, jmp near 0x404d1c ; VA=00686979
c3_at 0x5961, 2, jmp short 0x686970 ; VA=0068697E
c3_at 0x5963, 1, pop ebp ; VA=00686980
c3_at 0x5964, 3, ret 0xc ; VA=00686981
c3_at 0x5967, 1, push ebp ; VA=00686984
c3_at 0x5968, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686985
c3_at 0x596a, 5, call near 0x705944 ; VA=00686987
c3_at 0x596f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068698C
c3_at 0x5972, 3, mov eax, dword [byte eax + 0x6c] ; VA=0068698F
c3_at 0x5975, 3, mov edx, dword [byte ebp + 8] ; VA=00686992
c3_at 0x5978, 5, call near 0x5b6bb8 ; VA=00686995
c3_at 0x597d, 1, pop ebp ; VA=0068699A
c3_at 0x597e, 3, ret 4 ; VA=0068699B
opaque 0x5981, 0x285d9e, 0x2
c3_at 0x5983, 1, push ebp ; VA=006869A0
c3_at 0x5984, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006869A1
c3_at 0x5986, 3, mov eax, dword [byte ebp + 0x10] ; VA=006869A3
c3_at 0x5989, 1, push eax ; VA=006869A6
c3_at 0x598a, 3, mov eax, dword [byte ebp + 0x14] ; VA=006869A7
c3_at 0x598d, 1, push eax ; VA=006869AA
c3_at 0x598e, 5, call near 0x705944 ; VA=006869AB
c3_at 0x5993, 3, mov eax, dword [byte eax + 0x4c] ; VA=006869B0
c3_at 0x5996, 3, mov eax, dword [byte eax + 0x6c] ; VA=006869B3
c3_at 0x5999, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006869B6
c3_at 0x599c, 3, mov edx, dword [byte ebp + 8] ; VA=006869B9
c3_at 0x599f, 5, call near 0x5b6c30 ; VA=006869BC
c3_at 0x59a4, 1, pop ebp ; VA=006869C1
c3_at 0x59a5, 3, ret 0x10 ; VA=006869C2
opaque 0x59a8, 0x285dc5, 0x3
c3_at 0x59ab, 1, push ebp ; VA=006869C8
c3_at 0x59ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006869C9
c3_at 0x59ae, 5, call near 0x705944 ; VA=006869CB
c3_at 0x59b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006869D0
c3_at 0x59b6, 3, mov eax, dword [byte eax + 0x6c] ; VA=006869D3
c3_at 0x59b9, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006869D6
c3_at 0x59bc, 3, mov edx, dword [byte ebp + 8] ; VA=006869D9
c3_at 0x59bf, 5, call near 0x5b6cd0 ; VA=006869DC
c3_at 0x59c4, 1, pop ebp ; VA=006869E1
c3_at 0x59c5, 3, ret 8 ; VA=006869E2
opaque 0x59c8, 0x285de5, 0x3
c3_at 0x59cb, 1, push ebp ; VA=006869E8
c3_at 0x59cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006869E9
c3_at 0x59ce, 5, call near 0x705944 ; VA=006869EB
c3_at 0x59d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006869F0
c3_at 0x59d6, 3, mov eax, dword [byte eax + 0x6c] ; VA=006869F3
c3_at 0x59d9, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006869F6
c3_at 0x59dc, 3, mov edx, dword [byte ebp + 8] ; VA=006869F9
c3_at 0x59df, 5, call near 0x5b6d58 ; VA=006869FC
c3_at 0x59e4, 1, pop ebp ; VA=00686A01
c3_at 0x59e5, 3, ret 8 ; VA=00686A02
opaque 0x59e8, 0x285e05, 0x3
c3_at 0x59eb, 5, call near 0x705944 ; VA=00686A08
c3_at 0x59f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686A0D
c3_at 0x59f3, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686A10
c3_at 0x59f6, 5, call near 0x5b6de0 ; VA=00686A13
c3_at 0x59fb, 1, ret ; VA=00686A18
opaque 0x59fc, 0x285e19, 0x3
c3_at 0x59ff, 1, push ebp ; VA=00686A1C
c3_at 0x5a00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686A1D
c3_at 0x5a02, 5, call near 0x705944 ; VA=00686A1F
c3_at 0x5a07, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686A24
c3_at 0x5a0a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686A27
c3_at 0x5a0d, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686A2A
c3_at 0x5a10, 3, mov edx, dword [byte ebp + 8] ; VA=00686A2D
c3_at 0x5a13, 5, call near 0x5b6e4c ; VA=00686A30
c3_at 0x5a18, 1, pop ebp ; VA=00686A35
c3_at 0x5a19, 3, ret 8 ; VA=00686A36
opaque 0x5a1c, 0x285e39, 0x3
c3_at 0x5a1f, 1, push ebp ; VA=00686A3C
c3_at 0x5a20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686A3D
c3_at 0x5a22, 5, call near 0x705944 ; VA=00686A3F
c3_at 0x5a27, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686A44
c3_at 0x5a2a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686A47
c3_at 0x5a2d, 3, mov edx, dword [byte ebp + 8] ; VA=00686A4A
c3_at 0x5a30, 5, call near 0x5b6ed4 ; VA=00686A4D
c3_at 0x5a35, 1, pop ebp ; VA=00686A52
c3_at 0x5a36, 3, ret 4 ; VA=00686A53
opaque 0x5a39, 0x285e56, 0x2
c3_at 0x5a3b, 1, push ebp ; VA=00686A58
c3_at 0x5a3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686A59
c3_at 0x5a3e, 5, call near 0x705944 ; VA=00686A5B
c3_at 0x5a43, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686A60
c3_at 0x5a46, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686A63
c3_at 0x5a49, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00686A66
c3_at 0x5a4c, 3, mov edx, dword [byte ebp + 8] ; VA=00686A69
c3_at 0x5a4f, 5, call near 0x5b6f4c ; VA=00686A6C
c3_at 0x5a54, 1, pop ebp ; VA=00686A71
c3_at 0x5a55, 3, ret 8 ; VA=00686A72
opaque 0x5a58, 0x285e75, 0x3
c3_at 0x5a5b, 5, call near 0x705944 ; VA=00686A78
c3_at 0x5a60, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686A7D
c3_at 0x5a63, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686A80
c3_at 0x5a66, 5, call near 0x5b6fd4 ; VA=00686A83
c3_at 0x5a6b, 1, ret ; VA=00686A88
opaque 0x5a6c, 0x285e89, 0x3
c3_at 0x5a6f, 1, push ebx ; VA=00686A8C
c3_at 0x5a70, 1, push esi ; VA=00686A8D
c3_at 0x5a71, 1, push edi ; VA=00686A8E
c3_at 0x5a72, 1, push ebp ; VA=00686A8F
c3_at 0x5a73, 6, add esp, strict dword 0xfffffdf8 ; VA=00686A90
c3_at 0x5a79, 5, call near 0x705944 ; VA=00686A96
c3_at 0x5a7e, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686A9B
c3_at 0x5a81, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686A9E
c3_at 0x5a84, 3, mov eax, dword [byte eax + 0x74] ; VA=00686AA1
c3_at 0x5a87, 5, mov edx, strict dword 0x686b0c ; VA=00686AA4
c3_at 0x5a8c, 5, call near 0x8959f8 ; VA=00686AA9
c3_at 0x5a91, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=00686AAE
c3_at 0x5a93, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=00686AB0
c3_at 0x5a95, 5, call near 0x8959b0 ; VA=00686AB2
c3_at 0x5a9a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00686AB7
c3_at 0x5a9c, 1, dec edi ; VA=00686AB9
c3_at 0x5a9d, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00686ABA
c3_at 0x5a9f, 2, jl short 0x686ae2 ; VA=00686ABC
c3_at 0x5aa1, 1, inc edi ; VA=00686ABE
c3_at 0x5aa2, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00686ABF
c3_at 0x5aa4, 2, c3rr 0x8b, ebx, esp ; mov ebx, esp ; VA=00686AC1
c3_at 0x5aa6, 6, cmp esi, strict dword 0x82 ; VA=00686AC3
c3_at 0x5aac, 2, jge short 0x686adb ; VA=00686AC9
c3_at 0x5aae, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00686ACB
c3_at 0x5ab0, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=00686ACD
c3_at 0x5ab2, 5, call near 0x895d5c ; VA=00686ACF
c3_at 0x5ab7, 5, call near 0x895594 ; VA=00686AD4
c3_at 0x5abc, 2, mov dword [ebx], eax ; VA=00686AD9
c3_at 0x5abe, 1, inc esi ; VA=00686ADB
c3_at 0x5abf, 3, add ebx, strict byte 4 ; VA=00686ADC
c3_at 0x5ac2, 1, dec edi ; VA=00686ADF
c3_at 0x5ac3, 2, jne short 0x686ac3 ; VA=00686AE0
c3_at 0x5ac5, 5, call near 0x705944 ; VA=00686AE2
c3_at 0x5aca, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686AE7
c3_at 0x5acd, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686AEA
c3_at 0x5ad0, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=00686AED
c3_at 0x5ad2, 5, mov ecx, strict dword 0x81 ; VA=00686AEF
c3_at 0x5ad7, 5, call near 0x5b7040 ; VA=00686AF4
c3_at 0x5adc, 6, add esp, strict dword 0x208 ; VA=00686AF9
c3_at 0x5ae2, 1, pop ebp ; VA=00686AFF
c3_at 0x5ae3, 1, pop edi ; VA=00686B00
c3_at 0x5ae4, 1, pop esi ; VA=00686B01
c3_at 0x5ae5, 1, pop ebx ; VA=00686B02
c3_at 0x5ae6, 1, ret ; VA=00686B03
opaque 0x5ae7, 0x285f04, 0xe
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00686A8C before LanPublicServerDeleteStats
c3_at 0x5af7, 5, call near 0x705944 ; VA=00686B14
c3_at 0x5afc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686B19
c3_at 0x5aff, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686B1C
c3_at 0x5b02, 5, call near 0x5b70c8 ; VA=00686B1F
c3_at 0x5b07, 1, ret ; VA=00686B24
opaque 0x5b08, 0x285f25, 0x3
c3_at 0x5b0b, 5, call near 0x705944 ; VA=00686B28
c3_at 0x5b10, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686B2D
c3_at 0x5b13, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686B30
c3_at 0x5b16, 5, call near 0x5b7134 ; VA=00686B33
c3_at 0x5b1b, 1, ret ; VA=00686B38
opaque 0x5b1c, 0x285f39, 0x3
c3_at 0x5b1f, 1, push ebp ; VA=00686B3C
c3_at 0x5b20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686B3D
c3_at 0x5b22, 5, call near 0x705944 ; VA=00686B3F
c3_at 0x5b27, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686B44
c3_at 0x5b2a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686B47
c3_at 0x5b2d, 3, mov edx, dword [byte ebp + 8] ; VA=00686B4A
c3_at 0x5b30, 5, call near 0x5b5ce0 ; VA=00686B4D
c3_at 0x5b35, 1, pop ebp ; VA=00686B52
c3_at 0x5b36, 3, ret 4 ; VA=00686B53
opaque 0x5b39, 0x285f56, 0x2
c3_at 0x5b3b, 1, push ebp ; VA=00686B58
c3_at 0x5b3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686B59
c3_at 0x5b3e, 5, call near 0x705944 ; VA=00686B5B
c3_at 0x5b43, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686B60
c3_at 0x5b46, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686B63
c3_at 0x5b49, 3, mov edx, dword [byte ebp + 8] ; VA=00686B66
c3_at 0x5b4c, 5, call near 0x5b5d4c ; VA=00686B69
c3_at 0x5b51, 1, pop ebp ; VA=00686B6E
c3_at 0x5b52, 3, ret 4 ; VA=00686B6F
opaque 0x5b55, 0x285f72, 0x2
c3_at 0x5b57, 5, call near 0x705944 ; VA=00686B74
c3_at 0x5b5c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686B79
c3_at 0x5b5f, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686B7C
c3_at 0x5b62, 6, mov al, byte [dword eax + 0xd4] ; VA=00686B7F
c3_at 0x5b68, 1, ret ; VA=00686B85
opaque 0x5b69, 0x285f86, 0x2
c3_at 0x5b6b, 5, call near 0x705944 ; VA=00686B88
c3_at 0x5b70, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686B8D
c3_at 0x5b73, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686B90
c3_at 0x5b76, 5, call near 0x5b71a0 ; VA=00686B93
c3_at 0x5b7b, 1, ret ; VA=00686B98
opaque 0x5b7c, 0x285f99, 0x3
c3_at 0x5b7f, 5, call near 0x705944 ; VA=00686B9C
c3_at 0x5b84, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686BA1
c3_at 0x5b87, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686BA4
c3_at 0x5b8a, 5, call near 0x5b720c ; VA=00686BA7
c3_at 0x5b8f, 1, ret ; VA=00686BAC
opaque 0x5b90, 0x285fad, 0x3
c3_at 0x5b93, 1, push ebp ; VA=00686BB0
c3_at 0x5b94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686BB1
c3_at 0x5b96, 5, call near 0x705944 ; VA=00686BB3
c3_at 0x5b9b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686BB8
c3_at 0x5b9e, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686BBB
c3_at 0x5ba1, 3, mov edx, dword [byte ebp + 8] ; VA=00686BBE
c3_at 0x5ba4, 5, call near 0x5bb11c ; VA=00686BC1
c3_at 0x5ba9, 1, pop ebp ; VA=00686BC6
c3_at 0x5baa, 3, ret 4 ; VA=00686BC7
opaque 0x5bad, 0x285fca, 0x2
c3_at 0x5baf, 1, push ebp ; VA=00686BCC
c3_at 0x5bb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686BCD
c3_at 0x5bb2, 5, call near 0x705944 ; VA=00686BCF
c3_at 0x5bb7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686BD4
c3_at 0x5bba, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686BD7
c3_at 0x5bbd, 3, mov edx, dword [byte ebp + 8] ; VA=00686BDA
c3_at 0x5bc0, 5, call near 0x5bb144 ; VA=00686BDD
c3_at 0x5bc5, 1, pop ebp ; VA=00686BE2
c3_at 0x5bc6, 3, ret 4 ; VA=00686BE3
opaque 0x5bc9, 0x285fe6, 0x2
c3_at 0x5bcb, 5, call near 0x705944 ; VA=00686BE8
c3_at 0x5bd0, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686BED
c3_at 0x5bd3, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686BF0
c3_at 0x5bd6, 5, call near 0x5bb154 ; VA=00686BF3
c3_at 0x5bdb, 3, movzx eax, ax ; VA=00686BF8
c3_at 0x5bde, 1, ret ; VA=00686BFB
c3_at 0x5bdf, 1, push ebp ; VA=00686BFC
c3_at 0x5be0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686BFD
c3_at 0x5be2, 5, call near 0x705944 ; VA=00686BFF
c3_at 0x5be7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686C04
c3_at 0x5bea, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686C07
c3_at 0x5bed, 4, mov dx, word [byte ebp + 8] ; VA=00686C0A
c3_at 0x5bf1, 5, call near 0x5bb164 ; VA=00686C0E
c3_at 0x5bf6, 1, pop ebp ; VA=00686C13
c3_at 0x5bf7, 3, ret 4 ; VA=00686C14
opaque 0x5bfa, 0x286017, 0x1
c3_at 0x5bfb, 1, push ebx ; VA=00686C18
c3_at 0x5bfc, 5, call near 0x705944 ; VA=00686C19
c3_at 0x5c01, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686C1E
c3_at 0x5c04, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686C21
c3_at 0x5c07, 5, call near 0x5b72c0 ; VA=00686C24
c3_at 0x5c0c, 2, c3rr 0x84, al, al ; test al, al ; VA=00686C29
c3_at 0x5c0e, 2, je short 0x686c7f ; VA=00686C2B
c3_at 0x5c10, 5, call near 0x705944 ; VA=00686C2D
c3_at 0x5c15, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686C32
c3_at 0x5c18, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686C35
c3_at 0x5c1b, 6, mov eax, dword [dword eax + 0x80] ; VA=00686C38
c3_at 0x5c21, 1, push eax ; VA=00686C3E
c3_at 0x5c22, 5, call near 0x705944 ; VA=00686C3F
c3_at 0x5c27, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686C44
c3_at 0x5c2a, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686C47
c3_at 0x5c2d, 3, mov eax, dword [byte eax + 0x7c] ; VA=00686C4A
c3_at 0x5c30, 1, pop edx ; VA=00686C4D
c3_at 0x5c31, 5, call near 0x5b35b8 ; VA=00686C4E
c3_at 0x5c36, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00686C53
c3_at 0x5c38, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00686C55
c3_at 0x5c3a, 2, jl short 0x686c70 ; VA=00686C57
c3_at 0x5c3c, 5, call near 0x705944 ; VA=00686C59
c3_at 0x5c41, 3, mov eax, dword [byte eax + 0x4c] ; VA=00686C5E
c3_at 0x5c44, 3, mov eax, dword [byte eax + 0x6c] ; VA=00686C61
c3_at 0x5c47, 3, mov eax, dword [byte eax + 0x7c] ; VA=00686C64
c3_at 0x5c4a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00686C67
c3_at 0x5c4c, 5, call near 0x5b3634 ; VA=00686C69
c3_at 0x5c51, 2, jmp short 0x686c72 ; VA=00686C6E
c3_at 0x5c53, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686C70
c3_at 0x5c55, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00686C72
c3_at 0x5c57, 2, je short 0x686c7b ; VA=00686C74
c3_at 0x5c59, 3, mov eax, dword [byte eax + 0x20] ; VA=00686C76
c3_at 0x5c5c, 2, jmp short 0x686c81 ; VA=00686C79
c3_at 0x5c5e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686C7B
c3_at 0x5c60, 1, pop ebx ; VA=00686C7D
c3_at 0x5c61, 1, ret ; VA=00686C7E
c3_at 0x5c62, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686C7F
c3_at 0x5c64, 1, pop ebx ; VA=00686C81
c3_at 0x5c65, 1, ret ; VA=00686C82
opaque 0x5c66, 0x286083, 0x1
c3_at 0x5c67, 1, push ebp ; VA=00686C84
c3_at 0x5c68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00686C85
c3_at 0x5c6a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686C87
c3_at 0x5c6c, 1, push ebp ; VA=00686C89
c3_at 0x5c6d, 5, push strict dword 0x686ca9 ; VA=00686C8A
c3_at 0x5c72, 3, push dword fs:[eax] ; VA=00686C8F
c3_at 0x5c75, 3, mov dword fs:[eax], esp ; VA=00686C92
c3_at 0x5c78, 6, inc dword [dword 0x9048f8] ; VA=00686C95
c3_at 0x5c7e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00686C9B
c3_at 0x5c80, 1, pop edx ; VA=00686C9D
c3_at 0x5c81, 1, pop ecx ; VA=00686C9E
c3_at 0x5c82, 1, pop ecx ; VA=00686C9F
c3_at 0x5c83, 3, mov dword fs:[eax], edx ; VA=00686CA0
c3_at 0x5c86, 5, push strict dword 0x686cb0 ; VA=00686CA3
c3_at 0x5c8b, 1, ret ; VA=00686CA8
c3_at 0x5c8c, 5, jmp near 0x404d1c ; VA=00686CA9
c3_at 0x5c91, 2, jmp short 0x686ca8 ; VA=00686CAE
c3_at 0x5c93, 1, pop ebp ; VA=00686CB0
c3_at 0x5c94, 1, ret ; VA=00686CB1
opaque 0x5c95, 0x2860b2, 0xa
c3_at 0x5c9f, 1, push ebx ; VA=00686CBC
c3_at 0x5ca0, 1, push esi ; VA=00686CBD
c3_at 0x5ca1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00686CBE
c3_at 0x5ca3, 5, mov ecx, strict dword 0x689994 ; VA=00686CC0
c3_at 0x5ca8, 5, mov edx, strict dword 0x687580 ; VA=00686CC5
c3_at 0x5cad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686CCA
c3_at 0x5caf, 2, mov esi, dword [eax] ; VA=00686CCC
c3_at 0x5cb1, 3, call dword [byte esi + 0x30] ; VA=00686CCE
c3_at 0x5cb4, 5, mov ecx, strict dword 0x6899b4 ; VA=00686CD1
c3_at 0x5cb9, 5, mov edx, strict dword 0x6875c8 ; VA=00686CD6
c3_at 0x5cbe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686CDB
c3_at 0x5cc0, 2, mov esi, dword [eax] ; VA=00686CDD
c3_at 0x5cc2, 3, call dword [byte esi + 0x30] ; VA=00686CDF
c3_at 0x5cc5, 5, mov ecx, strict dword 0x6899d4 ; VA=00686CE2
c3_at 0x5cca, 5, mov edx, strict dword 0x687604 ; VA=00686CE7
c3_at 0x5ccf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686CEC
c3_at 0x5cd1, 2, mov esi, dword [eax] ; VA=00686CEE
c3_at 0x5cd3, 3, call dword [byte esi + 0x30] ; VA=00686CF0
c3_at 0x5cd6, 5, mov ecx, strict dword 0x6899f4 ; VA=00686CF3
c3_at 0x5cdb, 5, mov edx, strict dword 0x687648 ; VA=00686CF8
c3_at 0x5ce0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686CFD
c3_at 0x5ce2, 2, mov esi, dword [eax] ; VA=00686CFF
c3_at 0x5ce4, 3, call dword [byte esi + 0x30] ; VA=00686D01
c3_at 0x5ce7, 5, mov ecx, strict dword 0x689a14 ; VA=00686D04
c3_at 0x5cec, 5, mov edx, strict dword 0x687688 ; VA=00686D09
c3_at 0x5cf1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D0E
c3_at 0x5cf3, 2, mov esi, dword [eax] ; VA=00686D10
c3_at 0x5cf5, 3, call dword [byte esi + 0x30] ; VA=00686D12
c3_at 0x5cf8, 5, mov ecx, strict dword 0x689a34 ; VA=00686D15
c3_at 0x5cfd, 5, mov edx, strict dword 0x6876cc ; VA=00686D1A
c3_at 0x5d02, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D1F
c3_at 0x5d04, 2, mov esi, dword [eax] ; VA=00686D21
c3_at 0x5d06, 3, call dword [byte esi + 0x30] ; VA=00686D23
c3_at 0x5d09, 5, mov ecx, strict dword 0x689a5c ; VA=00686D26
c3_at 0x5d0e, 5, mov edx, strict dword 0x68770c ; VA=00686D2B
c3_at 0x5d13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D30
c3_at 0x5d15, 2, mov esi, dword [eax] ; VA=00686D32
c3_at 0x5d17, 3, call dword [byte esi + 0x30] ; VA=00686D34
c3_at 0x5d1a, 5, mov ecx, strict dword 0x689a7c ; VA=00686D37
c3_at 0x5d1f, 5, mov edx, strict dword 0x68774c ; VA=00686D3C
c3_at 0x5d24, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D41
c3_at 0x5d26, 2, mov esi, dword [eax] ; VA=00686D43
c3_at 0x5d28, 3, call dword [byte esi + 0x30] ; VA=00686D45
c3_at 0x5d2b, 5, mov ecx, strict dword 0x689a9c ; VA=00686D48
c3_at 0x5d30, 5, mov edx, strict dword 0x687794 ; VA=00686D4D
c3_at 0x5d35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D52
c3_at 0x5d37, 2, mov esi, dword [eax] ; VA=00686D54
c3_at 0x5d39, 3, call dword [byte esi + 0x30] ; VA=00686D56
c3_at 0x5d3c, 5, mov ecx, strict dword 0x689abc ; VA=00686D59
c3_at 0x5d41, 5, mov edx, strict dword 0x6877dc ; VA=00686D5E
c3_at 0x5d46, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D63
c3_at 0x5d48, 2, mov esi, dword [eax] ; VA=00686D65
c3_at 0x5d4a, 3, call dword [byte esi + 0x30] ; VA=00686D67
c3_at 0x5d4d, 5, mov ecx, strict dword 0x689adc ; VA=00686D6A
c3_at 0x5d52, 5, mov edx, strict dword 0x687818 ; VA=00686D6F
c3_at 0x5d57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D74
c3_at 0x5d59, 2, mov esi, dword [eax] ; VA=00686D76
c3_at 0x5d5b, 3, call dword [byte esi + 0x30] ; VA=00686D78
c3_at 0x5d5e, 5, mov ecx, strict dword 0x689afc ; VA=00686D7B
c3_at 0x5d63, 5, mov edx, strict dword 0x687858 ; VA=00686D80
c3_at 0x5d68, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D85
c3_at 0x5d6a, 2, mov esi, dword [eax] ; VA=00686D87
c3_at 0x5d6c, 3, call dword [byte esi + 0x30] ; VA=00686D89
c3_at 0x5d6f, 5, mov ecx, strict dword 0x689b1c ; VA=00686D8C
c3_at 0x5d74, 5, mov edx, strict dword 0x68789c ; VA=00686D91
c3_at 0x5d79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686D96
c3_at 0x5d7b, 2, mov esi, dword [eax] ; VA=00686D98
c3_at 0x5d7d, 3, call dword [byte esi + 0x30] ; VA=00686D9A
c3_at 0x5d80, 5, mov ecx, strict dword 0x689b44 ; VA=00686D9D
c3_at 0x5d85, 5, mov edx, strict dword 0x6878dc ; VA=00686DA2
c3_at 0x5d8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686DA7
c3_at 0x5d8c, 2, mov esi, dword [eax] ; VA=00686DA9
c3_at 0x5d8e, 3, call dword [byte esi + 0x30] ; VA=00686DAB
c3_at 0x5d91, 5, mov ecx, strict dword 0x689b64 ; VA=00686DAE
c3_at 0x5d96, 5, mov edx, strict dword 0x687920 ; VA=00686DB3
c3_at 0x5d9b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686DB8
c3_at 0x5d9d, 2, mov esi, dword [eax] ; VA=00686DBA
c3_at 0x5d9f, 3, call dword [byte esi + 0x30] ; VA=00686DBC
c3_at 0x5da2, 5, mov ecx, strict dword 0x689b84 ; VA=00686DBF
c3_at 0x5da7, 5, mov edx, strict dword 0x687960 ; VA=00686DC4
c3_at 0x5dac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686DC9
c3_at 0x5dae, 2, mov esi, dword [eax] ; VA=00686DCB
c3_at 0x5db0, 3, call dword [byte esi + 0x30] ; VA=00686DCD
c3_at 0x5db3, 5, mov ecx, strict dword 0x689ba4 ; VA=00686DD0
c3_at 0x5db8, 5, mov edx, strict dword 0x6879a8 ; VA=00686DD5
c3_at 0x5dbd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686DDA
c3_at 0x5dbf, 2, mov esi, dword [eax] ; VA=00686DDC
c3_at 0x5dc1, 3, call dword [byte esi + 0x30] ; VA=00686DDE
c3_at 0x5dc4, 5, mov ecx, strict dword 0x689bfc ; VA=00686DE1
c3_at 0x5dc9, 5, mov edx, strict dword 0x6879e0 ; VA=00686DE6
c3_at 0x5dce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686DEB
c3_at 0x5dd0, 2, mov esi, dword [eax] ; VA=00686DED
c3_at 0x5dd2, 3, call dword [byte esi + 0x30] ; VA=00686DEF
c3_at 0x5dd5, 5, mov ecx, strict dword 0x689c10 ; VA=00686DF2
c3_at 0x5dda, 5, mov edx, strict dword 0x687a08 ; VA=00686DF7
c3_at 0x5ddf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686DFC
c3_at 0x5de1, 2, mov esi, dword [eax] ; VA=00686DFE
c3_at 0x5de3, 3, call dword [byte esi + 0x30] ; VA=00686E00
c3_at 0x5de6, 5, mov ecx, strict dword 0x68a2f8 ; VA=00686E03
c3_at 0x5deb, 5, mov edx, strict dword 0x687a2c ; VA=00686E08
c3_at 0x5df0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E0D
c3_at 0x5df2, 2, mov esi, dword [eax] ; VA=00686E0F
c3_at 0x5df4, 3, call dword [byte esi + 0x30] ; VA=00686E11
c3_at 0x5df7, 5, mov ecx, strict dword 0x68a330 ; VA=00686E14
c3_at 0x5dfc, 5, mov edx, strict dword 0x687a60 ; VA=00686E19
c3_at 0x5e01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E1E
c3_at 0x5e03, 2, mov esi, dword [eax] ; VA=00686E20
c3_at 0x5e05, 3, call dword [byte esi + 0x30] ; VA=00686E22
c3_at 0x5e08, 5, mov ecx, strict dword 0x68a394 ; VA=00686E25
c3_at 0x5e0d, 5, mov edx, strict dword 0x687aa8 ; VA=00686E2A
c3_at 0x5e12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E2F
c3_at 0x5e14, 2, mov esi, dword [eax] ; VA=00686E31
c3_at 0x5e16, 3, call dword [byte esi + 0x30] ; VA=00686E33
c3_at 0x5e19, 5, mov ecx, strict dword 0x68a3b4 ; VA=00686E36
c3_at 0x5e1e, 5, mov edx, strict dword 0x687ae0 ; VA=00686E3B
c3_at 0x5e23, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E40
c3_at 0x5e25, 2, mov esi, dword [eax] ; VA=00686E42
c3_at 0x5e27, 3, call dword [byte esi + 0x30] ; VA=00686E44
c3_at 0x5e2a, 5, mov ecx, strict dword 0x68a3d4 ; VA=00686E47
c3_at 0x5e2f, 5, mov edx, strict dword 0x687b0c ; VA=00686E4C
c3_at 0x5e34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E51
c3_at 0x5e36, 2, mov esi, dword [eax] ; VA=00686E53
c3_at 0x5e38, 3, call dword [byte esi + 0x30] ; VA=00686E55
c3_at 0x5e3b, 5, mov ecx, strict dword 0x68a3f4 ; VA=00686E58
c3_at 0x5e40, 5, mov edx, strict dword 0x687b44 ; VA=00686E5D
c3_at 0x5e45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E62
c3_at 0x5e47, 2, mov esi, dword [eax] ; VA=00686E64
c3_at 0x5e49, 3, call dword [byte esi + 0x30] ; VA=00686E66
c3_at 0x5e4c, 5, mov ecx, strict dword 0x68a414 ; VA=00686E69
c3_at 0x5e51, 5, mov edx, strict dword 0x687b70 ; VA=00686E6E
c3_at 0x5e56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E73
c3_at 0x5e58, 2, mov esi, dword [eax] ; VA=00686E75
c3_at 0x5e5a, 3, call dword [byte esi + 0x30] ; VA=00686E77
c3_at 0x5e5d, 5, mov ecx, strict dword 0x68a434 ; VA=00686E7A
c3_at 0x5e62, 5, mov edx, strict dword 0x687ba8 ; VA=00686E7F
c3_at 0x5e67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E84
c3_at 0x5e69, 2, mov esi, dword [eax] ; VA=00686E86
c3_at 0x5e6b, 3, call dword [byte esi + 0x30] ; VA=00686E88
c3_at 0x5e6e, 5, mov ecx, strict dword 0x68a454 ; VA=00686E8B
c3_at 0x5e73, 5, mov edx, strict dword 0x687bd4 ; VA=00686E90
c3_at 0x5e78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686E95
c3_at 0x5e7a, 2, mov esi, dword [eax] ; VA=00686E97
c3_at 0x5e7c, 3, call dword [byte esi + 0x30] ; VA=00686E99
c3_at 0x5e7f, 5, mov ecx, strict dword 0x68a474 ; VA=00686E9C
c3_at 0x5e84, 5, mov edx, strict dword 0x687c10 ; VA=00686EA1
c3_at 0x5e89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686EA6
c3_at 0x5e8b, 2, mov esi, dword [eax] ; VA=00686EA8
c3_at 0x5e8d, 3, call dword [byte esi + 0x30] ; VA=00686EAA
c3_at 0x5e90, 5, mov ecx, strict dword 0x68a494 ; VA=00686EAD
c3_at 0x5e95, 5, mov edx, strict dword 0x687c40 ; VA=00686EB2
c3_at 0x5e9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686EB7
c3_at 0x5e9c, 2, mov esi, dword [eax] ; VA=00686EB9
c3_at 0x5e9e, 3, call dword [byte esi + 0x30] ; VA=00686EBB
c3_at 0x5ea1, 5, mov ecx, strict dword 0x68a4ac ; VA=00686EBE
c3_at 0x5ea6, 5, mov edx, strict dword 0x687c80 ; VA=00686EC3
c3_at 0x5eab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686EC8
c3_at 0x5ead, 2, mov esi, dword [eax] ; VA=00686ECA
c3_at 0x5eaf, 3, call dword [byte esi + 0x30] ; VA=00686ECC
c3_at 0x5eb2, 5, mov ecx, strict dword 0x68a4bc ; VA=00686ECF
c3_at 0x5eb7, 5, mov edx, strict dword 0x687cb4 ; VA=00686ED4
c3_at 0x5ebc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686ED9
c3_at 0x5ebe, 2, mov esi, dword [eax] ; VA=00686EDB
c3_at 0x5ec0, 3, call dword [byte esi + 0x30] ; VA=00686EDD
c3_at 0x5ec3, 5, mov ecx, strict dword 0x68a4d4 ; VA=00686EE0
c3_at 0x5ec8, 5, mov edx, strict dword 0x687cec ; VA=00686EE5
c3_at 0x5ecd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686EEA
c3_at 0x5ecf, 2, mov esi, dword [eax] ; VA=00686EEC
c3_at 0x5ed1, 3, call dword [byte esi + 0x30] ; VA=00686EEE
c3_at 0x5ed4, 5, mov ecx, strict dword 0x68a4e4 ; VA=00686EF1
c3_at 0x5ed9, 5, mov edx, strict dword 0x687d1c ; VA=00686EF6
c3_at 0x5ede, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686EFB
c3_at 0x5ee0, 2, mov esi, dword [eax] ; VA=00686EFD
c3_at 0x5ee2, 3, call dword [byte esi + 0x30] ; VA=00686EFF
c3_at 0x5ee5, 5, mov ecx, strict dword 0x68a4fc ; VA=00686F02
c3_at 0x5eea, 5, mov edx, strict dword 0x687d5c ; VA=00686F07
c3_at 0x5eef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F0C
c3_at 0x5ef1, 2, mov esi, dword [eax] ; VA=00686F0E
c3_at 0x5ef3, 3, call dword [byte esi + 0x30] ; VA=00686F10
c3_at 0x5ef6, 5, mov ecx, strict dword 0x68a50c ; VA=00686F13
c3_at 0x5efb, 5, mov edx, strict dword 0x687d90 ; VA=00686F18
c3_at 0x5f00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F1D
c3_at 0x5f02, 2, mov esi, dword [eax] ; VA=00686F1F
c3_at 0x5f04, 3, call dword [byte esi + 0x30] ; VA=00686F21
c3_at 0x5f07, 5, mov ecx, strict dword 0x68a528 ; VA=00686F24
c3_at 0x5f0c, 5, mov edx, strict dword 0x687dd0 ; VA=00686F29
c3_at 0x5f11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F2E
c3_at 0x5f13, 2, mov esi, dword [eax] ; VA=00686F30
c3_at 0x5f15, 3, call dword [byte esi + 0x30] ; VA=00686F32
c3_at 0x5f18, 5, mov ecx, strict dword 0x68a53c ; VA=00686F35
c3_at 0x5f1d, 5, mov edx, strict dword 0x687e04 ; VA=00686F3A
c3_at 0x5f22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F3F
c3_at 0x5f24, 2, mov esi, dword [eax] ; VA=00686F41
c3_at 0x5f26, 3, call dword [byte esi + 0x30] ; VA=00686F43
c3_at 0x5f29, 5, mov ecx, strict dword 0x68a558 ; VA=00686F46
c3_at 0x5f2e, 5, mov edx, strict dword 0x687e44 ; VA=00686F4B
c3_at 0x5f33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F50
c3_at 0x5f35, 2, mov esi, dword [eax] ; VA=00686F52
c3_at 0x5f37, 3, call dword [byte esi + 0x30] ; VA=00686F54
c3_at 0x5f3a, 5, mov ecx, strict dword 0x68a56c ; VA=00686F57
c3_at 0x5f3f, 5, mov edx, strict dword 0x687e78 ; VA=00686F5C
c3_at 0x5f44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F61
c3_at 0x5f46, 2, mov esi, dword [eax] ; VA=00686F63
c3_at 0x5f48, 3, call dword [byte esi + 0x30] ; VA=00686F65
c3_at 0x5f4b, 5, mov ecx, strict dword 0x68a58c ; VA=00686F68
c3_at 0x5f50, 5, mov edx, strict dword 0x687eb0 ; VA=00686F6D
c3_at 0x5f55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F72
c3_at 0x5f57, 2, mov esi, dword [eax] ; VA=00686F74
c3_at 0x5f59, 3, call dword [byte esi + 0x30] ; VA=00686F76
c3_at 0x5f5c, 5, mov ecx, strict dword 0x68a5a0 ; VA=00686F79
c3_at 0x5f61, 5, mov edx, strict dword 0x687ed8 ; VA=00686F7E
c3_at 0x5f66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F83
c3_at 0x5f68, 2, mov esi, dword [eax] ; VA=00686F85
c3_at 0x5f6a, 3, call dword [byte esi + 0x30] ; VA=00686F87
c3_at 0x5f6d, 5, mov ecx, strict dword 0x689c24 ; VA=00686F8A
c3_at 0x5f72, 5, mov edx, strict dword 0x687f04 ; VA=00686F8F
c3_at 0x5f77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686F94
c3_at 0x5f79, 2, mov esi, dword [eax] ; VA=00686F96
c3_at 0x5f7b, 3, call dword [byte esi + 0x30] ; VA=00686F98
c3_at 0x5f7e, 5, mov ecx, strict dword 0x689d58 ; VA=00686F9B
c3_at 0x5f83, 5, mov edx, strict dword 0x687f58 ; VA=00686FA0
c3_at 0x5f88, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686FA5
c3_at 0x5f8a, 2, mov esi, dword [eax] ; VA=00686FA7
c3_at 0x5f8c, 3, call dword [byte esi + 0x30] ; VA=00686FA9
c3_at 0x5f8f, 5, mov ecx, strict dword 0x689f04 ; VA=00686FAC
c3_at 0x5f94, 5, mov edx, strict dword 0x687fc0 ; VA=00686FB1
c3_at 0x5f99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686FB6
c3_at 0x5f9b, 2, mov esi, dword [eax] ; VA=00686FB8
c3_at 0x5f9d, 3, call dword [byte esi + 0x30] ; VA=00686FBA
c3_at 0x5fa0, 5, mov ecx, strict dword 0x68a0d8 ; VA=00686FBD
c3_at 0x5fa5, 5, mov edx, strict dword 0x688024 ; VA=00686FC2
c3_at 0x5faa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686FC7
c3_at 0x5fac, 2, mov esi, dword [eax] ; VA=00686FC9
c3_at 0x5fae, 3, call dword [byte esi + 0x30] ; VA=00686FCB
c3_at 0x5fb1, 5, mov ecx, strict dword 0x68a144 ; VA=00686FCE
c3_at 0x5fb6, 5, mov edx, strict dword 0x688078 ; VA=00686FD3
c3_at 0x5fbb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686FD8
c3_at 0x5fbd, 2, mov esi, dword [eax] ; VA=00686FDA
c3_at 0x5fbf, 3, call dword [byte esi + 0x30] ; VA=00686FDC
c3_at 0x5fc2, 5, mov ecx, strict dword 0x68a288 ; VA=00686FDF
c3_at 0x5fc7, 5, mov edx, strict dword 0x6880d4 ; VA=00686FE4
c3_at 0x5fcc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686FE9
c3_at 0x5fce, 2, mov esi, dword [eax] ; VA=00686FEB
c3_at 0x5fd0, 3, call dword [byte esi + 0x30] ; VA=00686FED
c3_at 0x5fd3, 5, mov ecx, strict dword 0x68a2ac ; VA=00686FF0
c3_at 0x5fd8, 5, mov edx, strict dword 0x68810c ; VA=00686FF5
c3_at 0x5fdd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00686FFA
c3_at 0x5fdf, 2, mov esi, dword [eax] ; VA=00686FFC
c3_at 0x5fe1, 3, call dword [byte esi + 0x30] ; VA=00686FFE
c3_at 0x5fe4, 5, mov ecx, strict dword 0x68a5c0 ; VA=00687001
c3_at 0x5fe9, 5, mov edx, strict dword 0x688154 ; VA=00687006
c3_at 0x5fee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068700B
c3_at 0x5ff0, 2, mov esi, dword [eax] ; VA=0068700D
c3_at 0x5ff2, 3, call dword [byte esi + 0x30] ; VA=0068700F
c3_at 0x5ff5, 5, mov ecx, strict dword 0x68a5e8 ; VA=00687012
c3_at 0x5ffa, 5, mov edx, strict dword 0x688190 ; VA=00687017
c3_at 0x5fff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068701C
c3_at 0x6001, 2, mov esi, dword [eax] ; VA=0068701E
c3_at 0x6003, 3, call dword [byte esi + 0x30] ; VA=00687020
c3_at 0x6006, 5, mov ecx, strict dword 0x68a61c ; VA=00687023
c3_at 0x600b, 5, mov edx, strict dword 0x688200 ; VA=00687028
c3_at 0x6010, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068702D
c3_at 0x6012, 2, mov esi, dword [eax] ; VA=0068702F
c3_at 0x6014, 3, call dword [byte esi + 0x30] ; VA=00687031
c3_at 0x6017, 5, mov ecx, strict dword 0x68a654 ; VA=00687034
c3_at 0x601c, 5, mov edx, strict dword 0x688290 ; VA=00687039
c3_at 0x6021, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068703E
c3_at 0x6023, 2, mov esi, dword [eax] ; VA=00687040
c3_at 0x6025, 3, call dword [byte esi + 0x30] ; VA=00687042
c3_at 0x6028, 5, mov ecx, strict dword 0x68a670 ; VA=00687045
c3_at 0x602d, 5, mov edx, strict dword 0x6882c0 ; VA=0068704A
c3_at 0x6032, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068704F
c3_at 0x6034, 2, mov esi, dword [eax] ; VA=00687051
c3_at 0x6036, 3, call dword [byte esi + 0x30] ; VA=00687053
c3_at 0x6039, 5, mov ecx, strict dword 0x68a6b0 ; VA=00687056
c3_at 0x603e, 5, mov edx, strict dword 0x688310 ; VA=0068705B
c3_at 0x6043, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687060
c3_at 0x6045, 2, mov esi, dword [eax] ; VA=00687062
c3_at 0x6047, 3, call dword [byte esi + 0x30] ; VA=00687064
c3_at 0x604a, 5, mov ecx, strict dword 0x68a6f0 ; VA=00687067
c3_at 0x604f, 5, mov edx, strict dword 0x688360 ; VA=0068706C
c3_at 0x6054, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687071
c3_at 0x6056, 2, mov esi, dword [eax] ; VA=00687073
c3_at 0x6058, 3, call dword [byte esi + 0x30] ; VA=00687075
c3_at 0x605b, 5, mov ecx, strict dword 0x68a76c ; VA=00687078
c3_at 0x6060, 5, mov edx, strict dword 0x6883bc ; VA=0068707D
c3_at 0x6065, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687082
c3_at 0x6067, 2, mov esi, dword [eax] ; VA=00687084
c3_at 0x6069, 3, call dword [byte esi + 0x30] ; VA=00687086
c3_at 0x606c, 5, mov ecx, strict dword 0x68a7bc ; VA=00687089
c3_at 0x6071, 5, mov edx, strict dword 0x688410 ; VA=0068708E
c3_at 0x6076, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687093
c3_at 0x6078, 2, mov esi, dword [eax] ; VA=00687095
c3_at 0x607a, 3, call dword [byte esi + 0x30] ; VA=00687097
c3_at 0x607d, 5, mov ecx, strict dword 0x68a810 ; VA=0068709A
c3_at 0x6082, 5, mov edx, strict dword 0x688464 ; VA=0068709F
c3_at 0x6087, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006870A4
c3_at 0x6089, 2, mov esi, dword [eax] ; VA=006870A6
c3_at 0x608b, 3, call dword [byte esi + 0x30] ; VA=006870A8
c3_at 0x608e, 5, mov ecx, strict dword 0x68a864 ; VA=006870AB
c3_at 0x6093, 5, mov edx, strict dword 0x6884c0 ; VA=006870B0
c3_at 0x6098, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006870B5
c3_at 0x609a, 2, mov esi, dword [eax] ; VA=006870B7
c3_at 0x609c, 3, call dword [byte esi + 0x30] ; VA=006870B9
c3_at 0x609f, 5, mov ecx, strict dword 0x68a880 ; VA=006870BC
c3_at 0x60a4, 5, mov edx, strict dword 0x6884f0 ; VA=006870C1
c3_at 0x60a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006870C6
c3_at 0x60ab, 2, mov esi, dword [eax] ; VA=006870C8
c3_at 0x60ad, 3, call dword [byte esi + 0x30] ; VA=006870CA
c3_at 0x60b0, 5, mov ecx, strict dword 0x68a8a8 ; VA=006870CD
c3_at 0x60b5, 5, mov edx, strict dword 0x68852c ; VA=006870D2
c3_at 0x60ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006870D7
c3_at 0x60bc, 2, mov esi, dword [eax] ; VA=006870D9
c3_at 0x60be, 3, call dword [byte esi + 0x30] ; VA=006870DB
c3_at 0x60c1, 5, mov ecx, strict dword 0x68a8cc ; VA=006870DE
c3_at 0x60c6, 5, mov edx, strict dword 0x688588 ; VA=006870E3
c3_at 0x60cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006870E8
c3_at 0x60cd, 2, mov esi, dword [eax] ; VA=006870EA
c3_at 0x60cf, 3, call dword [byte esi + 0x30] ; VA=006870EC
c3_at 0x60d2, 5, mov ecx, strict dword 0x68a8f8 ; VA=006870EF
c3_at 0x60d7, 5, mov edx, strict dword 0x6885f0 ; VA=006870F4
c3_at 0x60dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006870F9
c3_at 0x60de, 2, mov esi, dword [eax] ; VA=006870FB
c3_at 0x60e0, 3, call dword [byte esi + 0x30] ; VA=006870FD
c3_at 0x60e3, 5, mov ecx, strict dword 0x68a93c ; VA=00687100
c3_at 0x60e8, 5, mov edx, strict dword 0x688650 ; VA=00687105
c3_at 0x60ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068710A
c3_at 0x60ef, 2, mov esi, dword [eax] ; VA=0068710C
c3_at 0x60f1, 3, call dword [byte esi + 0x30] ; VA=0068710E
c3_at 0x60f4, 5, mov ecx, strict dword 0x68a964 ; VA=00687111
c3_at 0x60f9, 5, mov edx, strict dword 0x68869c ; VA=00687116
c3_at 0x60fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068711B
c3_at 0x6100, 2, mov esi, dword [eax] ; VA=0068711D
c3_at 0x6102, 3, call dword [byte esi + 0x30] ; VA=0068711F
c3_at 0x6105, 5, mov ecx, strict dword 0x68a98c ; VA=00687122
c3_at 0x610a, 5, mov edx, strict dword 0x6886f8 ; VA=00687127
c3_at 0x610f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068712C
c3_at 0x6111, 2, mov esi, dword [eax] ; VA=0068712E
c3_at 0x6113, 3, call dword [byte esi + 0x30] ; VA=00687130
c3_at 0x6116, 5, mov ecx, strict dword 0x68a9e4 ; VA=00687133
c3_at 0x611b, 5, mov edx, strict dword 0x688754 ; VA=00687138
c3_at 0x6120, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068713D
c3_at 0x6122, 2, mov esi, dword [eax] ; VA=0068713F
c3_at 0x6124, 3, call dword [byte esi + 0x30] ; VA=00687141
c3_at 0x6127, 5, mov ecx, strict dword 0x68aa04 ; VA=00687144
c3_at 0x612c, 5, mov edx, strict dword 0x6887a4 ; VA=00687149
c3_at 0x6131, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068714E
c3_at 0x6133, 2, mov esi, dword [eax] ; VA=00687150
c3_at 0x6135, 3, call dword [byte esi + 0x30] ; VA=00687152
c3_at 0x6138, 5, mov ecx, strict dword 0x68aa40 ; VA=00687155
c3_at 0x613d, 5, mov edx, strict dword 0x688800 ; VA=0068715A
c3_at 0x6142, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068715F
c3_at 0x6144, 2, mov esi, dword [eax] ; VA=00687161
c3_at 0x6146, 3, call dword [byte esi + 0x30] ; VA=00687163
c3_at 0x6149, 5, mov ecx, strict dword 0x68aa98 ; VA=00687166
c3_at 0x614e, 5, mov edx, strict dword 0x688860 ; VA=0068716B
c3_at 0x6153, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687170
c3_at 0x6155, 2, mov esi, dword [eax] ; VA=00687172
c3_at 0x6157, 3, call dword [byte esi + 0x30] ; VA=00687174
c3_at 0x615a, 5, mov ecx, strict dword 0x68ab04 ; VA=00687177
c3_at 0x615f, 5, mov edx, strict dword 0x6888c4 ; VA=0068717C
c3_at 0x6164, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687181
c3_at 0x6166, 2, mov esi, dword [eax] ; VA=00687183
c3_at 0x6168, 3, call dword [byte esi + 0x30] ; VA=00687185
c3_at 0x616b, 5, mov ecx, strict dword 0x68ab2c ; VA=00687188
c3_at 0x6170, 5, mov edx, strict dword 0x688914 ; VA=0068718D
c3_at 0x6175, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687192
c3_at 0x6177, 2, mov esi, dword [eax] ; VA=00687194
c3_at 0x6179, 3, call dword [byte esi + 0x30] ; VA=00687196
c3_at 0x617c, 5, mov ecx, strict dword 0x68ab60 ; VA=00687199
c3_at 0x6181, 5, mov edx, strict dword 0x688978 ; VA=0068719E
c3_at 0x6186, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006871A3
c3_at 0x6188, 2, mov esi, dword [eax] ; VA=006871A5
c3_at 0x618a, 3, call dword [byte esi + 0x30] ; VA=006871A7
c3_at 0x618d, 5, mov ecx, strict dword 0x68abbc ; VA=006871AA
c3_at 0x6192, 5, mov edx, strict dword 0x6889ec ; VA=006871AF
c3_at 0x6197, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006871B4
c3_at 0x6199, 2, mov esi, dword [eax] ; VA=006871B6
c3_at 0x619b, 3, call dword [byte esi + 0x30] ; VA=006871B8
c3_at 0x619e, 5, mov ecx, strict dword 0x68ac18 ; VA=006871BB
c3_at 0x61a3, 5, mov edx, strict dword 0x688a60 ; VA=006871C0
c3_at 0x61a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006871C5
c3_at 0x61aa, 2, mov esi, dword [eax] ; VA=006871C7
c3_at 0x61ac, 3, call dword [byte esi + 0x30] ; VA=006871C9
c3_at 0x61af, 5, mov ecx, strict dword 0x68ac4c ; VA=006871CC
c3_at 0x61b4, 5, mov edx, strict dword 0x688ab8 ; VA=006871D1
c3_at 0x61b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006871D6
c3_at 0x61bb, 2, mov esi, dword [eax] ; VA=006871D8
c3_at 0x61bd, 3, call dword [byte esi + 0x30] ; VA=006871DA
c3_at 0x61c0, 5, mov ecx, strict dword 0x68ac98 ; VA=006871DD
c3_at 0x61c5, 5, mov edx, strict dword 0x688b08 ; VA=006871E2
c3_at 0x61ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006871E7
c3_at 0x61cc, 2, mov esi, dword [eax] ; VA=006871E9
c3_at 0x61ce, 3, call dword [byte esi + 0x30] ; VA=006871EB
c3_at 0x61d1, 5, mov ecx, strict dword 0x68acd8 ; VA=006871EE
c3_at 0x61d6, 5, mov edx, strict dword 0x688b64 ; VA=006871F3
c3_at 0x61db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006871F8
c3_at 0x61dd, 2, mov esi, dword [eax] ; VA=006871FA
c3_at 0x61df, 3, call dword [byte esi + 0x30] ; VA=006871FC
c3_at 0x61e2, 5, mov ecx, strict dword 0x68acf8 ; VA=006871FF
c3_at 0x61e7, 5, mov edx, strict dword 0x688b94 ; VA=00687204
c3_at 0x61ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687209
c3_at 0x61ee, 2, mov esi, dword [eax] ; VA=0068720B
c3_at 0x61f0, 3, call dword [byte esi + 0x30] ; VA=0068720D
c3_at 0x61f3, 5, mov ecx, strict dword 0x68ad64 ; VA=00687210
c3_at 0x61f8, 5, mov edx, strict dword 0x688be8 ; VA=00687215
c3_at 0x61fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068721A
c3_at 0x61ff, 2, mov esi, dword [eax] ; VA=0068721C
c3_at 0x6201, 3, call dword [byte esi + 0x30] ; VA=0068721E
c3_at 0x6204, 5, mov ecx, strict dword 0x68ad90 ; VA=00687221
c3_at 0x6209, 5, mov edx, strict dword 0x688c44 ; VA=00687226
c3_at 0x620e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068722B
c3_at 0x6210, 2, mov esi, dword [eax] ; VA=0068722D
c3_at 0x6212, 3, call dword [byte esi + 0x30] ; VA=0068722F
c3_at 0x6215, 5, mov ecx, strict dword 0x68adc8 ; VA=00687232
c3_at 0x621a, 5, mov edx, strict dword 0x688c98 ; VA=00687237
c3_at 0x621f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068723C
c3_at 0x6221, 2, mov esi, dword [eax] ; VA=0068723E
c3_at 0x6223, 3, call dword [byte esi + 0x30] ; VA=00687240
c3_at 0x6226, 5, mov ecx, strict dword 0x68adfc ; VA=00687243
c3_at 0x622b, 5, mov edx, strict dword 0x688cfc ; VA=00687248
c3_at 0x6230, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068724D
c3_at 0x6232, 2, mov esi, dword [eax] ; VA=0068724F
c3_at 0x6234, 3, call dword [byte esi + 0x30] ; VA=00687251
c3_at 0x6237, 5, mov ecx, strict dword 0x68ae40 ; VA=00687254
c3_at 0x623c, 5, mov edx, strict dword 0x688d50 ; VA=00687259
c3_at 0x6241, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068725E
c3_at 0x6243, 2, mov esi, dword [eax] ; VA=00687260
c3_at 0x6245, 3, call dword [byte esi + 0x30] ; VA=00687262
c3_at 0x6248, 5, mov ecx, strict dword 0x68ae74 ; VA=00687265
c3_at 0x624d, 5, mov edx, strict dword 0x688db8 ; VA=0068726A
c3_at 0x6252, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068726F
c3_at 0x6254, 2, mov esi, dword [eax] ; VA=00687271
c3_at 0x6256, 3, call dword [byte esi + 0x30] ; VA=00687273
c3_at 0x6259, 5, mov ecx, strict dword 0x68ae98 ; VA=00687276
c3_at 0x625e, 5, mov edx, strict dword 0x688dec ; VA=0068727B
c3_at 0x6263, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687280
c3_at 0x6265, 2, mov esi, dword [eax] ; VA=00687282
c3_at 0x6267, 3, call dword [byte esi + 0x30] ; VA=00687284
c3_at 0x626a, 5, mov ecx, strict dword 0x68aec0 ; VA=00687287
c3_at 0x626f, 5, mov edx, strict dword 0x688e2c ; VA=0068728C
c3_at 0x6274, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687291
c3_at 0x6276, 2, mov esi, dword [eax] ; VA=00687293
c3_at 0x6278, 3, call dword [byte esi + 0x30] ; VA=00687295
c3_at 0x627b, 5, mov ecx, strict dword 0x68aef8 ; VA=00687298
c3_at 0x6280, 5, mov edx, strict dword 0x688e7c ; VA=0068729D
c3_at 0x6285, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006872A2
c3_at 0x6287, 2, mov esi, dword [eax] ; VA=006872A4
c3_at 0x6289, 3, call dword [byte esi + 0x30] ; VA=006872A6
c3_at 0x628c, 5, mov ecx, strict dword 0x68af2c ; VA=006872A9
c3_at 0x6291, 5, mov edx, strict dword 0x688ec8 ; VA=006872AE
c3_at 0x6296, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006872B3
c3_at 0x6298, 2, mov esi, dword [eax] ; VA=006872B5
c3_at 0x629a, 3, call dword [byte esi + 0x30] ; VA=006872B7
c3_at 0x629d, 5, mov ecx, strict dword 0x68af74 ; VA=006872BA
c3_at 0x62a2, 5, mov edx, strict dword 0x688f14 ; VA=006872BF
c3_at 0x62a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006872C4
c3_at 0x62a9, 2, mov esi, dword [eax] ; VA=006872C6
c3_at 0x62ab, 3, call dword [byte esi + 0x30] ; VA=006872C8
c3_at 0x62ae, 5, mov ecx, strict dword 0x68afac ; VA=006872CB
c3_at 0x62b3, 5, mov edx, strict dword 0x688f6c ; VA=006872D0
c3_at 0x62b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006872D5
c3_at 0x62ba, 2, mov esi, dword [eax] ; VA=006872D7
c3_at 0x62bc, 3, call dword [byte esi + 0x30] ; VA=006872D9
c3_at 0x62bf, 5, mov ecx, strict dword 0x68afec ; VA=006872DC
c3_at 0x62c4, 5, mov edx, strict dword 0x688fb4 ; VA=006872E1
c3_at 0x62c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006872E6
c3_at 0x62cb, 2, mov esi, dword [eax] ; VA=006872E8
c3_at 0x62cd, 3, call dword [byte esi + 0x30] ; VA=006872EA
c3_at 0x62d0, 5, mov ecx, strict dword 0x68b018 ; VA=006872ED
c3_at 0x62d5, 5, mov edx, strict dword 0x688ff0 ; VA=006872F2
c3_at 0x62da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006872F7
c3_at 0x62dc, 2, mov esi, dword [eax] ; VA=006872F9
c3_at 0x62de, 3, call dword [byte esi + 0x30] ; VA=006872FB
c3_at 0x62e1, 5, mov ecx, strict dword 0x68b030 ; VA=006872FE
c3_at 0x62e6, 5, mov edx, strict dword 0x689028 ; VA=00687303
c3_at 0x62eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687308
c3_at 0x62ed, 2, mov esi, dword [eax] ; VA=0068730A
c3_at 0x62ef, 3, call dword [byte esi + 0x30] ; VA=0068730C
c3_at 0x62f2, 5, mov ecx, strict dword 0x68b040 ; VA=0068730F
c3_at 0x62f7, 5, mov edx, strict dword 0x68905c ; VA=00687314
c3_at 0x62fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687319
c3_at 0x62fe, 2, mov esi, dword [eax] ; VA=0068731B
c3_at 0x6300, 3, call dword [byte esi + 0x30] ; VA=0068731D
c3_at 0x6303, 5, mov ecx, strict dword 0x68b060 ; VA=00687320
c3_at 0x6308, 5, mov edx, strict dword 0x6890a0 ; VA=00687325
c3_at 0x630d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068732A
c3_at 0x630f, 2, mov esi, dword [eax] ; VA=0068732C
c3_at 0x6311, 3, call dword [byte esi + 0x30] ; VA=0068732E
c3_at 0x6314, 5, mov ecx, strict dword 0x68b074 ; VA=00687331
c3_at 0x6319, 5, mov edx, strict dword 0x6890cc ; VA=00687336
c3_at 0x631e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068733B
c3_at 0x6320, 2, mov esi, dword [eax] ; VA=0068733D
c3_at 0x6322, 3, call dword [byte esi + 0x30] ; VA=0068733F
c3_at 0x6325, 5, mov ecx, strict dword 0x68b088 ; VA=00687342
c3_at 0x632a, 5, mov edx, strict dword 0x6890f4 ; VA=00687347
c3_at 0x632f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068734C
c3_at 0x6331, 2, mov esi, dword [eax] ; VA=0068734E
c3_at 0x6333, 3, call dword [byte esi + 0x30] ; VA=00687350
c3_at 0x6336, 5, mov ecx, strict dword 0x68b09c ; VA=00687353
c3_at 0x633b, 5, mov edx, strict dword 0x68911c ; VA=00687358
c3_at 0x6340, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068735D
c3_at 0x6342, 2, mov esi, dword [eax] ; VA=0068735F
c3_at 0x6344, 3, call dword [byte esi + 0x30] ; VA=00687361
c3_at 0x6347, 5, mov ecx, strict dword 0x68b0b0 ; VA=00687364
c3_at 0x634c, 5, mov edx, strict dword 0x689150 ; VA=00687369
c3_at 0x6351, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068736E
c3_at 0x6353, 2, mov esi, dword [eax] ; VA=00687370
c3_at 0x6355, 3, call dword [byte esi + 0x30] ; VA=00687372
c3_at 0x6358, 5, mov ecx, strict dword 0x68b0c4 ; VA=00687375
c3_at 0x635d, 5, mov edx, strict dword 0x68917c ; VA=0068737A
c3_at 0x6362, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068737F
c3_at 0x6364, 2, mov esi, dword [eax] ; VA=00687381
c3_at 0x6366, 3, call dword [byte esi + 0x30] ; VA=00687383
c3_at 0x6369, 5, mov ecx, strict dword 0x68b0e4 ; VA=00687386
c3_at 0x636e, 5, mov edx, strict dword 0x6891c0 ; VA=0068738B
c3_at 0x6373, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687390
c3_at 0x6375, 2, mov esi, dword [eax] ; VA=00687392
c3_at 0x6377, 3, call dword [byte esi + 0x30] ; VA=00687394
c3_at 0x637a, 5, mov ecx, strict dword 0x68b104 ; VA=00687397
c3_at 0x637f, 5, mov edx, strict dword 0x689208 ; VA=0068739C
c3_at 0x6384, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006873A1
c3_at 0x6386, 2, mov esi, dword [eax] ; VA=006873A3
c3_at 0x6388, 3, call dword [byte esi + 0x30] ; VA=006873A5
c3_at 0x638b, 5, mov ecx, strict dword 0x68b124 ; VA=006873A8
c3_at 0x6390, 5, mov edx, strict dword 0x68924c ; VA=006873AD
c3_at 0x6395, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006873B2
c3_at 0x6397, 2, mov esi, dword [eax] ; VA=006873B4
c3_at 0x6399, 3, call dword [byte esi + 0x30] ; VA=006873B6
c3_at 0x639c, 5, mov ecx, strict dword 0x68b144 ; VA=006873B9
c3_at 0x63a1, 5, mov edx, strict dword 0x689290 ; VA=006873BE
c3_at 0x63a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006873C3
c3_at 0x63a8, 2, mov esi, dword [eax] ; VA=006873C5
c3_at 0x63aa, 3, call dword [byte esi + 0x30] ; VA=006873C7
c3_at 0x63ad, 5, mov ecx, strict dword 0x68b164 ; VA=006873CA
c3_at 0x63b2, 5, mov edx, strict dword 0x6892d4 ; VA=006873CF
c3_at 0x63b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006873D4
c3_at 0x63b9, 2, mov esi, dword [eax] ; VA=006873D6
c3_at 0x63bb, 3, call dword [byte esi + 0x30] ; VA=006873D8
c3_at 0x63be, 5, mov ecx, strict dword 0x68b184 ; VA=006873DB
c3_at 0x63c3, 5, mov edx, strict dword 0x689318 ; VA=006873E0
c3_at 0x63c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006873E5
c3_at 0x63ca, 2, mov esi, dword [eax] ; VA=006873E7
c3_at 0x63cc, 3, call dword [byte esi + 0x30] ; VA=006873E9
c3_at 0x63cf, 5, mov ecx, strict dword 0x68b1a4 ; VA=006873EC
c3_at 0x63d4, 5, mov edx, strict dword 0x689358 ; VA=006873F1
c3_at 0x63d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006873F6
c3_at 0x63db, 2, mov esi, dword [eax] ; VA=006873F8
c3_at 0x63dd, 3, call dword [byte esi + 0x30] ; VA=006873FA
c3_at 0x63e0, 5, mov ecx, strict dword 0x68b1b8 ; VA=006873FD
c3_at 0x63e5, 5, mov edx, strict dword 0x689388 ; VA=00687402
c3_at 0x63ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687407
c3_at 0x63ec, 2, mov esi, dword [eax] ; VA=00687409
c3_at 0x63ee, 3, call dword [byte esi + 0x30] ; VA=0068740B
c3_at 0x63f1, 5, mov ecx, strict dword 0x68b1cc ; VA=0068740E
c3_at 0x63f6, 5, mov edx, strict dword 0x6893b8 ; VA=00687413
c3_at 0x63fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687418
c3_at 0x63fd, 2, mov esi, dword [eax] ; VA=0068741A
c3_at 0x63ff, 3, call dword [byte esi + 0x30] ; VA=0068741C
c3_at 0x6402, 5, mov ecx, strict dword 0x68b1e0 ; VA=0068741F
c3_at 0x6407, 5, mov edx, strict dword 0x6893e8 ; VA=00687424
c3_at 0x640c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687429
c3_at 0x640e, 2, mov esi, dword [eax] ; VA=0068742B
c3_at 0x6410, 3, call dword [byte esi + 0x30] ; VA=0068742D
c3_at 0x6413, 5, mov ecx, strict dword 0x68b1f8 ; VA=00687430
c3_at 0x6418, 5, mov edx, strict dword 0x68941c ; VA=00687435
c3_at 0x641d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068743A
c3_at 0x641f, 2, mov esi, dword [eax] ; VA=0068743C
c3_at 0x6421, 3, call dword [byte esi + 0x30] ; VA=0068743E
c3_at 0x6424, 5, mov ecx, strict dword 0x68b240 ; VA=00687441
c3_at 0x6429, 5, mov edx, strict dword 0x689460 ; VA=00687446
c3_at 0x642e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068744B
c3_at 0x6430, 2, mov esi, dword [eax] ; VA=0068744D
c3_at 0x6432, 3, call dword [byte esi + 0x30] ; VA=0068744F
c3_at 0x6435, 5, mov ecx, strict dword 0x68b2e0 ; VA=00687452
c3_at 0x643a, 5, mov edx, strict dword 0x68948c ; VA=00687457
c3_at 0x643f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068745C
c3_at 0x6441, 2, mov esi, dword [eax] ; VA=0068745E
c3_at 0x6443, 3, call dword [byte esi + 0x30] ; VA=00687460
c3_at 0x6446, 5, mov ecx, strict dword 0x68b2f4 ; VA=00687463
c3_at 0x644b, 5, mov edx, strict dword 0x6894c0 ; VA=00687468
c3_at 0x6450, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068746D
c3_at 0x6452, 2, mov esi, dword [eax] ; VA=0068746F
c3_at 0x6454, 3, call dword [byte esi + 0x30] ; VA=00687471
c3_at 0x6457, 5, mov ecx, strict dword 0x68b310 ; VA=00687474
c3_at 0x645c, 5, mov edx, strict dword 0x689500 ; VA=00687479
c3_at 0x6461, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068747E
c3_at 0x6463, 2, mov esi, dword [eax] ; VA=00687480
c3_at 0x6465, 3, call dword [byte esi + 0x30] ; VA=00687482
c3_at 0x6468, 5, mov ecx, strict dword 0x68b32c ; VA=00687485
c3_at 0x646d, 5, mov edx, strict dword 0x68952c ; VA=0068748A
c3_at 0x6472, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068748F
c3_at 0x6474, 2, mov esi, dword [eax] ; VA=00687491
c3_at 0x6476, 3, call dword [byte esi + 0x30] ; VA=00687493
c3_at 0x6479, 5, mov ecx, strict dword 0x68b348 ; VA=00687496
c3_at 0x647e, 5, mov edx, strict dword 0x689564 ; VA=0068749B
c3_at 0x6483, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006874A0
c3_at 0x6485, 2, mov esi, dword [eax] ; VA=006874A2
c3_at 0x6487, 3, call dword [byte esi + 0x30] ; VA=006874A4
c3_at 0x648a, 5, mov ecx, strict dword 0x68b384 ; VA=006874A7
c3_at 0x648f, 5, mov edx, strict dword 0x6895c8 ; VA=006874AC
c3_at 0x6494, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006874B1
c3_at 0x6496, 2, mov esi, dword [eax] ; VA=006874B3
c3_at 0x6498, 3, call dword [byte esi + 0x30] ; VA=006874B5
c3_at 0x649b, 5, mov ecx, strict dword 0x68b3ac ; VA=006874B8
c3_at 0x64a0, 5, mov edx, strict dword 0x689608 ; VA=006874BD
c3_at 0x64a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006874C2
c3_at 0x64a7, 2, mov esi, dword [eax] ; VA=006874C4
c3_at 0x64a9, 3, call dword [byte esi + 0x30] ; VA=006874C6
c3_at 0x64ac, 5, mov ecx, strict dword 0x68b3f0 ; VA=006874C9
c3_at 0x64b1, 5, mov edx, strict dword 0x68968c ; VA=006874CE
c3_at 0x64b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006874D3
c3_at 0x64b8, 2, mov esi, dword [eax] ; VA=006874D5
c3_at 0x64ba, 3, call dword [byte esi + 0x30] ; VA=006874D7
c3_at 0x64bd, 5, mov ecx, strict dword 0x68b418 ; VA=006874DA
c3_at 0x64c2, 5, mov edx, strict dword 0x6896d8 ; VA=006874DF
c3_at 0x64c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006874E4
c3_at 0x64c9, 2, mov esi, dword [eax] ; VA=006874E6
c3_at 0x64cb, 3, call dword [byte esi + 0x30] ; VA=006874E8
c3_at 0x64ce, 5, mov ecx, strict dword 0x68b444 ; VA=006874EB
c3_at 0x64d3, 5, mov edx, strict dword 0x689724 ; VA=006874F0
c3_at 0x64d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006874F5
c3_at 0x64da, 2, mov esi, dword [eax] ; VA=006874F7
c3_at 0x64dc, 3, call dword [byte esi + 0x30] ; VA=006874F9
c3_at 0x64df, 5, mov ecx, strict dword 0x68b46c ; VA=006874FC
c3_at 0x64e4, 5, mov edx, strict dword 0x689770 ; VA=00687501
c3_at 0x64e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687506
c3_at 0x64eb, 2, mov esi, dword [eax] ; VA=00687508
c3_at 0x64ed, 3, call dword [byte esi + 0x30] ; VA=0068750A
c3_at 0x64f0, 5, mov ecx, strict dword 0x68b494 ; VA=0068750D
c3_at 0x64f5, 5, mov edx, strict dword 0x6897bc ; VA=00687512
c3_at 0x64fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687517
c3_at 0x64fc, 2, mov esi, dword [eax] ; VA=00687519
c3_at 0x64fe, 3, call dword [byte esi + 0x30] ; VA=0068751B
c3_at 0x6501, 5, mov ecx, strict dword 0x68b5fc ; VA=0068751E
c3_at 0x6506, 5, mov edx, strict dword 0x689828 ; VA=00687523
c3_at 0x650b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687528
c3_at 0x650d, 2, mov esi, dword [eax] ; VA=0068752A
c3_at 0x650f, 3, call dword [byte esi + 0x30] ; VA=0068752C
c3_at 0x6512, 5, mov ecx, strict dword 0x68b65c ; VA=0068752F
c3_at 0x6517, 5, mov edx, strict dword 0x689878 ; VA=00687534
c3_at 0x651c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00687539
c3_at 0x651e, 2, mov esi, dword [eax] ; VA=0068753B
c3_at 0x6520, 3, call dword [byte esi + 0x30] ; VA=0068753D
c3_at 0x6523, 5, mov ecx, strict dword 0x68b6cc ; VA=00687540
c3_at 0x6528, 5, mov edx, strict dword 0x6898c4 ; VA=00687545
c3_at 0x652d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068754A
c3_at 0x652f, 2, mov esi, dword [eax] ; VA=0068754C
c3_at 0x6531, 3, call dword [byte esi + 0x30] ; VA=0068754E
c3_at 0x6534, 5, mov ecx, strict dword 0x68b6fc ; VA=00687551
c3_at 0x6539, 5, mov edx, strict dword 0x68990c ; VA=00687556
c3_at 0x653e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068755B
c3_at 0x6540, 2, mov esi, dword [eax] ; VA=0068755D
c3_at 0x6542, 3, call dword [byte esi + 0x30] ; VA=0068755F
c3_at 0x6545, 5, mov ecx, strict dword 0x68b72c ; VA=00687562
c3_at 0x654a, 5, mov edx, strict dword 0x689954 ; VA=00687567
c3_at 0x654f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068756C
c3_at 0x6551, 2, mov ebx, dword [eax] ; VA=0068756E
c3_at 0x6553, 3, call dword [byte ebx + 0x30] ; VA=00687570
c3_at 0x6556, 2, mov al, strict byte 1 ; VA=00687573
c3_at 0x6558, 1, pop esi ; VA=00687575
c3_at 0x6559, 1, pop ebx ; VA=00687576
c3_at 0x655a, 1, ret ; VA=00687577
; Script API declaration C3ScriptWorld.RegisterMapValues[0], VA 00687578..006875BE
    dd -1, 61
    db `procedure SetMapValue(const key: String; const value: String)`
    db 0
opaque 0x65a1, 0x2869be, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[1], VA 006875C0..006875F9
    dd -1, 48
    db ` function GetMapValue(const key: String): String`
    db 0
opaque 0x65dc, 0x2869f9, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[2], VA 006875FC..00687640
    dd -1, 59
    db `procedure SetMapIntValue(const key: String; value: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[3], VA 00687640..0068767D
    dd -1, 52
    db ` function GetMapIntValue(const key: String): Integer`
    db 0
opaque 0x6660, 0x286a7d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[4], VA 00687680..006876C4
    dd -1, 59
    db `procedure SetMapFloatValue(const key: String; value: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[5], VA 006876C4..00687701
    dd -1, 52
    db ` function GetMapFloatValue(const key: String): Float`
    db 0
opaque 0x66e4, 0x286b01, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[6], VA 00687704..00687742
    dd -1, 53
    db ` function GetMapBoolValue(const key: String): Boolean`
    db 0
opaque 0x6725, 0x286b42, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[7], VA 00687744..00687789
    dd -1, 60
    db `procedure SetMapBoolValue(const key: String; value: Boolean)`
    db 0
opaque 0x676c, 0x286b89, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[8], VA 0068778C..006877D2
    dd -1, 61
    db `procedure SetMapValueInd(index: Integer; const value: String)`
    db 0
opaque 0x67b5, 0x286bd2, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[9], VA 006877D4..0068780D
    dd -1, 48
    db ` function GetMapValueInd(index: Integer): String`
    db 0
opaque 0x67f0, 0x286c0d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[10], VA 00687810..0068784D
    dd -1, 52
    db ` function GetMapIntValueInd(index: Integer): Integer`
    db 0
opaque 0x6830, 0x286c4d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[11], VA 00687850..00687894
    dd -1, 59
    db `procedure SetMapIntValueInd(index: Integer; value: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[12], VA 00687894..006878D1
    dd -1, 52
    db ` function GetMapFloatValueInd(index: Integer): Float`
    db 0
opaque 0x68b4, 0x286cd1, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[13], VA 006878D4..00687918
    dd -1, 59
    db `procedure SetMapFloatValueInd(index: Integer; value: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[14], VA 00687918..00687956
    dd -1, 53
    db ` function GetMapBoolValueInd(index: Integer): Boolean`
    db 0
opaque 0x6939, 0x286d56, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[15], VA 00687958..0068799D
    dd -1, 60
    db `procedure SetMapBoolValueInd(index: Integer; value: Boolean)`
    db 0
opaque 0x6980, 0x286d9d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[16], VA 006879A0..006879D7
    dd -1, 46
    db `procedure MapExecuteState(const state: String)`
    db 0
opaque 0x69ba, 0x286dd7, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[17], VA 006879D8..006879FF
    dd -1, 30
    db `procedure MapClearStateMachine`
    db 0
opaque 0x69e2, 0x286dff, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[18], VA 00687A00..00687A21
    dd -1, 24
    db `procedure MapClearStates`
    db 0
opaque 0x6a04, 0x286e21, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[19], VA 00687A24..00687A57
    dd -1, 42
    db `procedure MapStateAdd(const state: String)`
    db 0
opaque 0x6a3a, 0x286e57, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[20], VA 00687A58..00687A9E
    dd -1, 61
    db `procedure MapStateAddCodeLine(const state, codeline : String)`
    db 0
opaque 0x6a81, 0x286e9e, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[21], VA 00687AA0..00687AD7
    dd -1, 46
    db `procedure MapSetInitState(const state: String)`
    db 0
opaque 0x6aba, 0x286ed7, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[22], VA 00687AD8..00687B03
    dd -1, 34
    db ` function MapGetInitState : String`
    db 0
opaque 0x6ae6, 0x286f03, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[23], VA 00687B04..00687B3C
    dd -1, 47
    db `procedure MapSetSaveState(const state : String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[24], VA 00687B3C..00687B67
    dd -1, 34
    db ` function MapGetSaveState : String`
    db 0
opaque 0x6b4a, 0x286f67, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[25], VA 00687B68..00687BA0
    dd -1, 47
    db `procedure MapSetLoadState(const state : String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[26], VA 00687BA0..00687BCB
    dd -1, 34
    db ` function MapGetLoadState : String`
    db 0
opaque 0x6bae, 0x286fcb, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[27], VA 00687BCC..00687C08
    dd -1, 51
    db `procedure MapSetLoadFullState(const state : String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[28], VA 00687C08..00687C37
    dd -1, 38
    db ` function MapGetLoadFullState : String`
    db 0
opaque 0x6c1a, 0x287037, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[29], VA 00687C38..00687C77
    dd -1, 54
    db `procedure MapSetStateMachineStore(const val : Boolean)`
    db 0
opaque 0x6c5a, 0x287077, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[30], VA 00687C78..00687CAC
    dd -1, 43
    db ` function MapGetStateMachineStore : Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[31], VA 00687CAC..00687CE4
    dd -1, 47
    db `procedure MapSetStackStore(const val : Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[32], VA 00687CE4..00687D11
    dd -1, 36
    db ` function MapGetStackStore : Boolean`
    db 0
opaque 0x6cf4, 0x287111, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[33], VA 00687D14..00687D53
    dd -1, 54
    db `procedure MapSetStateMachineReset(const val : Boolean)`
    db 0
opaque 0x6d36, 0x287153, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[34], VA 00687D54..00687D88
    dd -1, 43
    db ` function MapGetStateMachineReset : Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[35], VA 00687D88..00687DC5
    dd -1, 52
    db `procedure MapSetInfoStructStore(const val : Boolean)`
    db 0
opaque 0x6da8, 0x2871c5, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[36], VA 00687DC8..00687DFA
    dd -1, 41
    db ` function MapGetInfoStructStore : Boolean`
    db 0
opaque 0x6ddd, 0x2871fa, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[37], VA 00687DFC..00687E39
    dd -1, 52
    db `procedure MapSetInfoStructReset(const val : Boolean)`
    db 0
opaque 0x6e1c, 0x287239, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[38], VA 00687E3C..00687E6E
    dd -1, 41
    db ` function MapGetInfoStructReset : Boolean`
    db 0
opaque 0x6e51, 0x28726e, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[39], VA 00687E70..00687EA5
    dd -1, 44
    db ` function MapGetInitMachineFileName : String`
    db 0
opaque 0x6e88, 0x2872a5, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[40], VA 00687EA8..00687ECE
    dd -1, 29
    db `procedure MapGenerateUniqueId`
    db 0
opaque 0x6eb1, 0x2872ce, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[41], VA 00687ED0..00687EFA
    dd -1, 33
    db ` function GetMapUniqueId : String`
    db 0
opaque 0x6edd, 0x2872fa, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[42], VA 00687EFC..00687F4D
    dd -1, 72
    db ` function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer`
    db 0
opaque 0x6f30, 0x28734d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[43], VA 00687F50..00687FB8
    dd -1, 95
    db ` function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers: Boolean): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[44], VA 00687FB8..00688019
    dd -1, 88
    db `procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round : Boolean)`
    db 0
opaque 0x6ffc, 0x287419, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[45], VA 0068801C..0068806D
    dd -1, 72
    db `procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer)`
    db 0
opaque 0x7050, 0x28746d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[46], VA 00688070..006880CB
    dd -1, 82
    db `procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer)`
    db 0
opaque 0x70ae, 0x2874cb, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[47], VA 006880CC..00688103
    dd -1, 46
    db `procedure MapSetCustomMaskSize(w, h : Integer)`
    db 0
opaque 0x70e6, 0x287503, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[48], VA 00688104..00688149
    dd -1, 60
    db `procedure MapSetCustomMaskItem(x, y : Integer; val: Boolean)`
    db 0
opaque 0x712c, 0x287549, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[49], VA 0068814C..00688186
    dd -1, 49
    db `procedure ClearTrackNodeList(const group: String)`
    db 0
opaque 0x7169, 0x287586, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[50], VA 00688188..006881F5
    dd -1, 100
    db ` function AddTrackNode(const group: String; const x, y, z : Float; const alayer : Integer) : Integer`
    db 0
opaque 0x71d8, 0x2875f5, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[51], VA 006881F8..00688287
    dd -1, 134
    db ` function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const alayer : Integer; const checkpos : Boolean) : Integer`
    db 0
opaque 0x726a, 0x287687, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[52], VA 00688288..006882B6
    dd -1, 37
    db ` function GetTrackNodeCount : Integer`
    db 0
opaque 0x7299, 0x2876b6, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[53], VA 006882B8..00688305
    dd -1, 68
    db ` function GetTrackNodeHandleByIndex(const index : Integer) : Integer`
    db 0
opaque 0x72e8, 0x287705, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[54], VA 00688308..00688358
    dd -1, 71
    db ` function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[55], VA 00688358..006883B2
    dd -1, 81
    db `procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float)`
    db 0
opaque 0x7395, 0x2877b2, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[56], VA 006883B4..00688407
    dd -1, 74
    db ` function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer`
    db 0
opaque 0x73ea, 0x287807, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[57], VA 00688408..0068845A
    dd -1, 73
    db `procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)`
    db 0
opaque 0x743d, 0x28785a, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[58], VA 0068845C..006884B5
    dd -1, 80
    db `procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)`
    db 0
opaque 0x7498, 0x2878b5, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[59], VA 006884B8..006884E6
    dd -1, 37
    db `procedure ReflectTrackNodeConnections`
    db 0
opaque 0x74c9, 0x2878e6, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[60], VA 006884E8..00688524
    dd -1, 51
    db `procedure BreakConnectionsByTrackNodes(dist: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[61], VA 00688524..0068857E
    dd -1, 81
    db ` function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer`
    db 0
opaque 0x7561, 0x28797e, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[62], VA 00688580..006885E8
    dd -1, 95
    db ` function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer) : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[63], VA 006885E8..00688646
    dd -1, 85
    db `procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)`
    db 0
opaque 0x7629, 0x287a46, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[64], VA 00688648..00688693
    dd -1, 66
    db ` function GetLayerTrackNodesCount(const layer : Integer) : Integer`
    db 0
opaque 0x7676, 0x287a93, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[65], VA 00688694..006886EF
    dd -1, 82
    db ` function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer`
    db 0
opaque 0x76d2, 0x287aef, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[66], VA 006886F0..0068874B
    dd -1, 82
    db ` function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean`
    db 0
opaque 0x772e, 0x287b4b, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[67], VA 0068874C..0068879B
    dd -1, 70
    db ` function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer`
    db 0
opaque 0x777e, 0x287b9b, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[68], VA 0068879C..006887F6
    dd -1, 81
    db `procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float)`
    db 0
opaque 0x77d9, 0x287bf6, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[69], VA 006887F8..00688855
    dd -1, 84
    db ` function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean`
    db 0
opaque 0x7838, 0x287c55, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[70], VA 00688858..006888B9
    dd -1, 88
    db ` function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean`
    db 0
opaque 0x789c, 0x287cb9, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[71], VA 006888BC..00688909
    dd -1, 68
    db ` function GetTrackNodesCountByGroup(const agroup : String) : Integer`
    db 0
opaque 0x78ec, 0x287d09, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[72], VA 0068890C..0068896E
    dd -1, 89
    db `procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded : Boolean)`
    db 0
opaque 0x7951, 0x287d6e, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[73], VA 00688970..006889E1
    dd -1, 104
    db `procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx, posy, posz : Float)`
    db 0
opaque 0x79c4, 0x287de1, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[74], VA 006889E4..00688A56
    dd -1, 105
    db `procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx, diry, dirz : Float)`
    db 0
opaque 0x7a39, 0x287e56, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[75], VA 00688A58..00688AAF
    dd -1, 78
    db `procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float)`
    db 0
opaque 0x7a92, 0x287eaf, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[76], VA 00688AB0..00688AFE
    dd -1, 69
    db ` function GetTrackNodeNameByHandle(const tnhandle : Integer) : String`
    db 0
opaque 0x7ae1, 0x287efe, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[77], VA 00688B00..00688B5B
    dd -1, 82
    db `procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String)`
    db 0
opaque 0x7b3e, 0x287f5b, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[78], VA 00688B5C..00688B8C
    dd -1, 39
    db ` function GetTrackNodeTPCount : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[79], VA 00688B8C..00688BDF
    dd -1, 74
    db `procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float)`
    db 0
opaque 0x7bc2, 0x287fdf, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[80], VA 00688BE0..00688C3B
    dd -1, 82
    db ` function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer`
    db 0
opaque 0x7c1e, 0x28803b, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[81], VA 00688C3C..00688C8E
    dd -1, 73
    db ` function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean`
    db 0
opaque 0x7c71, 0x28808e, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[82], VA 00688C90..00688CF2
    dd -1, 89
    db `procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled : Boolean)`
    db 0
opaque 0x7cd5, 0x2880f2, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[83], VA 00688CF4..00688D47
    dd -1, 74
    db ` function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float`
    db 0
opaque 0x7d2a, 0x288147, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[84], VA 00688D48..00688DAE
    dd -1, 93
    db `procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor : Float)`
    db 0
opaque 0x7d91, 0x2881ae, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[85], VA 00688DB0..00688DE1
    dd -1, 40
    db ` function GetTrackNodePathLength : Float`
    db 0
opaque 0x7dc4, 0x2881e1, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[86], VA 00688DE4..00688E24
    dd -1, 55
    db `procedure DeleteTrackNodeByIndex(const index : Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[87], VA 00688E24..00688E74
    dd -1, 71
    db ` function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[88], VA 00688E74..00688EBD
    dd -1, 64
    db ` function GetTrackNodeIndexByName(const name : String) : Integer`
    db 0
opaque 0x7ea0, 0x2882bd, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[89], VA 00688EC0..00688F0A
    dd -1, 65
    db ` function GetTrackNodeNameByIndex(const index : Integer) : String`
    db 0
opaque 0x7eed, 0x28830a, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[90], VA 00688F0C..00688F62
    dd -1, 77
    db `procedure SetTrackNodeNameByIndex(const index : Integer; const name : String)`
    db 0
opaque 0x7f45, 0x288362, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[91], VA 00688F64..00688FAA
    dd -1, 61
    db ` function GetOrCreateTrackNodeList(index : Integer) : Integer`
    db 0
opaque 0x7f8d, 0x2883aa, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[92], VA 00688FAC..00688FE6
    dd -1, 49
    db `procedure SetActiveTrackNodeList(index : Integer)`
    db 0
opaque 0x7fc9, 0x2883e6, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[93], VA 00688FE8..00689020
    dd -1, 47
    db ` function GetActiveTrackNodeListIndex : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[94], VA 00689020..00689054
    dd -1, 43
    db ` function GetMapInitMachineHandle : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[95], VA 00689054..00689095
    dd -1, 56
    db `procedure MapInitMachineLoadFromFile(const val : String)`
    db 0
opaque 0x8078, 0x288495, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[96], VA 00689098..006890C2
    dd -1, 33
    db `procedure PathDataThreadTerminate`
    db 0
opaque 0x80a5, 0x2884c2, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[97], VA 006890C4..006890EB
    dd -1, 30
    db `procedure PathDataThreadResume`
    db 0
opaque 0x80ce, 0x2884eb, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[98], VA 006890EC..00689114
    dd -1, 31
    db `procedure PathDataThreadSuspend`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[99], VA 00689114..00689148
    dd -1, 43
    db ` function PathDataThreadSuspended : Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[100], VA 00689148..00689172
    dd -1, 33
    db `procedure PathDataThreadSafeClean`
    db 0
opaque 0x8155, 0x288572, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[101], VA 00689174..006891B7
    dd -1, 58
    db `procedure PathDataThreadDeltaPriority(const val : Integer)`
    db 0
opaque 0x819a, 0x2885b7, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[102], VA 006891B8..006891FD
    dd -1, 60
    db `procedure PathDataThreadDynamicPriority(const val : Boolean)`
    db 0
opaque 0x81e0, 0x2885fd, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[103], VA 00689200..00689244
    dd -1, 59
    db `procedure PathDataThreadStaticPriority(const val : Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[104], VA 00689244..00689285
    dd -1, 56
    db `procedure PathDataThreadMinPriority(const val : Integer)`
    db 0
opaque 0x8268, 0x288685, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[105], VA 00689288..006892C9
    dd -1, 56
    db `procedure PathDataThreadMaxPriority(const val : Integer)`
    db 0
opaque 0x82ac, 0x2886c9, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[106], VA 006892CC..0068930D
    dd -1, 56
    db `procedure PathDataThreadSleepLength(const val : Integer)`
    db 0
opaque 0x82f0, 0x28870d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[107], VA 00689310..0068934F
    dd -1, 54
    db `procedure PathDataThreadSleepStep(const val : Integer)`
    db 0
opaque 0x8332, 0x28874f, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[108], VA 00689350..00689380
    dd -1, 39
    db ` function PathDataThreadCount : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[109], VA 00689380..006893AD
    dd -1, 36
    db ` function MapUniqIdCounter : Integer`
    db 0
opaque 0x8390, 0x2887ad, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[110], VA 006893B0..006893DD
    dd -1, 36
    db ` function MapUniqNullIndex : Integer`
    db 0
opaque 0x83c0, 0x2887dd, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[111], VA 006893E0..00689411
    dd -1, 40
    db ` function MapUniqueGOListCount : Integer`
    db 0
opaque 0x83f4, 0x288811, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[112], VA 00689414..00689458
    dd -1, 59
    db ` function MapUniqueGOListByIndex(index : Integer) : Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[113], VA 00689458..00689484
    dd -1, 35
    db ` function GetMapNextUniqId: Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[114], VA 00689484..006894B6
    dd -1, 41
    db ` function GetMapUseUniqNullIndex: Boolean`
    db 0
opaque 0x8499, 0x2888b6, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[115], VA 006894B8..006894F5
    dd -1, 52
    db `procedure SetMapUseUniqNullIndex(const val: Boolean)`
    db 0
opaque 0x84d8, 0x2888f5, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[116], VA 006894F8..00689524
    dd -1, 35
    db `procedure MapAngleCollisionTagClear`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[117], VA 00689524..0068955A
    dd -1, 45
    db ` function MapAngleCollisionTagCount : Integer`
    db 0
opaque 0x853d, 0x28895a, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[118], VA 0068955C..006895BD
    dd -1, 88
    db ` function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) : Integer`
    db 0
opaque 0x85a0, 0x2889bd, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[119], VA 006895C0..006895FE
    dd -1, 53
    db `procedure MapAngleCollisionTagDelete(index : Integer)`
    db 0
opaque 0x85e1, 0x2889fe, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[120], VA 00689600..00689683
    dd -1, 122
    db `procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var endangle : Float; var tag : Integer)`
    db 0
opaque 0x8666, 0x288a83, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[121], VA 00689684..006896CD
    dd -1, 64
    db ` function GetMapAngleCollisionTagExists(tag : Integer) : Boolean`
    db 0
opaque 0x86b0, 0x288acd, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[122], VA 006896D0..0068971A
    dd -1, 65
    db ` function GetMapAngleCollisionTagByAngle(angle : Float) : Integer`
    db 0
opaque 0x86fd, 0x288b1a, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[123], VA 0068971C..00689768
    dd -1, 67
    db `procedure MapAngleCollisionTagLoadFromFile(const filename : String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterMapValues[124], VA 00689768..006897B2
    dd -1, 65
    db `procedure MapAngleCollisionTagSaveToFile(const filename : String)`
    db 0
opaque 0x8795, 0x288bb2, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[125], VA 006897B4..0068981E
    dd -1, 97
    db ` function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap : Boolean) : Integer`
    db 0
opaque 0x8801, 0x288c1e, 0x2
; Script API declaration C3ScriptWorld.RegisterMapValues[126], VA 00689820..0068986D
    dd -1, 68
    db ` function MapGetTileBlockByTileIndex(const index : Integer) : String`
    db 0
opaque 0x8850, 0x288c6d, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[127], VA 00689870..006898BB
    dd -1, 66
    db ` function MapGetTileIndexByTileBlock(const tile : String): Integer`
    db 0
opaque 0x889e, 0x288cbb, 0x1
; Script API declaration C3ScriptWorld.RegisterMapValues[128], VA 006898BC..00689901
    dd -1, 60
    db ` function MapGetAngleByAxisX(const x, z, dx : Float) : Float`
    db 0
opaque 0x88e4, 0x288d01, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[129], VA 00689904..00689949
    dd -1, 60
    db ` function MapGetAngleByAxisZ(const x, z, dz : Float) : Float`
    db 0
opaque 0x892c, 0x288d49, 0x3
; Script API declaration C3ScriptWorld.RegisterMapValues[130], VA 0068994C..00689991
    dd -1, 60
    db `procedure NewMap(const awidth, aheight, atilebrush: Integer)`
    db 0
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00686CBC before SetMapValue
c3_at 0x8977, 1, push ebp ; VA=00689994
c3_at 0x8978, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689995
c3_at 0x897a, 5, call near 0x705944 ; VA=00689997
c3_at 0x897f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068999C
c3_at 0x8982, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068999F
c3_at 0x8985, 3, mov eax, dword [byte eax + 0x58] ; VA=006899A2
c3_at 0x8988, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006899A5
c3_at 0x898b, 3, mov edx, dword [byte ebp + 8] ; VA=006899A8
c3_at 0x898e, 5, call near 0x863fd0 ; VA=006899AB
c3_at 0x8993, 1, pop ebp ; VA=006899B0
c3_at 0x8994, 3, ret 8 ; VA=006899B1
c3_at 0x8997, 1, push ebp ; VA=006899B4
c3_at 0x8998, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006899B5
c3_at 0x899a, 5, call near 0x705944 ; VA=006899B7
c3_at 0x899f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006899BC
c3_at 0x89a2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006899BF
c3_at 0x89a5, 3, mov eax, dword [byte eax + 0x58] ; VA=006899C2
c3_at 0x89a8, 3, mov ecx, dword [byte ebp + 8] ; VA=006899C5
c3_at 0x89ab, 3, mov edx, dword [byte ebp + 0xc] ; VA=006899C8
c3_at 0x89ae, 5, call near 0x863fb4 ; VA=006899CB
c3_at 0x89b3, 1, pop ebp ; VA=006899D0
c3_at 0x89b4, 3, ret 8 ; VA=006899D1
c3_at 0x89b7, 1, push ebp ; VA=006899D4
c3_at 0x89b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006899D5
c3_at 0x89ba, 5, call near 0x705944 ; VA=006899D7
c3_at 0x89bf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006899DC
c3_at 0x89c2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006899DF
c3_at 0x89c5, 3, mov eax, dword [byte eax + 0x58] ; VA=006899E2
c3_at 0x89c8, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006899E5
c3_at 0x89cb, 3, mov edx, dword [byte ebp + 8] ; VA=006899E8
c3_at 0x89ce, 5, call near 0x8640f4 ; VA=006899EB
c3_at 0x89d3, 1, pop ebp ; VA=006899F0
c3_at 0x89d4, 3, ret 8 ; VA=006899F1
c3_at 0x89d7, 1, push ebp ; VA=006899F4
c3_at 0x89d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006899F5
c3_at 0x89da, 5, call near 0x705944 ; VA=006899F7
c3_at 0x89df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006899FC
c3_at 0x89e2, 3, mov eax, dword [byte eax + 0x5c] ; VA=006899FF
c3_at 0x89e5, 3, mov eax, dword [byte eax + 0x58] ; VA=00689A02
c3_at 0x89e8, 3, mov edx, dword [byte ebp + 8] ; VA=00689A05
c3_at 0x89eb, 5, call near 0x86409c ; VA=00689A08
c3_at 0x89f0, 1, pop ebp ; VA=00689A0D
c3_at 0x89f1, 3, ret 4 ; VA=00689A0E
opaque 0x89f4, 0x288e11, 0x3
c3_at 0x89f7, 1, push ebp ; VA=00689A14
c3_at 0x89f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689A15
c3_at 0x89fa, 3, push dword [byte ebp + 0xc] ; VA=00689A17
c3_at 0x89fd, 5, call near 0x705944 ; VA=00689A1A
c3_at 0x8a02, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689A1F
c3_at 0x8a05, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689A22
c3_at 0x8a08, 3, mov eax, dword [byte eax + 0x58] ; VA=00689A25
c3_at 0x8a0b, 3, mov edx, dword [byte ebp + 8] ; VA=00689A28
c3_at 0x8a0e, 5, call near 0x864040 ; VA=00689A2B
c3_at 0x8a13, 1, pop ebp ; VA=00689A30
c3_at 0x8a14, 3, ret 8 ; VA=00689A31
c3_at 0x8a17, 1, push ebp ; VA=00689A34
c3_at 0x8a18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689A35
c3_at 0x8a1a, 1, push ecx ; VA=00689A37
c3_at 0x8a1b, 5, call near 0x705944 ; VA=00689A38
c3_at 0x8a20, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689A3D
c3_at 0x8a23, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689A40
c3_at 0x8a26, 3, mov eax, dword [byte eax + 0x58] ; VA=00689A43
c3_at 0x8a29, 3, mov edx, dword [byte ebp + 8] ; VA=00689A46
c3_at 0x8a2c, 5, call near 0x863fdc ; VA=00689A49
c3_at 0x8a31, 3, fstp dword [byte ebp - 4] ; VA=00689A4E
c3_at 0x8a34, 1, wait ; VA=00689A51
c3_at 0x8a35, 3, fld dword [byte ebp - 4] ; VA=00689A52
c3_at 0x8a38, 1, pop ecx ; VA=00689A55
c3_at 0x8a39, 1, pop ebp ; VA=00689A56
c3_at 0x8a3a, 3, ret 4 ; VA=00689A57
opaque 0x8a3d, 0x288e5a, 0x2
c3_at 0x8a3f, 1, push ebp ; VA=00689A5C
c3_at 0x8a40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689A5D
c3_at 0x8a42, 5, call near 0x705944 ; VA=00689A5F
c3_at 0x8a47, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689A64
c3_at 0x8a4a, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689A67
c3_at 0x8a4d, 3, mov eax, dword [byte eax + 0x58] ; VA=00689A6A
c3_at 0x8a50, 3, mov edx, dword [byte ebp + 8] ; VA=00689A6D
c3_at 0x8a53, 5, call near 0x86414c ; VA=00689A70
c3_at 0x8a58, 1, pop ebp ; VA=00689A75
c3_at 0x8a59, 3, ret 4 ; VA=00689A76
opaque 0x8a5c, 0x288e79, 0x3
c3_at 0x8a5f, 1, push ebp ; VA=00689A7C
c3_at 0x8a60, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689A7D
c3_at 0x8a62, 5, call near 0x705944 ; VA=00689A7F
c3_at 0x8a67, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689A84
c3_at 0x8a6a, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689A87
c3_at 0x8a6d, 3, mov eax, dword [byte eax + 0x58] ; VA=00689A8A
c3_at 0x8a70, 3, mov cl, byte [byte ebp + 0xc] ; VA=00689A8D
c3_at 0x8a73, 3, mov edx, dword [byte ebp + 8] ; VA=00689A90
c3_at 0x8a76, 5, call near 0x8641d8 ; VA=00689A93
c3_at 0x8a7b, 1, pop ebp ; VA=00689A98
c3_at 0x8a7c, 3, ret 8 ; VA=00689A99
c3_at 0x8a7f, 1, push ebp ; VA=00689A9C
c3_at 0x8a80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689A9D
c3_at 0x8a82, 5, call near 0x705944 ; VA=00689A9F
c3_at 0x8a87, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689AA4
c3_at 0x8a8a, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689AA7
c3_at 0x8a8d, 3, mov eax, dword [byte eax + 0x58] ; VA=00689AAA
c3_at 0x8a90, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00689AAD
c3_at 0x8a93, 3, mov edx, dword [byte ebp + 8] ; VA=00689AB0
c3_at 0x8a96, 5, call near 0x86422c ; VA=00689AB3
c3_at 0x8a9b, 1, pop ebp ; VA=00689AB8
c3_at 0x8a9c, 3, ret 8 ; VA=00689AB9
c3_at 0x8a9f, 1, push ebp ; VA=00689ABC
c3_at 0x8aa0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689ABD
c3_at 0x8aa2, 5, call near 0x705944 ; VA=00689ABF
c3_at 0x8aa7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689AC4
c3_at 0x8aaa, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689AC7
c3_at 0x8aad, 3, mov eax, dword [byte eax + 0x58] ; VA=00689ACA
c3_at 0x8ab0, 3, mov ecx, dword [byte ebp + 8] ; VA=00689ACD
c3_at 0x8ab3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00689AD0
c3_at 0x8ab6, 5, call near 0x864210 ; VA=00689AD3
c3_at 0x8abb, 1, pop ebp ; VA=00689AD8
c3_at 0x8abc, 3, ret 8 ; VA=00689AD9
c3_at 0x8abf, 1, push ebp ; VA=00689ADC
c3_at 0x8ac0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689ADD
c3_at 0x8ac2, 5, call near 0x705944 ; VA=00689ADF
c3_at 0x8ac7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689AE4
c3_at 0x8aca, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689AE7
c3_at 0x8acd, 3, mov eax, dword [byte eax + 0x58] ; VA=00689AEA
c3_at 0x8ad0, 3, mov edx, dword [byte ebp + 8] ; VA=00689AED
c3_at 0x8ad3, 5, call near 0x8642f8 ; VA=00689AF0
c3_at 0x8ad8, 1, pop ebp ; VA=00689AF5
c3_at 0x8ad9, 3, ret 4 ; VA=00689AF6
opaque 0x8adc, 0x288ef9, 0x3
c3_at 0x8adf, 1, push ebp ; VA=00689AFC
c3_at 0x8ae0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689AFD
c3_at 0x8ae2, 5, call near 0x705944 ; VA=00689AFF
c3_at 0x8ae7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689B04
c3_at 0x8aea, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689B07
c3_at 0x8aed, 3, mov eax, dword [byte eax + 0x58] ; VA=00689B0A
c3_at 0x8af0, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00689B0D
c3_at 0x8af3, 3, mov edx, dword [byte ebp + 8] ; VA=00689B10
c3_at 0x8af6, 5, call near 0x864350 ; VA=00689B13
c3_at 0x8afb, 1, pop ebp ; VA=00689B18
c3_at 0x8afc, 3, ret 8 ; VA=00689B19
c3_at 0x8aff, 1, push ebp ; VA=00689B1C
c3_at 0x8b00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689B1D
c3_at 0x8b02, 1, push ecx ; VA=00689B1F
c3_at 0x8b03, 5, call near 0x705944 ; VA=00689B20
c3_at 0x8b08, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689B25
c3_at 0x8b0b, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689B28
c3_at 0x8b0e, 3, mov eax, dword [byte eax + 0x58] ; VA=00689B2B
c3_at 0x8b11, 3, mov edx, dword [byte ebp + 8] ; VA=00689B2E
c3_at 0x8b14, 5, call near 0x864238 ; VA=00689B31
c3_at 0x8b19, 3, fstp dword [byte ebp - 4] ; VA=00689B36
c3_at 0x8b1c, 1, wait ; VA=00689B39
c3_at 0x8b1d, 3, fld dword [byte ebp - 4] ; VA=00689B3A
c3_at 0x8b20, 1, pop ecx ; VA=00689B3D
c3_at 0x8b21, 1, pop ebp ; VA=00689B3E
c3_at 0x8b22, 3, ret 4 ; VA=00689B3F
opaque 0x8b25, 0x288f42, 0x2
c3_at 0x8b27, 1, push ebp ; VA=00689B44
c3_at 0x8b28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689B45
c3_at 0x8b2a, 3, push dword [byte ebp + 0xc] ; VA=00689B47
c3_at 0x8b2d, 5, call near 0x705944 ; VA=00689B4A
c3_at 0x8b32, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689B4F
c3_at 0x8b35, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689B52
c3_at 0x8b38, 3, mov eax, dword [byte eax + 0x58] ; VA=00689B55
c3_at 0x8b3b, 3, mov edx, dword [byte ebp + 8] ; VA=00689B58
c3_at 0x8b3e, 5, call near 0x86429c ; VA=00689B5B
c3_at 0x8b43, 1, pop ebp ; VA=00689B60
c3_at 0x8b44, 3, ret 8 ; VA=00689B61
c3_at 0x8b47, 1, push ebp ; VA=00689B64
c3_at 0x8b48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689B65
c3_at 0x8b4a, 5, call near 0x705944 ; VA=00689B67
c3_at 0x8b4f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689B6C
c3_at 0x8b52, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689B6F
c3_at 0x8b55, 3, mov eax, dword [byte eax + 0x58] ; VA=00689B72
c3_at 0x8b58, 3, mov edx, dword [byte ebp + 8] ; VA=00689B75
c3_at 0x8b5b, 5, call near 0x8643a8 ; VA=00689B78
c3_at 0x8b60, 1, pop ebp ; VA=00689B7D
c3_at 0x8b61, 3, ret 4 ; VA=00689B7E
opaque 0x8b64, 0x288f81, 0x3
c3_at 0x8b67, 1, push ebp ; VA=00689B84
c3_at 0x8b68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689B85
c3_at 0x8b6a, 5, call near 0x705944 ; VA=00689B87
c3_at 0x8b6f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689B8C
c3_at 0x8b72, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689B8F
c3_at 0x8b75, 3, mov eax, dword [byte eax + 0x58] ; VA=00689B92
c3_at 0x8b78, 3, mov cl, byte [byte ebp + 0xc] ; VA=00689B95
c3_at 0x8b7b, 3, mov edx, dword [byte ebp + 8] ; VA=00689B98
c3_at 0x8b7e, 5, call near 0x86444c ; VA=00689B9B
c3_at 0x8b83, 1, pop ebp ; VA=00689BA0
c3_at 0x8b84, 3, ret 8 ; VA=00689BA1
c3_at 0x8b87, 1, push ebp ; VA=00689BA4
c3_at 0x8b88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689BA5
c3_at 0x8b8a, 2, push strict byte 0 ; VA=00689BA7
c3_at 0x8b8c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00689BA9
c3_at 0x8b8e, 1, push ebp ; VA=00689BAB
c3_at 0x8b8f, 5, push strict dword 0x689bee ; VA=00689BAC
c3_at 0x8b94, 3, push dword fs:[eax] ; VA=00689BB1
c3_at 0x8b97, 3, mov dword fs:[eax], esp ; VA=00689BB4
c3_at 0x8b9a, 3, lea eax, [byte ebp - 4] ; VA=00689BB7
c3_at 0x8b9d, 3, mov edx, dword [byte ebp + 8] ; VA=00689BBA
c3_at 0x8ba0, 5, call near 0x405498 ; VA=00689BBD
c3_at 0x8ba5, 5, call near 0x705944 ; VA=00689BC2
c3_at 0x8baa, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689BC7
c3_at 0x8bad, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689BCA
c3_at 0x8bb0, 3, mov eax, dword [byte eax + 0x58] ; VA=00689BCD
c3_at 0x8bb3, 3, mov edx, dword [byte ebp - 4] ; VA=00689BD0
c3_at 0x8bb6, 5, call near 0x8638e0 ; VA=00689BD3
c3_at 0x8bbb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00689BD8
c3_at 0x8bbd, 1, pop edx ; VA=00689BDA
c3_at 0x8bbe, 1, pop ecx ; VA=00689BDB
c3_at 0x8bbf, 1, pop ecx ; VA=00689BDC
c3_at 0x8bc0, 3, mov dword fs:[eax], edx ; VA=00689BDD
c3_at 0x8bc3, 5, push strict dword 0x689bf5 ; VA=00689BE0
c3_at 0x8bc8, 3, lea eax, [byte ebp - 4] ; VA=00689BE5
c3_at 0x8bcb, 5, call near 0x405400 ; VA=00689BE8
c3_at 0x8bd0, 1, ret ; VA=00689BED
c3_at 0x8bd1, 5, jmp near 0x404d1c ; VA=00689BEE
c3_at 0x8bd6, 2, jmp short 0x689be5 ; VA=00689BF3
c3_at 0x8bd8, 1, pop ecx ; VA=00689BF5
c3_at 0x8bd9, 1, pop ebp ; VA=00689BF6
c3_at 0x8bda, 3, ret 4 ; VA=00689BF7
opaque 0x8bdd, 0x288ffa, 0x2
c3_at 0x8bdf, 5, call near 0x705944 ; VA=00689BFC
c3_at 0x8be4, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689C01
c3_at 0x8be7, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689C04
c3_at 0x8bea, 3, mov eax, dword [byte eax + 0x58] ; VA=00689C07
c3_at 0x8bed, 5, call near 0x8628bc ; VA=00689C0A
c3_at 0x8bf2, 1, ret ; VA=00689C0F
c3_at 0x8bf3, 5, call near 0x705944 ; VA=00689C10
c3_at 0x8bf8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689C15
c3_at 0x8bfb, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689C18
c3_at 0x8bfe, 3, mov eax, dword [byte eax + 0x58] ; VA=00689C1B
c3_at 0x8c01, 5, call near 0x8628f4 ; VA=00689C1E
c3_at 0x8c06, 1, ret ; VA=00689C23
c3_at 0x8c07, 1, push ebp ; VA=00689C24
c3_at 0x8c08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689C25
c3_at 0x8c0a, 3, add esp, strict byte -0x14 ; VA=00689C27
c3_at 0x8c0d, 1, push ebx ; VA=00689C2A
c3_at 0x8c0e, 1, push esi ; VA=00689C2B
c3_at 0x8c0f, 1, push edi ; VA=00689C2C
c3_at 0x8c10, 3, mov eax, dword [byte ebp + 8] ; VA=00689C2D
c3_at 0x8c13, 3, mov dword [byte ebp - 0x14], eax ; VA=00689C30
c3_at 0x8c16, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00689C33
c3_at 0x8c18, 3, mov dword [byte ebp - 0x10], eax ; VA=00689C35
c3_at 0x8c1b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00689C38
c3_at 0x8c1e, 3, mov dword [byte ebp - 0xc], eax ; VA=00689C3B
c3_at 0x8c21, 5, call near 0x705944 ; VA=00689C3E
c3_at 0x8c26, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689C43
c3_at 0x8c29, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689C46
c3_at 0x8c2c, 3, mov eax, dword [byte eax + 4] ; VA=00689C49
c3_at 0x8c2f, 3, lea ecx, [byte ebp - 8] ; VA=00689C4C
c3_at 0x8c32, 3, lea edx, [byte ebp - 0x14] ; VA=00689C4F
c3_at 0x8c35, 5, call near 0x7d9374 ; VA=00689C52
c3_at 0x8c3a, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00689C57
c3_at 0x8c3c, 3, mov ebx, dword [byte ebp - 4] ; VA=00689C59
c3_at 0x8c3f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00689C5C
c3_at 0x8c41, 6, jl near 0x689d4b ; VA=00689C5E
c3_at 0x8c47, 5, call near 0x705944 ; VA=00689C64
c3_at 0x8c4c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689C69
c3_at 0x8c4f, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689C6C
c3_at 0x8c52, 3, mov eax, dword [byte eax + 4] ; VA=00689C6F
c3_at 0x8c55, 3, cmp ebx, dword [byte eax + 8] ; VA=00689C72
c3_at 0x8c58, 6, jge near 0x689d4b ; VA=00689C75
c3_at 0x8c5e, 3, mov ebx, dword [byte ebp - 8] ; VA=00689C7B
c3_at 0x8c61, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00689C7E
c3_at 0x8c63, 6, jl near 0x689d4b ; VA=00689C80
c3_at 0x8c69, 5, call near 0x705944 ; VA=00689C86
c3_at 0x8c6e, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689C8B
c3_at 0x8c71, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689C8E
c3_at 0x8c74, 3, mov eax, dword [byte eax + 4] ; VA=00689C91
c3_at 0x8c77, 3, cmp ebx, dword [byte eax + 4] ; VA=00689C94
c3_at 0x8c7a, 6, jge near 0x689d4b ; VA=00689C97
c3_at 0x8c80, 5, call near 0x705944 ; VA=00689C9D
c3_at 0x8c85, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689CA2
c3_at 0x8c88, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689CA5
c3_at 0x8c8b, 3, mov eax, dword [byte eax + 4] ; VA=00689CA8
c3_at 0x8c8e, 3, mov eax, dword [byte eax + 0xc] ; VA=00689CAB
c3_at 0x8c91, 3, mov edx, dword [byte ebp - 4] ; VA=00689CAE
c3_at 0x8c94, 3, mov eax, dword [eax + edx*4] ; VA=00689CB1
c3_at 0x8c97, 3, mov edx, dword [byte ebp - 8] ; VA=00689CB4
c3_at 0x8c9a, 3, mov eax, dword [eax + edx*4] ; VA=00689CB7
c3_at 0x8c9d, 3, mov esi, dword [byte eax + 0x1c] ; VA=00689CBA
c3_at 0x8ca0, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00689CBD
c3_at 0x8ca4, 6, je near 0x689d4b ; VA=00689CC1
c3_at 0x8caa, 5, call near 0x705944 ; VA=00689CC7
c3_at 0x8caf, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689CCC
c3_at 0x8cb2, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689CCF
c3_at 0x8cb5, 3, mov eax, dword [byte eax + 4] ; VA=00689CD2
c3_at 0x8cb8, 3, mov eax, dword [byte eax + 0xc] ; VA=00689CD5
c3_at 0x8cbb, 3, mov edx, dword [byte ebp - 4] ; VA=00689CD8
c3_at 0x8cbe, 3, mov eax, dword [eax + edx*4] ; VA=00689CDB
c3_at 0x8cc1, 3, mov edx, dword [byte ebp - 8] ; VA=00689CDE
c3_at 0x8cc4, 3, mov eax, dword [eax + edx*4] ; VA=00689CE1
c3_at 0x8cc7, 3, mov edi, dword [byte eax + 0xc] ; VA=00689CE4
c3_at 0x8cca, 1, dec edi ; VA=00689CE7
c3_at 0x8ccb, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00689CE8
c3_at 0x8ccd, 2, jl short 0x689d4b ; VA=00689CEA
c3_at 0x8ccf, 1, inc edi ; VA=00689CEC
c3_at 0x8cd0, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00689CED
c3_at 0x8cd2, 5, call near 0x705944 ; VA=00689CEF
c3_at 0x8cd7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689CF4
c3_at 0x8cda, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689CF7
c3_at 0x8cdd, 3, mov eax, dword [byte eax + 4] ; VA=00689CFA
c3_at 0x8ce0, 3, mov eax, dword [byte eax + 0xc] ; VA=00689CFD
c3_at 0x8ce3, 3, mov edx, dword [byte ebp - 4] ; VA=00689D00
c3_at 0x8ce6, 3, mov eax, dword [eax + edx*4] ; VA=00689D03
c3_at 0x8ce9, 3, mov edx, dword [byte ebp - 8] ; VA=00689D06
c3_at 0x8cec, 3, mov eax, dword [eax + edx*4] ; VA=00689D09
c3_at 0x8cef, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00689D0C
c3_at 0x8cf1, 5, call near 0x89df30 ; VA=00689D0E
c3_at 0x8cf6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689D13
c3_at 0x8cf8, 2, je short 0x689d47 ; VA=00689D15
c3_at 0x8cfa, 5, call near 0x705944 ; VA=00689D17
c3_at 0x8cff, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689D1C
c3_at 0x8d02, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689D1F
c3_at 0x8d05, 3, mov eax, dword [byte eax + 4] ; VA=00689D22
c3_at 0x8d08, 3, mov eax, dword [byte eax + 0xc] ; VA=00689D25
c3_at 0x8d0b, 3, mov edx, dword [byte ebp - 4] ; VA=00689D28
c3_at 0x8d0e, 3, mov eax, dword [eax + edx*4] ; VA=00689D2B
c3_at 0x8d11, 3, mov edx, dword [byte ebp - 8] ; VA=00689D2E
c3_at 0x8d14, 3, mov eax, dword [eax + edx*4] ; VA=00689D31
c3_at 0x8d17, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00689D34
c3_at 0x8d19, 5, call near 0x89df30 ; VA=00689D36
c3_at 0x8d1e, 3, mov edx, dword [byte eax + 0x14] ; VA=00689D3B
c3_at 0x8d21, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00689D3E
c3_at 0x8d23, 5, call near 0x43a1f4 ; VA=00689D40
c3_at 0x8d28, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00689D45
c3_at 0x8d2a, 1, inc ebx ; VA=00689D47
c3_at 0x8d2b, 1, dec edi ; VA=00689D48
c3_at 0x8d2c, 2, jne short 0x689cef ; VA=00689D49
c3_at 0x8d2e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00689D4B
c3_at 0x8d30, 1, pop edi ; VA=00689D4D
c3_at 0x8d31, 1, pop esi ; VA=00689D4E
c3_at 0x8d32, 1, pop ebx ; VA=00689D4F
c3_at 0x8d33, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00689D50
c3_at 0x8d35, 1, pop ebp ; VA=00689D52
c3_at 0x8d36, 3, ret 0xc ; VA=00689D53
opaque 0x8d39, 0x289156, 0x2
c3_at 0x8d3b, 1, push ebp ; VA=00689D58
c3_at 0x8d3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689D59
c3_at 0x8d3e, 3, add esp, strict byte -0x24 ; VA=00689D5B
c3_at 0x8d41, 1, push ebx ; VA=00689D5E
c3_at 0x8d42, 1, push esi ; VA=00689D5F
c3_at 0x8d43, 1, push edi ; VA=00689D60
c3_at 0x8d44, 3, mov eax, dword [byte ebp + 8] ; VA=00689D61
c3_at 0x8d47, 3, mov dword [byte ebp - 0x24], eax ; VA=00689D64
c3_at 0x8d4a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00689D67
c3_at 0x8d4c, 3, mov dword [byte ebp - 0x20], eax ; VA=00689D69
c3_at 0x8d4f, 3, mov eax, dword [byte ebp + 0xc] ; VA=00689D6C
c3_at 0x8d52, 3, mov dword [byte ebp - 0x1c], eax ; VA=00689D6F
c3_at 0x8d55, 5, call near 0x705944 ; VA=00689D72
c3_at 0x8d5a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689D77
c3_at 0x8d5d, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689D7A
c3_at 0x8d60, 3, mov eax, dword [byte eax + 4] ; VA=00689D7D
c3_at 0x8d63, 3, lea ecx, [byte ebp - 0xc] ; VA=00689D80
c3_at 0x8d66, 3, lea edx, [byte ebp - 0x24] ; VA=00689D83
c3_at 0x8d69, 5, call near 0x7d9374 ; VA=00689D86
c3_at 0x8d6e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00689D8B
c3_at 0x8d70, 3, mov dword [byte ebp - 4], eax ; VA=00689D8D
c3_at 0x8d73, 3, mov ebx, dword [byte ebp + 0x10] ; VA=00689D90
c3_at 0x8d76, 2, neg ebx ; VA=00689D93
c3_at 0x8d78, 3, mov eax, dword [byte ebp + 0x10] ; VA=00689D95
c3_at 0x8d7b, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=00689D98
c3_at 0x8d7d, 6, jl near 0x689ef6 ; VA=00689D9A
c3_at 0x8d83, 1, inc eax ; VA=00689DA0
c3_at 0x8d84, 3, mov dword [byte ebp - 0x14], eax ; VA=00689DA1
c3_at 0x8d87, 3, mov esi, dword [byte ebp + 0x10] ; VA=00689DA4
c3_at 0x8d8a, 2, neg esi ; VA=00689DA7
c3_at 0x8d8c, 3, mov edi, dword [byte ebp + 0x10] ; VA=00689DA9
c3_at 0x8d8f, 2, c3rr 0x2b, edi, esi ; sub edi, esi ; VA=00689DAC
c3_at 0x8d91, 6, jl near 0x689eec ; VA=00689DAE
c3_at 0x8d97, 1, inc edi ; VA=00689DB4
c3_at 0x8d98, 3, mov eax, dword [byte ebp - 8] ; VA=00689DB5
c3_at 0x8d9b, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=00689DB8
c3_at 0x8d9d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689DBA
c3_at 0x8d9f, 6, jl near 0x689ee4 ; VA=00689DBC
c3_at 0x8da5, 5, call near 0x705944 ; VA=00689DC2
c3_at 0x8daa, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689DC7
c3_at 0x8dad, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689DCA
c3_at 0x8db0, 3, mov eax, dword [byte eax + 4] ; VA=00689DCD
c3_at 0x8db3, 3, mov eax, dword [byte eax + 8] ; VA=00689DD0
c3_at 0x8db6, 3, mov edx, dword [byte ebp - 8] ; VA=00689DD3
c3_at 0x8db9, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689DD6
c3_at 0x8dbb, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=00689DD8
c3_at 0x8dbd, 6, jle near 0x689ee4 ; VA=00689DDA
c3_at 0x8dc3, 3, mov eax, dword [byte ebp - 0xc] ; VA=00689DE0
c3_at 0x8dc6, 2, c3rr 0x03, eax, esi ; add eax, esi ; VA=00689DE3
c3_at 0x8dc8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689DE5
c3_at 0x8dca, 6, jl near 0x689ee4 ; VA=00689DE7
c3_at 0x8dd0, 5, call near 0x705944 ; VA=00689DED
c3_at 0x8dd5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689DF2
c3_at 0x8dd8, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689DF5
c3_at 0x8ddb, 3, mov eax, dword [byte eax + 4] ; VA=00689DF8
c3_at 0x8dde, 3, mov eax, dword [byte eax + 4] ; VA=00689DFB
c3_at 0x8de1, 3, mov edx, dword [byte ebp - 0xc] ; VA=00689DFE
c3_at 0x8de4, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=00689E01
c3_at 0x8de6, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=00689E03
c3_at 0x8de8, 6, jle near 0x689ee4 ; VA=00689E05
c3_at 0x8dee, 5, call near 0x705944 ; VA=00689E0B
c3_at 0x8df3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689E10
c3_at 0x8df6, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689E13
c3_at 0x8df9, 3, mov eax, dword [byte eax + 4] ; VA=00689E16
c3_at 0x8dfc, 3, mov eax, dword [byte eax + 0xc] ; VA=00689E19
c3_at 0x8dff, 3, mov edx, dword [byte ebp - 8] ; VA=00689E1C
c3_at 0x8e02, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689E1F
c3_at 0x8e04, 3, mov eax, dword [eax + edx*4] ; VA=00689E21
c3_at 0x8e07, 3, mov edx, dword [byte ebp - 0xc] ; VA=00689E24
c3_at 0x8e0a, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=00689E27
c3_at 0x8e0c, 3, mov eax, dword [eax + edx*4] ; VA=00689E29
c3_at 0x8e0f, 3, mov edx, dword [byte eax + 0x1c] ; VA=00689E2C
c3_at 0x8e12, 3, mov eax, dword [byte ebp - 4] ; VA=00689E2F
c3_at 0x8e15, 5, call near 0x43a1f4 ; VA=00689E32
c3_at 0x8e1a, 3, mov dword [byte ebp - 4], eax ; VA=00689E37
c3_at 0x8e1d, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00689E3A
c3_at 0x8e21, 6, je near 0x689ee4 ; VA=00689E3E
c3_at 0x8e27, 5, call near 0x705944 ; VA=00689E44
c3_at 0x8e2c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689E49
c3_at 0x8e2f, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689E4C
c3_at 0x8e32, 3, mov eax, dword [byte eax + 4] ; VA=00689E4F
c3_at 0x8e35, 3, mov eax, dword [byte eax + 0xc] ; VA=00689E52
c3_at 0x8e38, 3, mov edx, dword [byte ebp - 8] ; VA=00689E55
c3_at 0x8e3b, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689E58
c3_at 0x8e3d, 3, mov eax, dword [eax + edx*4] ; VA=00689E5A
c3_at 0x8e40, 3, mov edx, dword [byte ebp - 0xc] ; VA=00689E5D
c3_at 0x8e43, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=00689E60
c3_at 0x8e45, 3, mov eax, dword [eax + edx*4] ; VA=00689E62
c3_at 0x8e48, 3, mov eax, dword [byte eax + 0xc] ; VA=00689E65
c3_at 0x8e4b, 1, dec eax ; VA=00689E68
c3_at 0x8e4c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689E69
c3_at 0x8e4e, 2, jl short 0x689ee4 ; VA=00689E6B
c3_at 0x8e50, 1, inc eax ; VA=00689E6D
c3_at 0x8e51, 3, mov dword [byte ebp - 0x18], eax ; VA=00689E6E
c3_at 0x8e54, 7, mov dword [byte ebp - 0x10], strict dword 0 ; VA=00689E71
c3_at 0x8e5b, 5, call near 0x705944 ; VA=00689E78
c3_at 0x8e60, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689E7D
c3_at 0x8e63, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689E80
c3_at 0x8e66, 3, mov eax, dword [byte eax + 4] ; VA=00689E83
c3_at 0x8e69, 3, mov eax, dword [byte eax + 0xc] ; VA=00689E86
c3_at 0x8e6c, 3, mov edx, dword [byte ebp - 8] ; VA=00689E89
c3_at 0x8e6f, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689E8C
c3_at 0x8e71, 3, mov eax, dword [eax + edx*4] ; VA=00689E8E
c3_at 0x8e74, 3, mov edx, dword [byte ebp - 0xc] ; VA=00689E91
c3_at 0x8e77, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=00689E94
c3_at 0x8e79, 3, mov eax, dword [eax + edx*4] ; VA=00689E96
c3_at 0x8e7c, 3, mov edx, dword [byte ebp - 0x10] ; VA=00689E99
c3_at 0x8e7f, 5, call near 0x89df30 ; VA=00689E9C
c3_at 0x8e84, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689EA1
c3_at 0x8e86, 2, je short 0x689edc ; VA=00689EA3
c3_at 0x8e88, 5, call near 0x705944 ; VA=00689EA5
c3_at 0x8e8d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689EAA
c3_at 0x8e90, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689EAD
c3_at 0x8e93, 3, mov eax, dword [byte eax + 4] ; VA=00689EB0
c3_at 0x8e96, 3, mov eax, dword [byte eax + 0xc] ; VA=00689EB3
c3_at 0x8e99, 3, mov edx, dword [byte ebp - 8] ; VA=00689EB6
c3_at 0x8e9c, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689EB9
c3_at 0x8e9e, 3, mov eax, dword [eax + edx*4] ; VA=00689EBB
c3_at 0x8ea1, 3, mov edx, dword [byte ebp - 0xc] ; VA=00689EBE
c3_at 0x8ea4, 2, c3rr 0x03, edx, esi ; add edx, esi ; VA=00689EC1
c3_at 0x8ea6, 3, mov eax, dword [eax + edx*4] ; VA=00689EC3
c3_at 0x8ea9, 3, mov edx, dword [byte ebp - 0x10] ; VA=00689EC6
c3_at 0x8eac, 5, call near 0x89df30 ; VA=00689EC9
c3_at 0x8eb1, 3, mov edx, dword [byte eax + 0x14] ; VA=00689ECE
c3_at 0x8eb4, 3, mov eax, dword [byte ebp - 4] ; VA=00689ED1
c3_at 0x8eb7, 5, call near 0x43a1f4 ; VA=00689ED4
c3_at 0x8ebc, 3, mov dword [byte ebp - 4], eax ; VA=00689ED9
c3_at 0x8ebf, 3, inc dword [byte ebp - 0x10] ; VA=00689EDC
c3_at 0x8ec2, 3, dec dword [byte ebp - 0x18] ; VA=00689EDF
c3_at 0x8ec5, 2, jne short 0x689e78 ; VA=00689EE2
c3_at 0x8ec7, 1, inc esi ; VA=00689EE4
c3_at 0x8ec8, 1, dec edi ; VA=00689EE5
c3_at 0x8ec9, 6, jne near 0x689db5 ; VA=00689EE6
c3_at 0x8ecf, 1, inc ebx ; VA=00689EEC
c3_at 0x8ed0, 3, dec dword [byte ebp - 0x14] ; VA=00689EED
c3_at 0x8ed3, 6, jne near 0x689da4 ; VA=00689EF0
c3_at 0x8ed9, 3, mov eax, dword [byte ebp - 4] ; VA=00689EF6
c3_at 0x8edc, 1, pop edi ; VA=00689EF9
c3_at 0x8edd, 1, pop esi ; VA=00689EFA
c3_at 0x8ede, 1, pop ebx ; VA=00689EFB
c3_at 0x8edf, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00689EFC
c3_at 0x8ee1, 1, pop ebp ; VA=00689EFE
c3_at 0x8ee2, 3, ret 0x10 ; VA=00689EFF
opaque 0x8ee5, 0x289302, 0x2
c3_at 0x8ee7, 1, push ebp ; VA=00689F04
c3_at 0x8ee8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00689F05
c3_at 0x8eea, 3, add esp, strict byte -0x20 ; VA=00689F07
c3_at 0x8eed, 1, push ebx ; VA=00689F0A
c3_at 0x8eee, 1, push esi ; VA=00689F0B
c3_at 0x8eef, 1, push edi ; VA=00689F0C
c3_at 0x8ef0, 3, mov eax, dword [byte ebp + 8] ; VA=00689F0D
c3_at 0x8ef3, 3, mov dword [byte ebp - 0x1c], eax ; VA=00689F10
c3_at 0x8ef6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00689F13
c3_at 0x8ef8, 3, mov dword [byte ebp - 0x18], eax ; VA=00689F15
c3_at 0x8efb, 3, mov eax, dword [byte ebp + 0xc] ; VA=00689F18
c3_at 0x8efe, 3, mov dword [byte ebp - 0x14], eax ; VA=00689F1B
c3_at 0x8f01, 5, call near 0x705944 ; VA=00689F1E
c3_at 0x8f06, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689F23
c3_at 0x8f09, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689F26
c3_at 0x8f0c, 3, mov eax, dword [byte eax + 4] ; VA=00689F29
c3_at 0x8f0f, 3, lea ecx, [byte ebp - 8] ; VA=00689F2C
c3_at 0x8f12, 3, lea edx, [byte ebp - 0x1c] ; VA=00689F2F
c3_at 0x8f15, 5, call near 0x7d9374 ; VA=00689F32
c3_at 0x8f1a, 3, fld dword [byte ebp + 0x14] ; VA=00689F37
c3_at 0x8f1d, 5, call near 0x403460 ; VA=00689F3A
c3_at 0x8f22, 3, mov dword [byte ebp - 0xc], eax ; VA=00689F3F
c3_at 0x8f25, 4, cmp byte [byte ebp + 0x18], strict byte 0 ; VA=00689F42
c3_at 0x8f29, 6, je near 0x68a00d ; VA=00689F46
c3_at 0x8f2f, 3, mov ebx, dword [byte ebp - 0xc] ; VA=00689F4C
c3_at 0x8f32, 2, neg ebx ; VA=00689F4F
c3_at 0x8f34, 3, mov eax, dword [byte ebp - 0xc] ; VA=00689F51
c3_at 0x8f37, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=00689F54
c3_at 0x8f39, 6, jl near 0x68a09f ; VA=00689F56
c3_at 0x8f3f, 1, inc eax ; VA=00689F5C
c3_at 0x8f40, 3, mov dword [byte ebp - 0x10], eax ; VA=00689F5D
c3_at 0x8f43, 3, mov edi, dword [byte ebp - 0xc] ; VA=00689F60
c3_at 0x8f46, 2, neg edi ; VA=00689F63
c3_at 0x8f48, 3, mov esi, dword [byte ebp - 0xc] ; VA=00689F65
c3_at 0x8f4b, 2, c3rr 0x2b, esi, edi ; sub esi, edi ; VA=00689F68
c3_at 0x8f4d, 6, jl near 0x689ffe ; VA=00689F6A
c3_at 0x8f53, 1, inc esi ; VA=00689F70
c3_at 0x8f54, 3, mov eax, dword [byte ebp - 4] ; VA=00689F71
c3_at 0x8f57, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=00689F74
c3_at 0x8f59, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689F76
c3_at 0x8f5b, 2, jl short 0x689ff6 ; VA=00689F78
c3_at 0x8f5d, 5, call near 0x705944 ; VA=00689F7A
c3_at 0x8f62, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689F7F
c3_at 0x8f65, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689F82
c3_at 0x8f68, 3, mov eax, dword [byte eax + 4] ; VA=00689F85
c3_at 0x8f6b, 3, mov eax, dword [byte eax + 8] ; VA=00689F88
c3_at 0x8f6e, 3, mov edx, dword [byte ebp - 4] ; VA=00689F8B
c3_at 0x8f71, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689F8E
c3_at 0x8f73, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=00689F90
c3_at 0x8f75, 2, jle short 0x689ff6 ; VA=00689F92
c3_at 0x8f77, 3, mov eax, dword [byte ebp - 8] ; VA=00689F94
c3_at 0x8f7a, 2, c3rr 0x03, eax, edi ; add eax, edi ; VA=00689F97
c3_at 0x8f7c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00689F99
c3_at 0x8f7e, 2, jl short 0x689ff6 ; VA=00689F9B
c3_at 0x8f80, 5, call near 0x705944 ; VA=00689F9D
c3_at 0x8f85, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689FA2
c3_at 0x8f88, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689FA5
c3_at 0x8f8b, 3, mov eax, dword [byte eax + 4] ; VA=00689FA8
c3_at 0x8f8e, 3, mov eax, dword [byte eax + 4] ; VA=00689FAB
c3_at 0x8f91, 3, mov edx, dword [byte ebp - 8] ; VA=00689FAE
c3_at 0x8f94, 2, c3rr 0x03, edx, edi ; add edx, edi ; VA=00689FB1
c3_at 0x8f96, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=00689FB3
c3_at 0x8f98, 2, jle short 0x689ff6 ; VA=00689FB5
c3_at 0x8f9a, 3, fld dword [byte ebp + 0x14] ; VA=00689FB7
c3_at 0x8f9d, 3, fmul dword [byte ebp + 0x14] ; VA=00689FBA
c3_at 0x8fa0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00689FBD
c3_at 0x8fa2, 2, imul ebx ; VA=00689FBF
c3_at 0x8fa4, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00689FC1
c3_at 0x8fa6, 3, imul edx, edi ; VA=00689FC3
c3_at 0x8fa9, 2, c3rr 0x03, eax, edx ; add eax, edx ; VA=00689FC6
c3_at 0x8fab, 3, mov dword [byte ebp - 0x20], eax ; VA=00689FC8
c3_at 0x8fae, 3, fild dword [byte ebp - 0x20] ; VA=00689FCB
c3_at 0x8fb1, 2, fcompp ; VA=00689FCE
c3_at 0x8fb3, 2, fnstsw ax ; VA=00689FD0
c3_at 0x8fb5, 1, sahf ; VA=00689FD2
c3_at 0x8fb6, 2, jae short 0x689ff6 ; VA=00689FD3
c3_at 0x8fb8, 3, mov eax, dword [byte ebp + 0x10] ; VA=00689FD5
c3_at 0x8fbb, 1, push eax ; VA=00689FD8
c3_at 0x8fbc, 5, call near 0x705944 ; VA=00689FD9
c3_at 0x8fc1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00689FDE
c3_at 0x8fc4, 3, mov eax, dword [byte eax + 0x5c] ; VA=00689FE1
c3_at 0x8fc7, 3, mov eax, dword [byte eax + 4] ; VA=00689FE4
c3_at 0x8fca, 3, mov ecx, dword [byte ebp - 8] ; VA=00689FE7
c3_at 0x8fcd, 2, c3rr 0x03, ecx, edi ; add ecx, edi ; VA=00689FEA
c3_at 0x8fcf, 3, mov edx, dword [byte ebp - 4] ; VA=00689FEC
c3_at 0x8fd2, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=00689FEF
c3_at 0x8fd4, 5, call near 0x7d77bc ; VA=00689FF1
c3_at 0x8fd9, 1, inc edi ; VA=00689FF6
c3_at 0x8fda, 1, dec esi ; VA=00689FF7
c3_at 0x8fdb, 6, jne near 0x689f71 ; VA=00689FF8
c3_at 0x8fe1, 1, inc ebx ; VA=00689FFE
c3_at 0x8fe2, 3, dec dword [byte ebp - 0x10] ; VA=00689FFF
c3_at 0x8fe5, 6, jne near 0x689f60 ; VA=0068A002
c3_at 0x8feb, 5, jmp near 0x68a09f ; VA=0068A008
c3_at 0x8ff0, 3, mov ebx, dword [byte ebp - 0xc] ; VA=0068A00D
c3_at 0x8ff3, 2, neg ebx ; VA=0068A010
c3_at 0x8ff5, 3, mov eax, dword [byte ebp - 0xc] ; VA=0068A012
c3_at 0x8ff8, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=0068A015
c3_at 0x8ffa, 6, jl near 0x68a09f ; VA=0068A017
c3_at 0x9000, 1, inc eax ; VA=0068A01D
c3_at 0x9001, 3, mov dword [byte ebp - 0x10], eax ; VA=0068A01E
c3_at 0x9004, 3, mov edi, dword [byte ebp - 0xc] ; VA=0068A021
c3_at 0x9007, 2, neg edi ; VA=0068A024
c3_at 0x9009, 3, mov esi, dword [byte ebp - 0xc] ; VA=0068A026
c3_at 0x900c, 2, c3rr 0x2b, esi, edi ; sub esi, edi ; VA=0068A029
c3_at 0x900e, 2, jl short 0x68a099 ; VA=0068A02B
c3_at 0x9010, 1, inc esi ; VA=0068A02D
c3_at 0x9011, 3, mov eax, dword [byte ebp - 4] ; VA=0068A02E
c3_at 0x9014, 2, c3rr 0x03, eax, ebx ; add eax, ebx ; VA=0068A031
c3_at 0x9016, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A033
c3_at 0x9018, 2, jl short 0x68a095 ; VA=0068A035
c3_at 0x901a, 5, call near 0x705944 ; VA=0068A037
c3_at 0x901f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A03C
c3_at 0x9022, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A03F
c3_at 0x9025, 3, mov eax, dword [byte eax + 4] ; VA=0068A042
c3_at 0x9028, 3, mov eax, dword [byte eax + 8] ; VA=0068A045
c3_at 0x902b, 3, mov edx, dword [byte ebp - 4] ; VA=0068A048
c3_at 0x902e, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=0068A04B
c3_at 0x9030, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=0068A04D
c3_at 0x9032, 2, jle short 0x68a095 ; VA=0068A04F
c3_at 0x9034, 3, mov eax, dword [byte ebp - 8] ; VA=0068A051
c3_at 0x9037, 2, c3rr 0x03, eax, edi ; add eax, edi ; VA=0068A054
c3_at 0x9039, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A056
c3_at 0x903b, 2, jl short 0x68a095 ; VA=0068A058
c3_at 0x903d, 5, call near 0x705944 ; VA=0068A05A
c3_at 0x9042, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A05F
c3_at 0x9045, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A062
c3_at 0x9048, 3, mov eax, dword [byte eax + 4] ; VA=0068A065
c3_at 0x904b, 3, mov eax, dword [byte eax + 4] ; VA=0068A068
c3_at 0x904e, 3, mov edx, dword [byte ebp - 8] ; VA=0068A06B
c3_at 0x9051, 2, c3rr 0x03, edx, edi ; add edx, edi ; VA=0068A06E
c3_at 0x9053, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=0068A070
c3_at 0x9055, 2, jle short 0x68a095 ; VA=0068A072
c3_at 0x9057, 3, mov eax, dword [byte ebp + 0x10] ; VA=0068A074
c3_at 0x905a, 1, push eax ; VA=0068A077
c3_at 0x905b, 5, call near 0x705944 ; VA=0068A078
c3_at 0x9060, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A07D
c3_at 0x9063, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A080
c3_at 0x9066, 3, mov eax, dword [byte eax + 4] ; VA=0068A083
c3_at 0x9069, 3, mov ecx, dword [byte ebp - 8] ; VA=0068A086
c3_at 0x906c, 2, c3rr 0x03, ecx, edi ; add ecx, edi ; VA=0068A089
c3_at 0x906e, 3, mov edx, dword [byte ebp - 4] ; VA=0068A08B
c3_at 0x9071, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=0068A08E
c3_at 0x9073, 5, call near 0x7d77bc ; VA=0068A090
c3_at 0x9078, 1, inc edi ; VA=0068A095
c3_at 0x9079, 1, dec esi ; VA=0068A096
c3_at 0x907a, 2, jne short 0x68a02e ; VA=0068A097
c3_at 0x907c, 1, inc ebx ; VA=0068A099
c3_at 0x907d, 3, dec dword [byte ebp - 0x10] ; VA=0068A09A
c3_at 0x9080, 2, jne short 0x68a021 ; VA=0068A09D
c3_at 0x9082, 3, mov esi, dword [byte ebp - 4] ; VA=0068A09F
c3_at 0x9085, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A0A2
c3_at 0x9087, 3, sub eax, dword [byte ebp - 0xc] ; VA=0068A0A4
c3_at 0x908a, 1, push eax ; VA=0068A0A7
c3_at 0x908b, 3, add esi, dword [byte ebp - 0xc] ; VA=0068A0A8
c3_at 0x908e, 1, push esi ; VA=0068A0AB
c3_at 0x908f, 5, call near 0x705944 ; VA=0068A0AC
c3_at 0x9094, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A0B1
c3_at 0x9097, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A0B4
c3_at 0x909a, 3, mov eax, dword [byte eax + 4] ; VA=0068A0B7
c3_at 0x909d, 3, mov ebx, dword [byte ebp - 8] ; VA=0068A0BA
c3_at 0x90a0, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=0068A0BD
c3_at 0x90a2, 3, add ecx, dword [byte ebp - 0xc] ; VA=0068A0BF
c3_at 0x90a5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A0C2
c3_at 0x90a7, 3, sub edx, dword [byte ebp - 0xc] ; VA=0068A0C4
c3_at 0x90aa, 5, call near 0x7d95b4 ; VA=0068A0C7
c3_at 0x90af, 1, pop edi ; VA=0068A0CC
c3_at 0x90b0, 1, pop esi ; VA=0068A0CD
c3_at 0x90b1, 1, pop ebx ; VA=0068A0CE
c3_at 0x90b2, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068A0CF
c3_at 0x90b4, 1, pop ebp ; VA=0068A0D1
c3_at 0x90b5, 3, ret 0x14 ; VA=0068A0D2
opaque 0x90b8, 0x2894d5, 0x3
c3_at 0x90bb, 1, push ebp ; VA=0068A0D8
c3_at 0x90bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A0D9
c3_at 0x90be, 3, add esp, strict byte -0x14 ; VA=0068A0DB
c3_at 0x90c1, 3, push dword [byte ebp + 8] ; VA=0068A0DE
c3_at 0x90c4, 2, push strict byte 0 ; VA=0068A0E1
c3_at 0x90c6, 3, push dword [byte ebp + 0xc] ; VA=0068A0E3
c3_at 0x90c9, 3, lea eax, [byte ebp - 0x14] ; VA=0068A0E6
c3_at 0x90cc, 5, call near 0x4a2144 ; VA=0068A0E9
c3_at 0x90d1, 3, lea eax, [byte ebp - 0x14] ; VA=0068A0EE
c3_at 0x90d4, 1, push eax ; VA=0068A0F1
c3_at 0x90d5, 5, call near 0x705944 ; VA=0068A0F2
c3_at 0x90da, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A0F7
c3_at 0x90dd, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A0FA
c3_at 0x90e0, 3, mov eax, dword [byte eax + 4] ; VA=0068A0FD
c3_at 0x90e3, 3, lea ecx, [byte ebp - 8] ; VA=0068A100
c3_at 0x90e6, 1, pop edx ; VA=0068A103
c3_at 0x90e7, 5, call near 0x7d9374 ; VA=0068A104
c3_at 0x90ec, 3, mov eax, dword [byte ebp - 4] ; VA=0068A109
c3_at 0x90ef, 1, push eax ; VA=0068A10C
c3_at 0x90f0, 3, push dword [byte ebp + 0x10] ; VA=0068A10D
c3_at 0x90f3, 5, call near 0x4a64e4 ; VA=0068A110
c3_at 0x90f8, 3, add esp, strict byte -4 ; VA=0068A115
c3_at 0x90fb, 3, fstp dword [esp] ; VA=0068A118
c3_at 0x90fe, 1, wait ; VA=0068A11B
c3_at 0x90ff, 3, mov eax, dword [byte ebp + 0x14] ; VA=0068A11C
c3_at 0x9102, 1, push eax ; VA=0068A11F
c3_at 0x9103, 5, call near 0x705944 ; VA=0068A120
c3_at 0x9108, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A125
c3_at 0x910b, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A128
c3_at 0x910e, 3, mov eax, dword [byte eax + 4] ; VA=0068A12B
c3_at 0x9111, 3, mov ecx, dword [byte ebp - 8] ; VA=0068A12E
c3_at 0x9114, 6, mov edx, dword [dword 0x904900] ; VA=0068A131
c3_at 0x911a, 5, call near 0x7d788c ; VA=0068A137
c3_at 0x911f, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068A13C
c3_at 0x9121, 1, pop ebp ; VA=0068A13E
c3_at 0x9122, 3, ret 0x10 ; VA=0068A13F
opaque 0x9125, 0x289542, 0x2
c3_at 0x9127, 1, push ebp ; VA=0068A144
c3_at 0x9128, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A145
c3_at 0x912a, 3, add esp, strict byte -0x24 ; VA=0068A147
c3_at 0x912d, 1, push ebx ; VA=0068A14A
c3_at 0x912e, 1, push esi ; VA=0068A14B
c3_at 0x912f, 1, push edi ; VA=0068A14C
c3_at 0x9130, 5, call near 0x705944 ; VA=0068A14D
c3_at 0x9135, 3, mov edx, dword [byte ebp + 8] ; VA=0068A152
c3_at 0x9138, 5, call near 0x706090 ; VA=0068A155
c3_at 0x913d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A15A
c3_at 0x913f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A15C
c3_at 0x9141, 6, je near 0x68a279 ; VA=0068A15E
c3_at 0x9147, 3, lea edx, [byte ebp - 0x20] ; VA=0068A164
c3_at 0x914a, 3, mov eax, dword [byte ebx + 0x44] ; VA=0068A167
c3_at 0x914d, 5, call near 0x890d28 ; VA=0068A16A
c3_at 0x9152, 3, lea eax, [byte ebp - 0x20] ; VA=0068A16F
c3_at 0x9155, 1, push eax ; VA=0068A172
c3_at 0x9156, 5, call near 0x705944 ; VA=0068A173
c3_at 0x915b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A178
c3_at 0x915e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A17B
c3_at 0x9161, 3, mov eax, dword [byte eax + 4] ; VA=0068A17E
c3_at 0x9164, 3, lea ecx, [byte ebp - 8] ; VA=0068A181
c3_at 0x9167, 1, pop edx ; VA=0068A184
c3_at 0x9168, 5, call near 0x7d9374 ; VA=0068A185
c3_at 0x916d, 3, lea edx, [byte ebp - 0x14] ; VA=0068A18A
c3_at 0x9170, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068A18D
c3_at 0x9172, 5, call near 0x7cc45c ; VA=0068A18F
c3_at 0x9177, 6, mov edx, dword [dword 0x8fc834] ; VA=0068A194
c3_at 0x917d, 3, lea eax, [byte ebp - 0x14] ; VA=0068A19A
c3_at 0x9180, 5, call near 0x4a3528 ; VA=0068A19D
c3_at 0x9185, 3, add esp, strict byte -4 ; VA=0068A1A2
c3_at 0x9188, 3, fstp dword [esp] ; VA=0068A1A5
c3_at 0x918b, 1, wait ; VA=0068A1A8
c3_at 0x918c, 5, call near 0x4a67b8 ; VA=0068A1A9
c3_at 0x9191, 3, add esp, strict byte -4 ; VA=0068A1AE
c3_at 0x9194, 3, fstp dword [esp] ; VA=0068A1B1
c3_at 0x9197, 1, wait ; VA=0068A1B4
c3_at 0x9198, 5, call near 0x4a6520 ; VA=0068A1B5
c3_at 0x919d, 3, add esp, strict byte -4 ; VA=0068A1BA
c3_at 0x91a0, 3, fstp dword [esp] ; VA=0068A1BD
c3_at 0x91a3, 1, wait ; VA=0068A1C0
c3_at 0x91a4, 5, call near 0x4a6a5c ; VA=0068A1C1
c3_at 0x91a9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A1C6
c3_at 0x91ab, 3, lea ecx, [byte ebp - 0x20] ; VA=0068A1C8
c3_at 0x91ae, 6, mov edx, dword [dword 0x8fc834] ; VA=0068A1CB
c3_at 0x91b4, 3, lea eax, [byte ebp - 0x14] ; VA=0068A1D1
c3_at 0x91b7, 5, call near 0x4a2a60 ; VA=0068A1D4
c3_at 0x91bc, 3, fld dword [byte ebp - 0x1c] ; VA=0068A1D9
c3_at 0x91bf, 6, fcomp dword [dword 0x68a284] ; VA=0068A1DC
c3_at 0x91c5, 2, fnstsw ax ; VA=0068A1E2
c3_at 0x91c7, 1, sahf ; VA=0068A1E4
c3_at 0x91c8, 2, jae short 0x68a1f0 ; VA=0068A1E5
c3_at 0x91ca, 5, mov eax, strict dword 0x168 ; VA=0068A1E7
c3_at 0x91cf, 2, c3rr 0x2b, eax, ebx ; sub eax, ebx ; VA=0068A1EC
c3_at 0x91d1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A1EE
c3_at 0x91d3, 3, mov esi, dword [byte ebp - 4] ; VA=0068A1F0
c3_at 0x91d6, 1, push esi ; VA=0068A1F3
c3_at 0x91d7, 3, mov dword [byte ebp - 0x24], ebx ; VA=0068A1F4
c3_at 0x91da, 3, fild dword [byte ebp - 0x24] ; VA=0068A1F7
c3_at 0x91dd, 3, add esp, strict byte -4 ; VA=0068A1FA
c3_at 0x91e0, 3, fstp dword [esp] ; VA=0068A1FD
c3_at 0x91e3, 1, wait ; VA=0068A200
c3_at 0x91e4, 5, call near 0x4a64e4 ; VA=0068A201
c3_at 0x91e9, 3, add esp, strict byte -4 ; VA=0068A206
c3_at 0x91ec, 3, fstp dword [esp] ; VA=0068A209
c3_at 0x91ef, 1, wait ; VA=0068A20C
c3_at 0x91f0, 3, mov eax, dword [byte ebp + 0xc] ; VA=0068A20D
c3_at 0x91f3, 1, push eax ; VA=0068A210
c3_at 0x91f4, 5, call near 0x705944 ; VA=0068A211
c3_at 0x91f9, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A216
c3_at 0x91fc, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A219
c3_at 0x91ff, 3, mov eax, dword [byte eax + 4] ; VA=0068A21C
c3_at 0x9202, 3, mov edi, dword [byte ebp - 8] ; VA=0068A21F
c3_at 0x9205, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=0068A222
c3_at 0x9207, 6, mov edx, dword [dword 0x904900] ; VA=0068A224
c3_at 0x920d, 5, call near 0x7d788c ; VA=0068A22A
c3_at 0x9212, 5, mov eax, dword [dword 0x904900] ; VA=0068A22F
c3_at 0x9217, 3, mov edx, dword [byte eax + 0xc] ; VA=0068A234
c3_at 0x921a, 5, mov eax, dword [dword 0x904900] ; VA=0068A237
c3_at 0x921f, 3, mov eax, dword [byte eax + 8] ; VA=0068A23C
c3_at 0x9222, 5, call near 0x4a6d18 ; VA=0068A23F
c3_at 0x9227, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A244
c3_at 0x9229, 2, sar ebx, 1 ; VA=0068A246
c3_at 0x922b, 2, jns short 0x68a24d ; VA=0068A248
c3_at 0x922d, 3, adc ebx, strict byte 0 ; VA=0068A24A
c3_at 0x9230, 1, inc ebx ; VA=0068A24D
c3_at 0x9231, 5, call near 0x705944 ; VA=0068A24E
c3_at 0x9236, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A253
c3_at 0x9239, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A256
c3_at 0x923c, 3, mov eax, dword [byte eax + 4] ; VA=0068A259
c3_at 0x923f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068A25C
c3_at 0x9241, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=0068A25E
c3_at 0x9243, 1, push edx ; VA=0068A260
c3_at 0x9244, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0068A261
c3_at 0x9246, 2, c3rr 0x03, edx, ebx ; add edx, ebx ; VA=0068A263
c3_at 0x9248, 1, push edx ; VA=0068A265
c3_at 0x9249, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=0068A266
c3_at 0x924b, 2, c3rr 0x2b, ecx, ebx ; sub ecx, ebx ; VA=0068A268
c3_at 0x924d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068A26A
c3_at 0x924f, 2, c3rr 0x2b, edx, ebx ; sub edx, ebx ; VA=0068A26C
c3_at 0x9251, 3, mov eax, dword [byte eax + 0x54] ; VA=0068A26E
c3_at 0x9254, 3, mov eax, dword [byte eax + 0xc] ; VA=0068A271
c3_at 0x9257, 5, call near 0x85c838 ; VA=0068A274
c3_at 0x925c, 1, pop edi ; VA=0068A279
c3_at 0x925d, 1, pop esi ; VA=0068A27A
c3_at 0x925e, 1, pop ebx ; VA=0068A27B
c3_at 0x925f, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068A27C
c3_at 0x9261, 1, pop ebp ; VA=0068A27E
c3_at 0x9262, 3, ret 8 ; VA=0068A27F
    dw C3AlignZero30 ; zero alignment before literal Single 0.0 read by Pascal 0x68a144+154 (game-template-bodies-78-20261123)
opaque 0x9267, 0x289684, 0x4
c3_at 0x926b, 1, push ebp ; VA=0068A288
c3_at 0x926c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A289
c3_at 0x926e, 3, mov ecx, dword [byte ebp + 8] ; VA=0068A28B
c3_at 0x9271, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A28E
c3_at 0x9274, 5, mov eax, dword [dword 0x904900] ; VA=0068A291
c3_at 0x9279, 5, call near 0x84a1c8 ; VA=0068A296
c3_at 0x927e, 5, mov eax, dword [dword 0x904900] ; VA=0068A29B
c3_at 0x9283, 5, call near 0x84a188 ; VA=0068A2A0
c3_at 0x9288, 1, pop ebp ; VA=0068A2A5
c3_at 0x9289, 3, ret 8 ; VA=0068A2A6
opaque 0x928c, 0x2896a9, 0x3
c3_at 0x928f, 1, push ebp ; VA=0068A2AC
c3_at 0x9290, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A2AD
c3_at 0x9292, 1, push ebx ; VA=0068A2AF
c3_at 0x9293, 3, mov ebx, dword [byte ebp + 8] ; VA=0068A2B0
c3_at 0x9296, 5, mov eax, dword [dword 0x904900] ; VA=0068A2B3
c3_at 0x929b, 3, mov ecx, dword [byte eax + 8] ; VA=0068A2B8
c3_at 0x929e, 1, dec ecx ; VA=0068A2BB
c3_at 0x929f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068A2BC
c3_at 0x92a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068A2BE
c3_at 0x92a3, 5, call near 0x50fba0 ; VA=0068A2C0
c3_at 0x92a8, 2, c3rr 0x84, al, al ; test al, al ; VA=0068A2C5
c3_at 0x92aa, 2, je short 0x68a2f3 ; VA=0068A2C7
c3_at 0x92ac, 5, mov eax, dword [dword 0x904900] ; VA=0068A2C9
c3_at 0x92b1, 3, mov ecx, dword [byte eax + 0xc] ; VA=0068A2CE
c3_at 0x92b4, 1, dec ecx ; VA=0068A2D1
c3_at 0x92b5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068A2D2
c3_at 0x92b7, 3, mov eax, dword [byte ebp + 0xc] ; VA=0068A2D4
c3_at 0x92ba, 5, call near 0x50fba0 ; VA=0068A2D7
c3_at 0x92bf, 2, c3rr 0x84, al, al ; test al, al ; VA=0068A2DC
c3_at 0x92c1, 2, je short 0x68a2f3 ; VA=0068A2DE
c3_at 0x92c3, 3, mov al, byte [byte ebp + 0x10] ; VA=0068A2E0
c3_at 0x92c6, 1, push eax ; VA=0068A2E3
c3_at 0x92c7, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=0068A2E4
c3_at 0x92c9, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A2E6
c3_at 0x92cc, 5, mov eax, dword [dword 0x904900] ; VA=0068A2E9
c3_at 0x92d1, 5, call near 0x84a150 ; VA=0068A2EE
c3_at 0x92d6, 1, pop ebx ; VA=0068A2F3
c3_at 0x92d7, 1, pop ebp ; VA=0068A2F4
c3_at 0x92d8, 3, ret 0xc ; VA=0068A2F5
c3_at 0x92db, 1, push ebp ; VA=0068A2F8
c3_at 0x92dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A2F9
c3_at 0x92de, 1, push ebx ; VA=0068A2FB
c3_at 0x92df, 2, mov dl, strict byte 1 ; VA=0068A2FC
c3_at 0x92e1, 5, mov eax, dword [dword 0x8625e4] ; VA=0068A2FE
c3_at 0x92e6, 5, call near 0x864914 ; VA=0068A303
c3_at 0x92eb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A308
c3_at 0x92ed, 3, lea eax, [byte ebx + 8] ; VA=0068A30A
c3_at 0x92f0, 3, mov edx, dword [byte ebp + 8] ; VA=0068A30D
c3_at 0x92f3, 5, call near 0x405454 ; VA=0068A310
c3_at 0x92f8, 5, call near 0x705944 ; VA=0068A315
c3_at 0x92fd, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A31A
c3_at 0x9300, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A31D
c3_at 0x9303, 3, mov eax, dword [byte eax + 0x58] ; VA=0068A320
c3_at 0x9306, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A323
c3_at 0x9308, 5, call near 0x863b5c ; VA=0068A325
c3_at 0x930d, 1, pop ebx ; VA=0068A32A
c3_at 0x930e, 1, pop ebp ; VA=0068A32B
c3_at 0x930f, 3, ret 4 ; VA=0068A32C
opaque 0x9312, 0x28972f, 0x1
c3_at 0x9313, 1, push ebp ; VA=0068A330
c3_at 0x9314, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A331
c3_at 0x9316, 1, push ebx ; VA=0068A333
c3_at 0x9317, 1, push esi ; VA=0068A334
c3_at 0x9318, 3, mov esi, dword [byte ebp + 8] ; VA=0068A335
c3_at 0x931b, 5, call near 0x705944 ; VA=0068A338
c3_at 0x9320, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A33D
c3_at 0x9323, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A340
c3_at 0x9326, 3, mov eax, dword [byte eax + 0x58] ; VA=0068A343
c3_at 0x9329, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068A346
c3_at 0x932b, 5, call near 0x863d4c ; VA=0068A348
c3_at 0x9330, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A34D
c3_at 0x9332, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A34F
c3_at 0x9334, 2, jne short 0x68a380 ; VA=0068A351
c3_at 0x9336, 2, mov dl, strict byte 1 ; VA=0068A353
c3_at 0x9338, 5, mov eax, dword [dword 0x8625e4] ; VA=0068A355
c3_at 0x933d, 5, call near 0x864914 ; VA=0068A35A
c3_at 0x9342, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A35F
c3_at 0x9344, 3, lea eax, [byte ebx + 8] ; VA=0068A361
c3_at 0x9347, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068A364
c3_at 0x9349, 5, call near 0x405454 ; VA=0068A366
c3_at 0x934e, 5, call near 0x705944 ; VA=0068A36B
c3_at 0x9353, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A370
c3_at 0x9356, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A373
c3_at 0x9359, 3, mov eax, dword [byte eax + 0x58] ; VA=0068A376
c3_at 0x935c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A379
c3_at 0x935e, 5, call near 0x863b5c ; VA=0068A37B
c3_at 0x9363, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A380
c3_at 0x9366, 3, mov eax, dword [byte ebx + 0x20] ; VA=0068A383
c3_at 0x9369, 2, mov ecx, dword [eax] ; VA=0068A386
c3_at 0x936b, 3, call dword [byte ecx + 0x38] ; VA=0068A388
c3_at 0x936e, 1, pop esi ; VA=0068A38B
c3_at 0x936f, 1, pop ebx ; VA=0068A38C
c3_at 0x9370, 1, pop ebp ; VA=0068A38D
c3_at 0x9371, 3, ret 8 ; VA=0068A38E
opaque 0x9374, 0x289791, 0x3
c3_at 0x9377, 1, push ebp ; VA=0068A394
c3_at 0x9378, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A395
c3_at 0x937a, 5, call near 0x705944 ; VA=0068A397
c3_at 0x937f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A39C
c3_at 0x9382, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A39F
c3_at 0x9385, 3, add eax, strict byte 0x44 ; VA=0068A3A2
c3_at 0x9388, 3, mov edx, dword [byte ebp + 8] ; VA=0068A3A5
c3_at 0x938b, 5, call near 0x405454 ; VA=0068A3A8
c3_at 0x9390, 1, pop ebp ; VA=0068A3AD
c3_at 0x9391, 3, ret 4 ; VA=0068A3AE
opaque 0x9394, 0x2897b1, 0x3
c3_at 0x9397, 1, push ebp ; VA=0068A3B4
c3_at 0x9398, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A3B5
c3_at 0x939a, 5, call near 0x705944 ; VA=0068A3B7
c3_at 0x939f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A3BC
c3_at 0x93a2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A3BF
c3_at 0x93a5, 3, mov edx, dword [byte eax + 0x44] ; VA=0068A3C2
c3_at 0x93a8, 3, mov eax, dword [byte ebp + 8] ; VA=0068A3C5
c3_at 0x93ab, 5, call near 0x405454 ; VA=0068A3C8
c3_at 0x93b0, 1, pop ebp ; VA=0068A3CD
c3_at 0x93b1, 3, ret 4 ; VA=0068A3CE
opaque 0x93b4, 0x2897d1, 0x3
c3_at 0x93b7, 1, push ebp ; VA=0068A3D4
c3_at 0x93b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A3D5
c3_at 0x93ba, 5, call near 0x705944 ; VA=0068A3D7
c3_at 0x93bf, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A3DC
c3_at 0x93c2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A3DF
c3_at 0x93c5, 3, add eax, strict byte 0x48 ; VA=0068A3E2
c3_at 0x93c8, 3, mov edx, dword [byte ebp + 8] ; VA=0068A3E5
c3_at 0x93cb, 5, call near 0x405454 ; VA=0068A3E8
c3_at 0x93d0, 1, pop ebp ; VA=0068A3ED
c3_at 0x93d1, 3, ret 4 ; VA=0068A3EE
opaque 0x93d4, 0x2897f1, 0x3
c3_at 0x93d7, 1, push ebp ; VA=0068A3F4
c3_at 0x93d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A3F5
c3_at 0x93da, 5, call near 0x705944 ; VA=0068A3F7
c3_at 0x93df, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A3FC
c3_at 0x93e2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A3FF
c3_at 0x93e5, 3, mov edx, dword [byte eax + 0x48] ; VA=0068A402
c3_at 0x93e8, 3, mov eax, dword [byte ebp + 8] ; VA=0068A405
c3_at 0x93eb, 5, call near 0x405454 ; VA=0068A408
c3_at 0x93f0, 1, pop ebp ; VA=0068A40D
c3_at 0x93f1, 3, ret 4 ; VA=0068A40E
opaque 0x93f4, 0x289811, 0x3
c3_at 0x93f7, 1, push ebp ; VA=0068A414
c3_at 0x93f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A415
c3_at 0x93fa, 5, call near 0x705944 ; VA=0068A417
c3_at 0x93ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A41C
c3_at 0x9402, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A41F
c3_at 0x9405, 3, add eax, strict byte 0x4c ; VA=0068A422
c3_at 0x9408, 3, mov edx, dword [byte ebp + 8] ; VA=0068A425
c3_at 0x940b, 5, call near 0x405454 ; VA=0068A428
c3_at 0x9410, 1, pop ebp ; VA=0068A42D
c3_at 0x9411, 3, ret 4 ; VA=0068A42E
opaque 0x9414, 0x289831, 0x3
c3_at 0x9417, 1, push ebp ; VA=0068A434
c3_at 0x9418, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A435
c3_at 0x941a, 5, call near 0x705944 ; VA=0068A437
c3_at 0x941f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A43C
c3_at 0x9422, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A43F
c3_at 0x9425, 3, mov edx, dword [byte eax + 0x4c] ; VA=0068A442
c3_at 0x9428, 3, mov eax, dword [byte ebp + 8] ; VA=0068A445
c3_at 0x942b, 5, call near 0x405454 ; VA=0068A448
c3_at 0x9430, 1, pop ebp ; VA=0068A44D
c3_at 0x9431, 3, ret 4 ; VA=0068A44E
opaque 0x9434, 0x289851, 0x3
c3_at 0x9437, 1, push ebp ; VA=0068A454
c3_at 0x9438, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A455
c3_at 0x943a, 5, call near 0x705944 ; VA=0068A457
c3_at 0x943f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A45C
c3_at 0x9442, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A45F
c3_at 0x9445, 3, add eax, strict byte 0x50 ; VA=0068A462
c3_at 0x9448, 3, mov edx, dword [byte ebp + 8] ; VA=0068A465
c3_at 0x944b, 5, call near 0x405454 ; VA=0068A468
c3_at 0x9450, 1, pop ebp ; VA=0068A46D
c3_at 0x9451, 3, ret 4 ; VA=0068A46E
opaque 0x9454, 0x289871, 0x3
c3_at 0x9457, 1, push ebp ; VA=0068A474
c3_at 0x9458, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A475
c3_at 0x945a, 5, call near 0x705944 ; VA=0068A477
c3_at 0x945f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A47C
c3_at 0x9462, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A47F
c3_at 0x9465, 3, mov edx, dword [byte eax + 0x50] ; VA=0068A482
c3_at 0x9468, 3, mov eax, dword [byte ebp + 8] ; VA=0068A485
c3_at 0x946b, 5, call near 0x405454 ; VA=0068A488
c3_at 0x9470, 1, pop ebp ; VA=0068A48D
c3_at 0x9471, 3, ret 4 ; VA=0068A48E
opaque 0x9474, 0x289891, 0x3
c3_at 0x9477, 1, push ebp ; VA=0068A494
c3_at 0x9478, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A495
c3_at 0x947a, 5, call near 0x705944 ; VA=0068A497
c3_at 0x947f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A49C
c3_at 0x9482, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A49F
c3_at 0x9485, 3, mov dl, byte [byte ebp + 8] ; VA=0068A4A2
c3_at 0x9488, 3, mov byte [byte eax + 0x56], dl ; VA=0068A4A5
c3_at 0x948b, 1, pop ebp ; VA=0068A4A8
c3_at 0x948c, 3, ret 4 ; VA=0068A4A9
c3_at 0x948f, 5, call near 0x705944 ; VA=0068A4AC
c3_at 0x9494, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A4B1
c3_at 0x9497, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A4B4
c3_at 0x949a, 3, mov al, byte [byte eax + 0x56] ; VA=0068A4B7
c3_at 0x949d, 1, ret ; VA=0068A4BA
opaque 0x949e, 0x2898bb, 0x1
c3_at 0x949f, 1, push ebp ; VA=0068A4BC
c3_at 0x94a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A4BD
c3_at 0x94a2, 5, call near 0x705944 ; VA=0068A4BF
c3_at 0x94a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A4C4
c3_at 0x94aa, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A4C7
c3_at 0x94ad, 3, mov dl, byte [byte ebp + 8] ; VA=0068A4CA
c3_at 0x94b0, 3, mov byte [byte eax + 0x54], dl ; VA=0068A4CD
c3_at 0x94b3, 1, pop ebp ; VA=0068A4D0
c3_at 0x94b4, 3, ret 4 ; VA=0068A4D1
c3_at 0x94b7, 5, call near 0x705944 ; VA=0068A4D4
c3_at 0x94bc, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A4D9
c3_at 0x94bf, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A4DC
c3_at 0x94c2, 3, mov al, byte [byte eax + 0x54] ; VA=0068A4DF
c3_at 0x94c5, 1, ret ; VA=0068A4E2
opaque 0x94c6, 0x2898e3, 0x1
c3_at 0x94c7, 1, push ebp ; VA=0068A4E4
c3_at 0x94c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A4E5
c3_at 0x94ca, 5, call near 0x705944 ; VA=0068A4E7
c3_at 0x94cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A4EC
c3_at 0x94d2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A4EF
c3_at 0x94d5, 3, mov dl, byte [byte ebp + 8] ; VA=0068A4F2
c3_at 0x94d8, 3, mov byte [byte eax + 0x55], dl ; VA=0068A4F5
c3_at 0x94db, 1, pop ebp ; VA=0068A4F8
c3_at 0x94dc, 3, ret 4 ; VA=0068A4F9
c3_at 0x94df, 5, call near 0x705944 ; VA=0068A4FC
c3_at 0x94e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A501
c3_at 0x94e7, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A504
c3_at 0x94ea, 3, mov al, byte [byte eax + 0x55] ; VA=0068A507
c3_at 0x94ed, 1, ret ; VA=0068A50A
opaque 0x94ee, 0x28990b, 0x1
c3_at 0x94ef, 1, push ebp ; VA=0068A50C
c3_at 0x94f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A50D
c3_at 0x94f2, 5, call near 0x705944 ; VA=0068A50F
c3_at 0x94f7, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A514
c3_at 0x94fa, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A517
c3_at 0x94fd, 3, mov dl, byte [byte ebp + 8] ; VA=0068A51A
c3_at 0x9500, 6, mov byte [dword eax + 0x8c], dl ; VA=0068A51D
c3_at 0x9506, 1, pop ebp ; VA=0068A523
c3_at 0x9507, 3, ret 4 ; VA=0068A524
opaque 0x950a, 0x289927, 0x1
c3_at 0x950b, 5, call near 0x705944 ; VA=0068A528
c3_at 0x9510, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A52D
c3_at 0x9513, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A530
c3_at 0x9516, 6, mov al, byte [dword eax + 0x8c] ; VA=0068A533
c3_at 0x951c, 1, ret ; VA=0068A539
opaque 0x951d, 0x28993a, 0x2
c3_at 0x951f, 1, push ebp ; VA=0068A53C
c3_at 0x9520, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A53D
c3_at 0x9522, 5, call near 0x705944 ; VA=0068A53F
c3_at 0x9527, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A544
c3_at 0x952a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A547
c3_at 0x952d, 3, mov dl, byte [byte ebp + 8] ; VA=0068A54A
c3_at 0x9530, 6, mov byte [dword eax + 0x8d], dl ; VA=0068A54D
c3_at 0x9536, 1, pop ebp ; VA=0068A553
c3_at 0x9537, 3, ret 4 ; VA=0068A554
opaque 0x953a, 0x289957, 0x1
c3_at 0x953b, 5, call near 0x705944 ; VA=0068A558
c3_at 0x9540, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A55D
c3_at 0x9543, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A560
c3_at 0x9546, 6, mov al, byte [dword eax + 0x8d] ; VA=0068A563
c3_at 0x954c, 1, ret ; VA=0068A569
opaque 0x954d, 0x28996a, 0x2
c3_at 0x954f, 1, push ebp ; VA=0068A56C
c3_at 0x9550, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A56D
c3_at 0x9552, 5, call near 0x705944 ; VA=0068A56F
c3_at 0x9557, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A574
c3_at 0x955a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A577
c3_at 0x955d, 3, mov eax, dword [byte eax + 0x58] ; VA=0068A57A
c3_at 0x9560, 3, mov edx, dword [byte eax + 0x20] ; VA=0068A57D
c3_at 0x9563, 3, mov eax, dword [byte ebp + 8] ; VA=0068A580
c3_at 0x9566, 5, call near 0x405454 ; VA=0068A583
c3_at 0x956b, 1, pop ebp ; VA=0068A588
c3_at 0x956c, 3, ret 4 ; VA=0068A589
c3_at 0x956f, 5, call near 0x705944 ; VA=0068A58C
c3_at 0x9574, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A591
c3_at 0x9577, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A594
c3_at 0x957a, 5, call near 0x73a814 ; VA=0068A597
c3_at 0x957f, 1, ret ; VA=0068A59C
opaque 0x9580, 0x28999d, 0x3
c3_at 0x9583, 1, push ebp ; VA=0068A5A0
c3_at 0x9584, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A5A1
c3_at 0x9586, 5, call near 0x705944 ; VA=0068A5A3
c3_at 0x958b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A5A8
c3_at 0x958e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A5AB
c3_at 0x9591, 3, lea edx, [byte eax + 0x64] ; VA=0068A5AE
c3_at 0x9594, 3, mov eax, dword [byte ebp + 8] ; VA=0068A5B1
c3_at 0x9597, 5, call near 0x405664 ; VA=0068A5B4
c3_at 0x959c, 1, pop ebp ; VA=0068A5B9
c3_at 0x959d, 3, ret 4 ; VA=0068A5BA
opaque 0x95a0, 0x2899bd, 0x3
c3_at 0x95a3, 1, push ebp ; VA=0068A5C0
c3_at 0x95a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A5C1
c3_at 0x95a6, 5, call near 0x705944 ; VA=0068A5C3
c3_at 0x95ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A5C8
c3_at 0x95ae, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A5CB
c3_at 0x95b1, 3, mov eax, dword [byte eax + 4] ; VA=0068A5CE
c3_at 0x95b4, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A5D1
c3_at 0x95b7, 5, call near 0x7e5fa8 ; VA=0068A5D4
c3_at 0x95bc, 3, mov edx, dword [byte ebp + 8] ; VA=0068A5D9
c3_at 0x95bf, 5, call near 0x7e5220 ; VA=0068A5DC
c3_at 0x95c4, 1, pop ebp ; VA=0068A5E1
c3_at 0x95c5, 3, ret 4 ; VA=0068A5E2
opaque 0x95c8, 0x2899e5, 0x3
c3_at 0x95cb, 1, push ebp ; VA=0068A5E8
c3_at 0x95cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A5E9
c3_at 0x95ce, 3, push dword [byte ebp + 0xc] ; VA=0068A5EB
c3_at 0x95d1, 3, push dword [byte ebp + 0x10] ; VA=0068A5EE
c3_at 0x95d4, 3, push dword [byte ebp + 0x14] ; VA=0068A5F1
c3_at 0x95d7, 2, push strict byte 1 ; VA=0068A5F4
c3_at 0x95d9, 5, call near 0x705944 ; VA=0068A5F6
c3_at 0x95de, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A5FB
c3_at 0x95e1, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A5FE
c3_at 0x95e4, 3, mov eax, dword [byte eax + 4] ; VA=0068A601
c3_at 0x95e7, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A604
c3_at 0x95ea, 5, call near 0x7e5fa8 ; VA=0068A607
c3_at 0x95ef, 3, mov ecx, dword [byte ebp + 0x18] ; VA=0068A60C
c3_at 0x95f2, 3, mov edx, dword [byte ebp + 8] ; VA=0068A60F
c3_at 0x95f5, 5, call near 0x7e4ba4 ; VA=0068A612
c3_at 0x95fa, 1, pop ebp ; VA=0068A617
c3_at 0x95fb, 3, ret 0x14 ; VA=0068A618
opaque 0x95fe, 0x289a1b, 0x1
c3_at 0x95ff, 1, push ebp ; VA=0068A61C
c3_at 0x9600, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A61D
c3_at 0x9602, 3, push dword [byte ebp + 0xc] ; VA=0068A61F
c3_at 0x9605, 3, push dword [byte ebp + 0x10] ; VA=0068A622
c3_at 0x9608, 3, push dword [byte ebp + 0x14] ; VA=0068A625
c3_at 0x960b, 3, mov al, byte [byte ebp + 0x1c] ; VA=0068A628
c3_at 0x960e, 1, push eax ; VA=0068A62B
c3_at 0x960f, 5, call near 0x705944 ; VA=0068A62C
c3_at 0x9614, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A631
c3_at 0x9617, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A634
c3_at 0x961a, 3, mov eax, dword [byte eax + 4] ; VA=0068A637
c3_at 0x961d, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A63A
c3_at 0x9620, 5, call near 0x7e5fa8 ; VA=0068A63D
c3_at 0x9625, 3, mov ecx, dword [byte ebp + 0x18] ; VA=0068A642
c3_at 0x9628, 3, mov edx, dword [byte ebp + 8] ; VA=0068A645
c3_at 0x962b, 5, call near 0x7e4ba4 ; VA=0068A648
c3_at 0x9630, 1, pop ebp ; VA=0068A64D
c3_at 0x9631, 3, ret 0x18 ; VA=0068A64E
opaque 0x9634, 0x289a51, 0x3
c3_at 0x9637, 5, call near 0x705944 ; VA=0068A654
c3_at 0x963c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A659
c3_at 0x963f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A65C
c3_at 0x9642, 3, mov eax, dword [byte eax + 4] ; VA=0068A65F
c3_at 0x9645, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A662
c3_at 0x9648, 5, call near 0x7e5fa8 ; VA=0068A665
c3_at 0x964d, 3, mov eax, dword [byte eax + 0xc] ; VA=0068A66A
c3_at 0x9650, 1, ret ; VA=0068A66D
opaque 0x9651, 0x289a6e, 0x2
c3_at 0x9653, 1, push ebp ; VA=0068A670
c3_at 0x9654, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A671
c3_at 0x9656, 1, push ebx ; VA=0068A673
c3_at 0x9657, 1, push esi ; VA=0068A674
c3_at 0x9658, 3, mov ebx, dword [byte ebp + 8] ; VA=0068A675
c3_at 0x965b, 5, call near 0x705944 ; VA=0068A678
c3_at 0x9660, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A67D
c3_at 0x9663, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A680
c3_at 0x9666, 3, mov eax, dword [byte eax + 4] ; VA=0068A683
c3_at 0x9669, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A686
c3_at 0x966c, 5, call near 0x7e5fa8 ; VA=0068A689
c3_at 0x9671, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068A68E
c3_at 0x9673, 3, cmp ebx, strict byte -1 ; VA=0068A690
c3_at 0x9676, 2, jle short 0x68a6a5 ; VA=0068A693
c3_at 0x9678, 3, cmp ebx, dword [byte esi + 0xc] ; VA=0068A695
c3_at 0x967b, 2, jge short 0x68a6a5 ; VA=0068A698
c3_at 0x967d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A69A
c3_at 0x967f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A69C
c3_at 0x9681, 5, call near 0x7e4a40 ; VA=0068A69E
c3_at 0x9686, 2, jmp short 0x68a6a7 ; VA=0068A6A3
c3_at 0x9688, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A6A5
c3_at 0x968a, 1, pop esi ; VA=0068A6A7
c3_at 0x968b, 1, pop ebx ; VA=0068A6A8
c3_at 0x968c, 1, pop ebp ; VA=0068A6A9
c3_at 0x968d, 3, ret 4 ; VA=0068A6AA
opaque 0x9690, 0x289aad, 0x3
c3_at 0x9693, 1, push ebp ; VA=0068A6B0
c3_at 0x9694, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A6B1
c3_at 0x9696, 3, add esp, strict byte -0xc ; VA=0068A6B3
c3_at 0x9699, 3, push dword [byte ebp + 8] ; VA=0068A6B6
c3_at 0x969c, 3, push dword [byte ebp + 0xc] ; VA=0068A6B9
c3_at 0x969f, 3, push dword [byte ebp + 0x10] ; VA=0068A6BC
c3_at 0x96a2, 3, lea eax, [byte ebp - 0xc] ; VA=0068A6BF
c3_at 0x96a5, 5, call near 0x4a2144 ; VA=0068A6C2
c3_at 0x96aa, 3, lea eax, [byte ebp - 0xc] ; VA=0068A6C7
c3_at 0x96ad, 1, push eax ; VA=0068A6CA
c3_at 0x96ae, 5, call near 0x705944 ; VA=0068A6CB
c3_at 0x96b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A6D0
c3_at 0x96b6, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A6D3
c3_at 0x96b9, 3, mov eax, dword [byte eax + 4] ; VA=0068A6D6
c3_at 0x96bc, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A6D9
c3_at 0x96bf, 5, call near 0x7e5fa8 ; VA=0068A6DC
c3_at 0x96c4, 1, pop edx ; VA=0068A6E1
c3_at 0x96c5, 5, call near 0x7e4d2c ; VA=0068A6E2
c3_at 0x96ca, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068A6E7
c3_at 0x96cc, 1, pop ebp ; VA=0068A6E9
c3_at 0x96cd, 3, ret 0xc ; VA=0068A6EA
opaque 0x96d0, 0x289aed, 0x3
c3_at 0x96d3, 1, push ebp ; VA=0068A6F0
c3_at 0x96d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A6F1
c3_at 0x96d6, 1, push ebx ; VA=0068A6F3
c3_at 0x96d7, 1, push esi ; VA=0068A6F4
c3_at 0x96d8, 1, push edi ; VA=0068A6F5
c3_at 0x96d9, 3, mov edi, dword [byte ebp + 0xc] ; VA=0068A6F6
c3_at 0x96dc, 3, mov ebx, dword [byte ebp + 8] ; VA=0068A6F9
c3_at 0x96df, 5, call near 0x705944 ; VA=0068A6FC
c3_at 0x96e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A701
c3_at 0x96e7, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A704
c3_at 0x96ea, 3, mov eax, dword [byte eax + 4] ; VA=0068A707
c3_at 0x96ed, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A70A
c3_at 0x96f0, 5, call near 0x7e5fa8 ; VA=0068A70D
c3_at 0x96f5, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068A712
c3_at 0x96f7, 3, cmp ebx, strict byte -1 ; VA=0068A714
c3_at 0x96fa, 2, jle short 0x68a750 ; VA=0068A717
c3_at 0x96fc, 3, cmp ebx, dword [byte esi + 0xc] ; VA=0068A719
c3_at 0x96ff, 2, jge short 0x68a750 ; VA=0068A71C
c3_at 0x9701, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A71E
c3_at 0x9703, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A720
c3_at 0x9705, 5, call near 0x7e4a40 ; VA=0068A722
c3_at 0x970a, 3, mov eax, dword [byte eax + 0x10] ; VA=0068A727
c3_at 0x970d, 2, mov dword [edi], eax ; VA=0068A72A
c3_at 0x970f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A72C
c3_at 0x9711, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A72E
c3_at 0x9713, 5, call near 0x7e4a40 ; VA=0068A730
c3_at 0x9718, 3, mov eax, dword [byte eax + 0x14] ; VA=0068A735
c3_at 0x971b, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068A738
c3_at 0x971e, 2, mov dword [edx], eax ; VA=0068A73B
c3_at 0x9720, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A73D
c3_at 0x9722, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A73F
c3_at 0x9724, 5, call near 0x7e4a40 ; VA=0068A741
c3_at 0x9729, 3, mov eax, dword [byte eax + 0x18] ; VA=0068A746
c3_at 0x972c, 3, mov edx, dword [byte ebp + 0x14] ; VA=0068A749
c3_at 0x972f, 2, mov dword [edx], eax ; VA=0068A74C
c3_at 0x9731, 2, jmp short 0x68a762 ; VA=0068A74E
c3_at 0x9733, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A750
c3_at 0x9735, 2, mov dword [edi], eax ; VA=0068A752
c3_at 0x9737, 3, mov eax, dword [byte ebp + 0x10] ; VA=0068A754
c3_at 0x973a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068A757
c3_at 0x973c, 2, mov dword [eax], edx ; VA=0068A759
c3_at 0x973e, 3, mov eax, dword [byte ebp + 0x14] ; VA=0068A75B
c3_at 0x9741, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068A75E
c3_at 0x9743, 2, mov dword [eax], edx ; VA=0068A760
c3_at 0x9745, 1, pop edi ; VA=0068A762
c3_at 0x9746, 1, pop esi ; VA=0068A763
c3_at 0x9747, 1, pop ebx ; VA=0068A764
c3_at 0x9748, 1, pop ebp ; VA=0068A765
c3_at 0x9749, 3, ret 0x10 ; VA=0068A766
opaque 0x974c, 0x289b69, 0x3
c3_at 0x974f, 1, push ebp ; VA=0068A76C
c3_at 0x9750, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A76D
c3_at 0x9752, 3, add esp, strict byte -0xc ; VA=0068A76F
c3_at 0x9755, 1, push ebx ; VA=0068A772
c3_at 0x9756, 1, push esi ; VA=0068A773
c3_at 0x9757, 5, call near 0x705944 ; VA=0068A774
c3_at 0x975c, 3, mov edx, dword [byte ebp + 8] ; VA=0068A779
c3_at 0x975f, 5, call near 0x706090 ; VA=0068A77C
c3_at 0x9764, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A781
c3_at 0x9766, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A783
c3_at 0x9768, 2, je short 0x68a7b2 ; VA=0068A785
c3_at 0x976a, 3, lea edx, [byte ebp - 0xc] ; VA=0068A787
c3_at 0x976d, 3, mov eax, dword [byte ebx + 0x44] ; VA=0068A78A
c3_at 0x9770, 5, call near 0x890d28 ; VA=0068A78D
c3_at 0x9775, 5, call near 0x705944 ; VA=0068A792
c3_at 0x977a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A797
c3_at 0x977d, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A79A
c3_at 0x9780, 3, mov eax, dword [byte eax + 4] ; VA=0068A79D
c3_at 0x9783, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A7A0
c3_at 0x9786, 5, call near 0x7e5fa8 ; VA=0068A7A3
c3_at 0x978b, 3, lea edx, [byte ebp - 0xc] ; VA=0068A7A8
c3_at 0x978e, 5, call near 0x7e4d2c ; VA=0068A7AB
c3_at 0x9793, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068A7B0
c3_at 0x9795, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A7B2
c3_at 0x9797, 1, pop esi ; VA=0068A7B4
c3_at 0x9798, 1, pop ebx ; VA=0068A7B5
c3_at 0x9799, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068A7B6
c3_at 0x979b, 1, pop ebp ; VA=0068A7B8
c3_at 0x979c, 3, ret 4 ; VA=0068A7B9
c3_at 0x979f, 1, push ebp ; VA=0068A7BC
c3_at 0x97a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A7BD
c3_at 0x97a2, 1, push ebx ; VA=0068A7BF
c3_at 0x97a3, 1, push esi ; VA=0068A7C0
c3_at 0x97a4, 5, call near 0x705944 ; VA=0068A7C1
c3_at 0x97a9, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A7C6
c3_at 0x97ac, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A7C9
c3_at 0x97af, 3, mov eax, dword [byte eax + 4] ; VA=0068A7CC
c3_at 0x97b2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A7CF
c3_at 0x97b5, 5, call near 0x7e5fa8 ; VA=0068A7D2
c3_at 0x97ba, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068A7D7
c3_at 0x97bc, 5, call near 0x705944 ; VA=0068A7D9
c3_at 0x97c1, 3, mov edx, dword [byte ebp + 8] ; VA=0068A7DE
c3_at 0x97c4, 5, call near 0x7063ac ; VA=0068A7E1
c3_at 0x97c9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A7E6
c3_at 0x97cb, 5, call near 0x705944 ; VA=0068A7E8
c3_at 0x97d0, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A7ED
c3_at 0x97d3, 5, call near 0x7063ac ; VA=0068A7F0
c3_at 0x97d8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A7F5
c3_at 0x97da, 2, je short 0x68a808 ; VA=0068A7F7
c3_at 0x97dc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A7F9
c3_at 0x97de, 2, je short 0x68a808 ; VA=0068A7FB
c3_at 0x97e0, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0068A7FD
c3_at 0x97e2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A7FF
c3_at 0x97e4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A801
c3_at 0x97e6, 5, call near 0x7e5c58 ; VA=0068A803
c3_at 0x97eb, 1, pop esi ; VA=0068A808
c3_at 0x97ec, 1, pop ebx ; VA=0068A809
c3_at 0x97ed, 1, pop ebp ; VA=0068A80A
c3_at 0x97ee, 3, ret 8 ; VA=0068A80B
opaque 0x97f1, 0x289c0e, 0x2
c3_at 0x97f3, 1, push ebp ; VA=0068A810
c3_at 0x97f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A811
c3_at 0x97f6, 1, push ebx ; VA=0068A813
c3_at 0x97f7, 1, push esi ; VA=0068A814
c3_at 0x97f8, 5, call near 0x705944 ; VA=0068A815
c3_at 0x97fd, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A81A
c3_at 0x9800, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A81D
c3_at 0x9803, 3, mov eax, dword [byte eax + 4] ; VA=0068A820
c3_at 0x9806, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A823
c3_at 0x9809, 5, call near 0x7e5fa8 ; VA=0068A826
c3_at 0x980e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068A82B
c3_at 0x9810, 5, call near 0x705944 ; VA=0068A82D
c3_at 0x9815, 3, mov edx, dword [byte ebp + 8] ; VA=0068A832
c3_at 0x9818, 5, call near 0x7063ac ; VA=0068A835
c3_at 0x981d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A83A
c3_at 0x981f, 5, call near 0x705944 ; VA=0068A83C
c3_at 0x9824, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A841
c3_at 0x9827, 5, call near 0x7063ac ; VA=0068A844
c3_at 0x982c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A849
c3_at 0x982e, 2, je short 0x68a85c ; VA=0068A84B
c3_at 0x9830, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A84D
c3_at 0x9832, 2, je short 0x68a85c ; VA=0068A84F
c3_at 0x9834, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0068A851
c3_at 0x9836, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A853
c3_at 0x9838, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A855
c3_at 0x983a, 5, call near 0x7e5cb0 ; VA=0068A857
c3_at 0x983f, 1, pop esi ; VA=0068A85C
c3_at 0x9840, 1, pop ebx ; VA=0068A85D
c3_at 0x9841, 1, pop ebp ; VA=0068A85E
c3_at 0x9842, 3, ret 8 ; VA=0068A85F
opaque 0x9845, 0x289c62, 0x2
c3_at 0x9847, 5, call near 0x705944 ; VA=0068A864
c3_at 0x984c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A869
c3_at 0x984f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A86C
c3_at 0x9852, 3, mov eax, dword [byte eax + 4] ; VA=0068A86F
c3_at 0x9855, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A872
c3_at 0x9858, 5, call near 0x7e5fa8 ; VA=0068A875
c3_at 0x985d, 5, call near 0x7e4f34 ; VA=0068A87A
c3_at 0x9862, 1, ret ; VA=0068A87F
c3_at 0x9863, 1, push ebp ; VA=0068A880
c3_at 0x9864, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A881
c3_at 0x9866, 3, push dword [byte ebp + 8] ; VA=0068A883
c3_at 0x9869, 5, call near 0x705944 ; VA=0068A886
c3_at 0x986e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A88B
c3_at 0x9871, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A88E
c3_at 0x9874, 3, mov eax, dword [byte eax + 4] ; VA=0068A891
c3_at 0x9877, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A894
c3_at 0x987a, 5, call near 0x7e5fa8 ; VA=0068A897
c3_at 0x987f, 5, call near 0x7e4ff8 ; VA=0068A89C
c3_at 0x9884, 1, pop ebp ; VA=0068A8A1
c3_at 0x9885, 3, ret 4 ; VA=0068A8A2
opaque 0x9888, 0x289ca5, 0x3
c3_at 0x988b, 1, push ebp ; VA=0068A8A8
c3_at 0x988c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A8A9
c3_at 0x988e, 5, call near 0x705944 ; VA=0068A8AB
c3_at 0x9893, 3, mov edx, dword [byte ebp + 8] ; VA=0068A8B0
c3_at 0x9896, 5, call near 0x7063ac ; VA=0068A8B3
c3_at 0x989b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A8B8
c3_at 0x989d, 2, je short 0x68a8c4 ; VA=0068A8BA
c3_at 0x989f, 3, mov eax, dword [byte eax + 0x28] ; VA=0068A8BC
c3_at 0x98a2, 3, mov eax, dword [byte eax + 8] ; VA=0068A8BF
c3_at 0x98a5, 2, jmp short 0x68a8c6 ; VA=0068A8C2
c3_at 0x98a7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A8C4
c3_at 0x98a9, 1, pop ebp ; VA=0068A8C6
c3_at 0x98aa, 3, ret 4 ; VA=0068A8C7
opaque 0x98ad, 0x289cca, 0x2
c3_at 0x98af, 1, push ebp ; VA=0068A8CC
c3_at 0x98b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A8CD
c3_at 0x98b2, 1, push ebx ; VA=0068A8CF
c3_at 0x98b3, 5, call near 0x705944 ; VA=0068A8D0
c3_at 0x98b8, 3, mov edx, dword [byte ebp + 8] ; VA=0068A8D5
c3_at 0x98bb, 5, call near 0x7063ac ; VA=0068A8D8
c3_at 0x98c0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A8DD
c3_at 0x98c2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A8DF
c3_at 0x98c4, 2, je short 0x68a8f0 ; VA=0068A8E1
c3_at 0x98c6, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A8E3
c3_at 0x98c9, 3, mov eax, dword [byte ebx + 0x28] ; VA=0068A8E6
c3_at 0x98cc, 5, call near 0x424d50 ; VA=0068A8E9
c3_at 0x98d1, 2, jmp short 0x68a8f2 ; VA=0068A8EE
c3_at 0x98d3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A8F0
c3_at 0x98d5, 1, pop ebx ; VA=0068A8F2
c3_at 0x98d6, 1, pop ebp ; VA=0068A8F3
c3_at 0x98d7, 3, ret 8 ; VA=0068A8F4
opaque 0x98da, 0x289cf7, 0x1
c3_at 0x98db, 1, push ebp ; VA=0068A8F8
c3_at 0x98dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A8F9
c3_at 0x98de, 1, push ebx ; VA=0068A8FB
c3_at 0x98df, 1, push esi ; VA=0068A8FC
c3_at 0x98e0, 1, push edi ; VA=0068A8FD
c3_at 0x98e1, 3, mov edi, dword [byte ebp + 0x14] ; VA=0068A8FE
c3_at 0x98e4, 3, mov esi, dword [byte ebp + 0x10] ; VA=0068A901
c3_at 0x98e7, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0068A904
c3_at 0x98ea, 5, call near 0x705944 ; VA=0068A907
c3_at 0x98ef, 3, mov edx, dword [byte ebp + 8] ; VA=0068A90C
c3_at 0x98f2, 5, call near 0x7063ac ; VA=0068A90F
c3_at 0x98f7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A914
c3_at 0x98f9, 2, je short 0x68a929 ; VA=0068A916
c3_at 0x98fb, 3, mov edx, dword [byte eax + 0x10] ; VA=0068A918
c3_at 0x98fe, 2, mov dword [ebx], edx ; VA=0068A91B
c3_at 0x9900, 3, mov edx, dword [byte eax + 0x14] ; VA=0068A91D
c3_at 0x9903, 2, mov dword [esi], edx ; VA=0068A920
c3_at 0x9905, 3, mov eax, dword [byte eax + 0x18] ; VA=0068A922
c3_at 0x9908, 2, mov dword [edi], eax ; VA=0068A925
c3_at 0x990a, 2, jmp short 0x68a935 ; VA=0068A927
c3_at 0x990c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A929
c3_at 0x990e, 2, mov dword [ebx], eax ; VA=0068A92B
c3_at 0x9910, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A92D
c3_at 0x9912, 2, mov dword [esi], eax ; VA=0068A92F
c3_at 0x9914, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A931
c3_at 0x9916, 2, mov dword [edi], eax ; VA=0068A933
c3_at 0x9918, 1, pop edi ; VA=0068A935
c3_at 0x9919, 1, pop esi ; VA=0068A936
c3_at 0x991a, 1, pop ebx ; VA=0068A937
c3_at 0x991b, 1, pop ebp ; VA=0068A938
c3_at 0x991c, 3, ret 0x10 ; VA=0068A939
c3_at 0x991f, 1, push ebp ; VA=0068A93C
c3_at 0x9920, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A93D
c3_at 0x9922, 5, call near 0x705944 ; VA=0068A93F
c3_at 0x9927, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A944
c3_at 0x992a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A947
c3_at 0x992d, 3, mov eax, dword [byte eax + 4] ; VA=0068A94A
c3_at 0x9930, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A94D
c3_at 0x9933, 5, call near 0x7e5fa8 ; VA=0068A950
c3_at 0x9938, 3, mov edx, dword [byte ebp + 8] ; VA=0068A955
c3_at 0x993b, 5, call near 0x7e5ce4 ; VA=0068A958
c3_at 0x9940, 1, pop ebp ; VA=0068A95D
c3_at 0x9941, 3, ret 4 ; VA=0068A95E
opaque 0x9944, 0x289d61, 0x3
c3_at 0x9947, 1, push ebp ; VA=0068A964
c3_at 0x9948, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A965
c3_at 0x994a, 5, call near 0x705944 ; VA=0068A967
c3_at 0x994f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A96C
c3_at 0x9952, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A96F
c3_at 0x9955, 3, mov eax, dword [byte eax + 4] ; VA=0068A972
c3_at 0x9958, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A975
c3_at 0x995b, 5, call near 0x7e5fa8 ; VA=0068A978
c3_at 0x9960, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0068A97D
c3_at 0x9963, 3, mov edx, dword [byte ebp + 8] ; VA=0068A980
c3_at 0x9966, 5, call near 0x7e5d1c ; VA=0068A983
c3_at 0x996b, 1, pop ebp ; VA=0068A988
c3_at 0x996c, 3, ret 8 ; VA=0068A989
c3_at 0x996f, 1, push ebp ; VA=0068A98C
c3_at 0x9970, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A98D
c3_at 0x9972, 1, push ebx ; VA=0068A98F
c3_at 0x9973, 1, push esi ; VA=0068A990
c3_at 0x9974, 5, call near 0x705944 ; VA=0068A991
c3_at 0x9979, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068A996
c3_at 0x997c, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A999
c3_at 0x997f, 3, mov eax, dword [byte eax + 4] ; VA=0068A99C
c3_at 0x9982, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068A99F
c3_at 0x9985, 5, call near 0x7e5fa8 ; VA=0068A9A2
c3_at 0x998a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068A9A7
c3_at 0x998c, 5, call near 0x705944 ; VA=0068A9A9
c3_at 0x9991, 3, mov edx, dword [byte ebp + 8] ; VA=0068A9AE
c3_at 0x9994, 5, call near 0x7063ac ; VA=0068A9B1
c3_at 0x9999, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068A9B6
c3_at 0x999b, 5, call near 0x705944 ; VA=0068A9B8
c3_at 0x99a0, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068A9BD
c3_at 0x99a3, 5, call near 0x7063ac ; VA=0068A9C0
c3_at 0x99a8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068A9C5
c3_at 0x99aa, 2, je short 0x68a9dc ; VA=0068A9C7
c3_at 0x99ac, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A9C9
c3_at 0x99ae, 2, je short 0x68a9dc ; VA=0068A9CB
c3_at 0x99b0, 2, push strict byte 1 ; VA=0068A9CD
c3_at 0x99b2, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0068A9CF
c3_at 0x99b4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068A9D1
c3_at 0x99b6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068A9D3
c3_at 0x99b8, 5, call near 0x7e56bc ; VA=0068A9D5
c3_at 0x99bd, 2, jmp short 0x68a9de ; VA=0068A9DA
c3_at 0x99bf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A9DC
c3_at 0x99c1, 1, pop esi ; VA=0068A9DE
c3_at 0x99c2, 1, pop ebx ; VA=0068A9DF
c3_at 0x99c3, 1, pop ebp ; VA=0068A9E0
c3_at 0x99c4, 3, ret 8 ; VA=0068A9E1
c3_at 0x99c7, 1, push ebp ; VA=0068A9E4
c3_at 0x99c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068A9E5
c3_at 0x99ca, 5, call near 0x705944 ; VA=0068A9E7
c3_at 0x99cf, 3, mov edx, dword [byte ebp + 8] ; VA=0068A9EC
c3_at 0x99d2, 5, call near 0x7063ac ; VA=0068A9EF
c3_at 0x99d7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068A9F4
c3_at 0x99d9, 2, je short 0x68a9fd ; VA=0068A9F6
c3_at 0x99db, 3, mov eax, dword [byte eax + 0x20] ; VA=0068A9F8
c3_at 0x99de, 2, jmp short 0x68a9ff ; VA=0068A9FB
c3_at 0x99e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068A9FD
c3_at 0x99e2, 1, pop ebp ; VA=0068A9FF
c3_at 0x99e3, 3, ret 4 ; VA=0068AA00
opaque 0x99e6, 0x289e03, 0x1
c3_at 0x99e7, 1, push ebp ; VA=0068AA04
c3_at 0x99e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AA05
c3_at 0x99ea, 3, add esp, strict byte -0xc ; VA=0068AA07
c3_at 0x99ed, 1, push ebx ; VA=0068AA0A
c3_at 0x99ee, 5, call near 0x705944 ; VA=0068AA0B
c3_at 0x99f3, 3, mov edx, dword [byte ebp + 8] ; VA=0068AA10
c3_at 0x99f6, 5, call near 0x7063ac ; VA=0068AA13
c3_at 0x99fb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AA18
c3_at 0x99fd, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AA1A
c3_at 0x99ff, 2, je short 0x68aa39 ; VA=0068AA1C
c3_at 0x9a01, 3, push dword [byte ebp + 0xc] ; VA=0068AA1E
c3_at 0x9a04, 3, push dword [byte ebp + 0x10] ; VA=0068AA21
c3_at 0x9a07, 3, push dword [byte ebp + 0x14] ; VA=0068AA24
c3_at 0x9a0a, 3, lea eax, [byte ebp - 0xc] ; VA=0068AA27
c3_at 0x9a0d, 5, call near 0x4a2144 ; VA=0068AA2A
c3_at 0x9a12, 3, lea edx, [byte ebp - 0xc] ; VA=0068AA2F
c3_at 0x9a15, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068AA32
c3_at 0x9a17, 5, call near 0x7e4758 ; VA=0068AA34
c3_at 0x9a1c, 1, pop ebx ; VA=0068AA39
c3_at 0x9a1d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068AA3A
c3_at 0x9a1f, 1, pop ebp ; VA=0068AA3C
c3_at 0x9a20, 3, ret 0x10 ; VA=0068AA3D
c3_at 0x9a23, 1, push ebp ; VA=0068AA40
c3_at 0x9a24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AA41
c3_at 0x9a26, 1, push ebx ; VA=0068AA43
c3_at 0x9a27, 1, push esi ; VA=0068AA44
c3_at 0x9a28, 5, call near 0x705944 ; VA=0068AA45
c3_at 0x9a2d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AA4A
c3_at 0x9a30, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AA4D
c3_at 0x9a33, 3, mov eax, dword [byte eax + 4] ; VA=0068AA50
c3_at 0x9a36, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AA53
c3_at 0x9a39, 5, call near 0x7e5fa8 ; VA=0068AA56
c3_at 0x9a3e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068AA5B
c3_at 0x9a40, 5, call near 0x705944 ; VA=0068AA5D
c3_at 0x9a45, 3, mov edx, dword [byte ebp + 8] ; VA=0068AA62
c3_at 0x9a48, 5, call near 0x7063ac ; VA=0068AA65
c3_at 0x9a4d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AA6A
c3_at 0x9a4f, 5, call near 0x705944 ; VA=0068AA6C
c3_at 0x9a54, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AA71
c3_at 0x9a57, 5, call near 0x7063ac ; VA=0068AA74
c3_at 0x9a5c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AA79
c3_at 0x9a5e, 2, je short 0x68aa8e ; VA=0068AA7B
c3_at 0x9a60, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AA7D
c3_at 0x9a62, 2, je short 0x68aa8e ; VA=0068AA7F
c3_at 0x9a64, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0068AA81
c3_at 0x9a66, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068AA83
c3_at 0x9a68, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068AA85
c3_at 0x9a6a, 5, call near 0x7e56fc ; VA=0068AA87
c3_at 0x9a6f, 2, jmp short 0x68aa90 ; VA=0068AA8C
c3_at 0x9a71, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068AA8E
c3_at 0x9a73, 1, pop esi ; VA=0068AA90
c3_at 0x9a74, 1, pop ebx ; VA=0068AA91
c3_at 0x9a75, 1, pop ebp ; VA=0068AA92
c3_at 0x9a76, 3, ret 8 ; VA=0068AA93
opaque 0x9a79, 0x289e96, 0x2
c3_at 0x9a7b, 1, push ebp ; VA=0068AA98
c3_at 0x9a7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AA99
c3_at 0x9a7e, 1, push ebx ; VA=0068AA9B
c3_at 0x9a7f, 1, push esi ; VA=0068AA9C
c3_at 0x9a80, 5, call near 0x705944 ; VA=0068AA9D
c3_at 0x9a85, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AAA2
c3_at 0x9a88, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AAA5
c3_at 0x9a8b, 3, mov eax, dword [byte eax + 4] ; VA=0068AAA8
c3_at 0x9a8e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AAAB
c3_at 0x9a91, 5, call near 0x7e5fa8 ; VA=0068AAAE
c3_at 0x9a96, 5, call near 0x705944 ; VA=0068AAB3
c3_at 0x9a9b, 3, mov edx, dword [byte ebp + 8] ; VA=0068AAB8
c3_at 0x9a9e, 5, call near 0x7063ac ; VA=0068AABB
c3_at 0x9aa3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AAC0
c3_at 0x9aa5, 5, call near 0x705944 ; VA=0068AAC2
c3_at 0x9aaa, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AAC7
c3_at 0x9aad, 5, call near 0x7063ac ; VA=0068AACA
c3_at 0x9ab2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068AACF
c3_at 0x9ab4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AAD1
c3_at 0x9ab6, 2, je short 0x68aafb ; VA=0068AAD3
c3_at 0x9ab8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0068AAD5
c3_at 0x9aba, 2, je short 0x68aafb ; VA=0068AAD7
c3_at 0x9abc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068AAD9
c3_at 0x9abe, 3, mov eax, dword [byte ebx + 0x28] ; VA=0068AADB
c3_at 0x9ac1, 5, call near 0x424dac ; VA=0068AADE
c3_at 0x9ac6, 1, inc eax ; VA=0068AAE3
c3_at 0x9ac7, 2, jg short 0x68aaf3 ; VA=0068AAE4
c3_at 0x9ac9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068AAE6
c3_at 0x9acb, 3, mov eax, dword [byte esi + 0x28] ; VA=0068AAE8
c3_at 0x9ace, 5, call near 0x424dac ; VA=0068AAEB
c3_at 0x9ad3, 1, inc eax ; VA=0068AAF0
c3_at 0x9ad4, 2, jle short 0x68aaf7 ; VA=0068AAF1
c3_at 0x9ad6, 2, mov al, strict byte 1 ; VA=0068AAF3
c3_at 0x9ad8, 2, jmp short 0x68aafd ; VA=0068AAF5
c3_at 0x9ada, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068AAF7
c3_at 0x9adc, 2, jmp short 0x68aafd ; VA=0068AAF9
c3_at 0x9ade, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068AAFB
c3_at 0x9ae0, 1, pop esi ; VA=0068AAFD
c3_at 0x9ae1, 1, pop ebx ; VA=0068AAFE
c3_at 0x9ae2, 1, pop ebp ; VA=0068AAFF
c3_at 0x9ae3, 3, ret 8 ; VA=0068AB00
opaque 0x9ae6, 0x289f03, 0x1
c3_at 0x9ae7, 1, push ebp ; VA=0068AB04
c3_at 0x9ae8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AB05
c3_at 0x9aea, 5, call near 0x705944 ; VA=0068AB07
c3_at 0x9aef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AB0C
c3_at 0x9af2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AB0F
c3_at 0x9af5, 3, mov eax, dword [byte eax + 4] ; VA=0068AB12
c3_at 0x9af8, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AB15
c3_at 0x9afb, 5, call near 0x7e5fa8 ; VA=0068AB18
c3_at 0x9b00, 3, mov edx, dword [byte ebp + 8] ; VA=0068AB1D
c3_at 0x9b03, 5, call near 0x7e5e24 ; VA=0068AB20
c3_at 0x9b08, 1, pop ebp ; VA=0068AB25
c3_at 0x9b09, 3, ret 4 ; VA=0068AB26
opaque 0x9b0c, 0x289f29, 0x3
c3_at 0x9b0f, 1, push ebp ; VA=0068AB2C
c3_at 0x9b10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AB2D
c3_at 0x9b12, 5, call near 0x705944 ; VA=0068AB2F
c3_at 0x9b17, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AB34
c3_at 0x9b1a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AB37
c3_at 0x9b1d, 3, mov eax, dword [byte eax + 4] ; VA=0068AB3A
c3_at 0x9b20, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AB3D
c3_at 0x9b23, 5, call near 0x7e5fa8 ; VA=0068AB40
c3_at 0x9b28, 5, call near 0x705944 ; VA=0068AB45
c3_at 0x9b2d, 3, mov edx, dword [byte ebp + 8] ; VA=0068AB4A
c3_at 0x9b30, 5, call near 0x7063ac ; VA=0068AB4D
c3_at 0x9b35, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AB52
c3_at 0x9b37, 2, je short 0x68ab5c ; VA=0068AB54
c3_at 0x9b39, 3, mov dl, byte [byte ebp + 0xc] ; VA=0068AB56
c3_at 0x9b3c, 3, mov byte [byte eax + 0x2c], dl ; VA=0068AB59
c3_at 0x9b3f, 1, pop ebp ; VA=0068AB5C
c3_at 0x9b40, 3, ret 8 ; VA=0068AB5D
c3_at 0x9b43, 1, push ebp ; VA=0068AB60
c3_at 0x9b44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AB61
c3_at 0x9b46, 3, add esp, strict byte -0xc ; VA=0068AB63
c3_at 0x9b49, 1, push ebx ; VA=0068AB66
c3_at 0x9b4a, 5, call near 0x705944 ; VA=0068AB67
c3_at 0x9b4f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AB6C
c3_at 0x9b52, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AB6F
c3_at 0x9b55, 3, mov eax, dword [byte eax + 4] ; VA=0068AB72
c3_at 0x9b58, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AB75
c3_at 0x9b5b, 5, call near 0x7e5fa8 ; VA=0068AB78
c3_at 0x9b60, 5, call near 0x705944 ; VA=0068AB7D
c3_at 0x9b65, 3, mov edx, dword [byte ebp + 8] ; VA=0068AB82
c3_at 0x9b68, 5, call near 0x7063ac ; VA=0068AB85
c3_at 0x9b6d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AB8A
c3_at 0x9b6f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AB8C
c3_at 0x9b71, 2, je short 0x68abb3 ; VA=0068AB8E
c3_at 0x9b73, 3, push dword [byte ebp + 0xc] ; VA=0068AB90
c3_at 0x9b76, 3, push dword [byte ebp + 0x10] ; VA=0068AB93
c3_at 0x9b79, 3, push dword [byte ebp + 0x14] ; VA=0068AB96
c3_at 0x9b7c, 3, lea eax, [byte ebp - 0xc] ; VA=0068AB99
c3_at 0x9b7f, 5, call near 0x4a2144 ; VA=0068AB9C
c3_at 0x9b84, 3, mov eax, dword [byte ebp - 0xc] ; VA=0068ABA1
c3_at 0x9b87, 3, mov dword [byte ebx + 0x30], eax ; VA=0068ABA4
c3_at 0x9b8a, 3, mov eax, dword [byte ebp - 8] ; VA=0068ABA7
c3_at 0x9b8d, 3, mov dword [byte ebx + 0x34], eax ; VA=0068ABAA
c3_at 0x9b90, 3, mov eax, dword [byte ebp - 4] ; VA=0068ABAD
c3_at 0x9b93, 3, mov dword [byte ebx + 0x38], eax ; VA=0068ABB0
c3_at 0x9b96, 1, pop ebx ; VA=0068ABB3
c3_at 0x9b97, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068ABB4
c3_at 0x9b99, 1, pop ebp ; VA=0068ABB6
c3_at 0x9b9a, 3, ret 0x10 ; VA=0068ABB7
opaque 0x9b9d, 0x289fba, 0x2
c3_at 0x9b9f, 1, push ebp ; VA=0068ABBC
c3_at 0x9ba0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068ABBD
c3_at 0x9ba2, 3, add esp, strict byte -0xc ; VA=0068ABBF
c3_at 0x9ba5, 1, push ebx ; VA=0068ABC2
c3_at 0x9ba6, 5, call near 0x705944 ; VA=0068ABC3
c3_at 0x9bab, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068ABC8
c3_at 0x9bae, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ABCB
c3_at 0x9bb1, 3, mov eax, dword [byte eax + 4] ; VA=0068ABCE
c3_at 0x9bb4, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ABD1
c3_at 0x9bb7, 5, call near 0x7e5fa8 ; VA=0068ABD4
c3_at 0x9bbc, 5, call near 0x705944 ; VA=0068ABD9
c3_at 0x9bc1, 3, mov edx, dword [byte ebp + 8] ; VA=0068ABDE
c3_at 0x9bc4, 5, call near 0x7063ac ; VA=0068ABE1
c3_at 0x9bc9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068ABE6
c3_at 0x9bcb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068ABE8
c3_at 0x9bcd, 2, je short 0x68ac0f ; VA=0068ABEA
c3_at 0x9bcf, 3, push dword [byte ebp + 0xc] ; VA=0068ABEC
c3_at 0x9bd2, 3, push dword [byte ebp + 0x10] ; VA=0068ABEF
c3_at 0x9bd5, 3, push dword [byte ebp + 0x14] ; VA=0068ABF2
c3_at 0x9bd8, 3, lea eax, [byte ebp - 0xc] ; VA=0068ABF5
c3_at 0x9bdb, 5, call near 0x4a2144 ; VA=0068ABF8
c3_at 0x9be0, 3, mov eax, dword [byte ebp - 0xc] ; VA=0068ABFD
c3_at 0x9be3, 3, mov dword [byte ebx + 0x3c], eax ; VA=0068AC00
c3_at 0x9be6, 3, mov eax, dword [byte ebp - 8] ; VA=0068AC03
c3_at 0x9be9, 3, mov dword [byte ebx + 0x40], eax ; VA=0068AC06
c3_at 0x9bec, 3, mov eax, dword [byte ebp - 4] ; VA=0068AC09
c3_at 0x9bef, 3, mov dword [byte ebx + 0x44], eax ; VA=0068AC0C
c3_at 0x9bf2, 1, pop ebx ; VA=0068AC0F
c3_at 0x9bf3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068AC10
c3_at 0x9bf5, 1, pop ebp ; VA=0068AC12
c3_at 0x9bf6, 3, ret 0x10 ; VA=0068AC13
opaque 0x9bf9, 0x28a016, 0x2
c3_at 0x9bfb, 1, push ebp ; VA=0068AC18
c3_at 0x9bfc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AC19
c3_at 0x9bfe, 5, call near 0x705944 ; VA=0068AC1B
c3_at 0x9c03, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AC20
c3_at 0x9c06, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AC23
c3_at 0x9c09, 3, mov eax, dword [byte eax + 4] ; VA=0068AC26
c3_at 0x9c0c, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AC29
c3_at 0x9c0f, 5, call near 0x7e5fa8 ; VA=0068AC2C
c3_at 0x9c14, 5, call near 0x705944 ; VA=0068AC31
c3_at 0x9c19, 3, mov edx, dword [byte ebp + 8] ; VA=0068AC36
c3_at 0x9c1c, 5, call near 0x7063ac ; VA=0068AC39
c3_at 0x9c21, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AC3E
c3_at 0x9c23, 2, je short 0x68ac48 ; VA=0068AC40
c3_at 0x9c25, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AC42
c3_at 0x9c28, 3, mov dword [byte eax + 0x48], edx ; VA=0068AC45
c3_at 0x9c2b, 1, pop ebp ; VA=0068AC48
c3_at 0x9c2c, 3, ret 8 ; VA=0068AC49
c3_at 0x9c2f, 1, push ebp ; VA=0068AC4C
c3_at 0x9c30, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AC4D
c3_at 0x9c32, 1, push ebx ; VA=0068AC4F
c3_at 0x9c33, 1, push esi ; VA=0068AC50
c3_at 0x9c34, 3, mov esi, dword [byte ebp + 8] ; VA=0068AC51
c3_at 0x9c37, 5, call near 0x705944 ; VA=0068AC54
c3_at 0x9c3c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AC59
c3_at 0x9c3f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AC5C
c3_at 0x9c42, 3, mov eax, dword [byte eax + 4] ; VA=0068AC5F
c3_at 0x9c45, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AC62
c3_at 0x9c48, 5, call near 0x7e5fa8 ; VA=0068AC65
c3_at 0x9c4d, 5, call near 0x705944 ; VA=0068AC6A
c3_at 0x9c52, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AC6F
c3_at 0x9c55, 5, call near 0x7063ac ; VA=0068AC72
c3_at 0x9c5a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AC77
c3_at 0x9c5c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AC79
c3_at 0x9c5e, 2, je short 0x68ac89 ; VA=0068AC7B
c3_at 0x9c60, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068AC7D
c3_at 0x9c62, 3, mov edx, dword [byte ebx + 8] ; VA=0068AC7F
c3_at 0x9c65, 5, call near 0x405454 ; VA=0068AC82
c3_at 0x9c6a, 2, jmp short 0x68ac90 ; VA=0068AC87
c3_at 0x9c6c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068AC89
c3_at 0x9c6e, 5, call near 0x405400 ; VA=0068AC8B
c3_at 0x9c73, 1, pop esi ; VA=0068AC90
c3_at 0x9c74, 1, pop ebx ; VA=0068AC91
c3_at 0x9c75, 1, pop ebp ; VA=0068AC92
c3_at 0x9c76, 3, ret 8 ; VA=0068AC93
opaque 0x9c79, 0x28a096, 0x2
c3_at 0x9c7b, 1, push ebp ; VA=0068AC98
c3_at 0x9c7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AC99
c3_at 0x9c7e, 1, push ebx ; VA=0068AC9B
c3_at 0x9c7f, 5, call near 0x705944 ; VA=0068AC9C
c3_at 0x9c84, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068ACA1
c3_at 0x9c87, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ACA4
c3_at 0x9c8a, 3, mov eax, dword [byte eax + 4] ; VA=0068ACA7
c3_at 0x9c8d, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ACAA
c3_at 0x9c90, 5, call near 0x7e5fa8 ; VA=0068ACAD
c3_at 0x9c95, 5, call near 0x705944 ; VA=0068ACB2
c3_at 0x9c9a, 3, mov edx, dword [byte ebp + 8] ; VA=0068ACB7
c3_at 0x9c9d, 5, call near 0x7063ac ; VA=0068ACBA
c3_at 0x9ca2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068ACBF
c3_at 0x9ca4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068ACC1
c3_at 0x9ca6, 2, je short 0x68acd0 ; VA=0068ACC3
c3_at 0x9ca8, 3, lea eax, [byte ebx + 8] ; VA=0068ACC5
c3_at 0x9cab, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068ACC8
c3_at 0x9cae, 5, call near 0x405454 ; VA=0068ACCB
c3_at 0x9cb3, 1, pop ebx ; VA=0068ACD0
c3_at 0x9cb4, 1, pop ebp ; VA=0068ACD1
c3_at 0x9cb5, 3, ret 8 ; VA=0068ACD2
opaque 0x9cb8, 0x28a0d5, 0x3
c3_at 0x9cbb, 5, call near 0x705944 ; VA=0068ACD8
c3_at 0x9cc0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068ACDD
c3_at 0x9cc3, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ACE0
c3_at 0x9cc6, 3, mov eax, dword [byte eax + 4] ; VA=0068ACE3
c3_at 0x9cc9, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ACE6
c3_at 0x9ccc, 5, call near 0x7e5fa8 ; VA=0068ACE9
c3_at 0x9cd1, 3, mov eax, dword [byte eax + 0x1c] ; VA=0068ACEE
c3_at 0x9cd4, 3, mov eax, dword [byte eax + 8] ; VA=0068ACF1
c3_at 0x9cd7, 1, ret ; VA=0068ACF4
opaque 0x9cd8, 0x28a0f5, 0x3
c3_at 0x9cdb, 1, push ebp ; VA=0068ACF8
c3_at 0x9cdc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068ACF9
c3_at 0x9cde, 3, add esp, strict byte -0xc ; VA=0068ACFB
c3_at 0x9ce1, 1, push ebx ; VA=0068ACFE
c3_at 0x9ce2, 1, push esi ; VA=0068ACFF
c3_at 0x9ce3, 1, push edi ; VA=0068AD00
c3_at 0x9ce4, 3, mov edi, dword [byte ebp + 0xc] ; VA=0068AD01
c3_at 0x9ce7, 3, mov esi, dword [byte ebp + 8] ; VA=0068AD04
c3_at 0x9cea, 5, call near 0x705944 ; VA=0068AD07
c3_at 0x9cef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AD0C
c3_at 0x9cf2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AD0F
c3_at 0x9cf5, 3, mov eax, dword [byte eax + 4] ; VA=0068AD12
c3_at 0x9cf8, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AD15
c3_at 0x9cfb, 5, call near 0x7e5fa8 ; VA=0068AD18
c3_at 0x9d00, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AD1D
c3_at 0x9d02, 3, mov eax, dword [byte ebx + 0x1c] ; VA=0068AD1F
c3_at 0x9d05, 3, cmp esi, dword [byte eax + 8] ; VA=0068AD22
c3_at 0x9d08, 2, jge short 0x68ad50 ; VA=0068AD25
c3_at 0x9d0a, 3, lea ecx, [byte ebp - 0xc] ; VA=0068AD27
c3_at 0x9d0d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068AD2A
c3_at 0x9d0f, 3, mov eax, dword [byte ebx + 0x1c] ; VA=0068AD2C
c3_at 0x9d12, 5, call near 0x4a9d98 ; VA=0068AD2F
c3_at 0x9d17, 3, mov eax, dword [byte ebp - 0xc] ; VA=0068AD34
c3_at 0x9d1a, 2, mov dword [edi], eax ; VA=0068AD37
c3_at 0x9d1c, 3, lea ecx, [byte ebp - 0xc] ; VA=0068AD39
c3_at 0x9d1f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068AD3C
c3_at 0x9d21, 3, mov eax, dword [byte ebx + 0x1c] ; VA=0068AD3E
c3_at 0x9d24, 5, call near 0x4a9d98 ; VA=0068AD41
c3_at 0x9d29, 3, mov eax, dword [byte ebp - 4] ; VA=0068AD46
c3_at 0x9d2c, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068AD49
c3_at 0x9d2f, 2, mov dword [edx], eax ; VA=0068AD4C
c3_at 0x9d31, 2, jmp short 0x68ad5b ; VA=0068AD4E
c3_at 0x9d33, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068AD50
c3_at 0x9d35, 2, mov dword [edi], eax ; VA=0068AD52
c3_at 0x9d37, 3, mov eax, dword [byte ebp + 0x10] ; VA=0068AD54
c3_at 0x9d3a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0068AD57
c3_at 0x9d3c, 2, mov dword [eax], edx ; VA=0068AD59
c3_at 0x9d3e, 1, pop edi ; VA=0068AD5B
c3_at 0x9d3f, 1, pop esi ; VA=0068AD5C
c3_at 0x9d40, 1, pop ebx ; VA=0068AD5D
c3_at 0x9d41, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068AD5E
c3_at 0x9d43, 1, pop ebp ; VA=0068AD60
c3_at 0x9d44, 3, ret 0xc ; VA=0068AD61
c3_at 0x9d47, 1, push ebp ; VA=0068AD64
c3_at 0x9d48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AD65
c3_at 0x9d4a, 3, push dword [byte ebp + 8] ; VA=0068AD67
c3_at 0x9d4d, 3, push dword [byte ebp + 0xc] ; VA=0068AD6A
c3_at 0x9d50, 5, call near 0x705944 ; VA=0068AD6D
c3_at 0x9d55, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AD72
c3_at 0x9d58, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AD75
c3_at 0x9d5b, 3, mov eax, dword [byte eax + 4] ; VA=0068AD78
c3_at 0x9d5e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AD7B
c3_at 0x9d61, 5, call near 0x7e5fa8 ; VA=0068AD7E
c3_at 0x9d66, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068AD83
c3_at 0x9d69, 5, call near 0x7e5890 ; VA=0068AD86
c3_at 0x9d6e, 1, pop ebp ; VA=0068AD8B
c3_at 0x9d6f, 3, ret 0xc ; VA=0068AD8C
opaque 0x9d72, 0x28a18f, 0x1
c3_at 0x9d73, 1, push ebp ; VA=0068AD90
c3_at 0x9d74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AD91
c3_at 0x9d76, 5, call near 0x705944 ; VA=0068AD93
c3_at 0x9d7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AD98
c3_at 0x9d7e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AD9B
c3_at 0x9d81, 3, mov eax, dword [byte eax + 4] ; VA=0068AD9E
c3_at 0x9d84, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ADA1
c3_at 0x9d87, 5, call near 0x7e5fa8 ; VA=0068ADA4
c3_at 0x9d8c, 5, call near 0x705944 ; VA=0068ADA9
c3_at 0x9d91, 3, mov edx, dword [byte ebp + 8] ; VA=0068ADAE
c3_at 0x9d94, 5, call near 0x7063ac ; VA=0068ADB1
c3_at 0x9d99, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068ADB6
c3_at 0x9d9b, 2, je short 0x68adbf ; VA=0068ADB8
c3_at 0x9d9d, 3, mov al, byte [byte eax + 0x4c] ; VA=0068ADBA
c3_at 0x9da0, 2, jmp short 0x68adc1 ; VA=0068ADBD
c3_at 0x9da2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068ADBF
c3_at 0x9da4, 1, pop ebp ; VA=0068ADC1
c3_at 0x9da5, 3, ret 4 ; VA=0068ADC2
opaque 0x9da8, 0x28a1c5, 0x3
c3_at 0x9dab, 1, push ebp ; VA=0068ADC8
c3_at 0x9dac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068ADC9
c3_at 0x9dae, 5, call near 0x705944 ; VA=0068ADCB
c3_at 0x9db3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068ADD0
c3_at 0x9db6, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ADD3
c3_at 0x9db9, 3, mov eax, dword [byte eax + 4] ; VA=0068ADD6
c3_at 0x9dbc, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068ADD9
c3_at 0x9dbf, 5, call near 0x7e5fa8 ; VA=0068ADDC
c3_at 0x9dc4, 5, call near 0x705944 ; VA=0068ADE1
c3_at 0x9dc9, 3, mov edx, dword [byte ebp + 8] ; VA=0068ADE6
c3_at 0x9dcc, 5, call near 0x7063ac ; VA=0068ADE9
c3_at 0x9dd1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068ADEE
c3_at 0x9dd3, 2, je short 0x68adf8 ; VA=0068ADF0
c3_at 0x9dd5, 3, mov dl, byte [byte ebp + 0xc] ; VA=0068ADF2
c3_at 0x9dd8, 3, mov byte [byte eax + 0x4c], dl ; VA=0068ADF5
c3_at 0x9ddb, 1, pop ebp ; VA=0068ADF8
c3_at 0x9ddc, 3, ret 8 ; VA=0068ADF9
c3_at 0x9ddf, 1, push ebp ; VA=0068ADFC
c3_at 0x9de0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068ADFD
c3_at 0x9de2, 1, push ecx ; VA=0068ADFF
c3_at 0x9de3, 5, call near 0x705944 ; VA=0068AE00
c3_at 0x9de8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AE05
c3_at 0x9deb, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AE08
c3_at 0x9dee, 3, mov eax, dword [byte eax + 4] ; VA=0068AE0B
c3_at 0x9df1, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AE0E
c3_at 0x9df4, 5, call near 0x7e5fa8 ; VA=0068AE11
c3_at 0x9df9, 5, call near 0x705944 ; VA=0068AE16
c3_at 0x9dfe, 3, mov edx, dword [byte ebp + 8] ; VA=0068AE1B
c3_at 0x9e01, 5, call near 0x7063ac ; VA=0068AE1E
c3_at 0x9e06, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AE23
c3_at 0x9e08, 2, je short 0x68ae2f ; VA=0068AE25
c3_at 0x9e0a, 3, mov eax, dword [byte eax + 0x1c] ; VA=0068AE27
c3_at 0x9e0d, 3, mov dword [byte ebp - 4], eax ; VA=0068AE2A
c3_at 0x9e10, 2, jmp short 0x68ae36 ; VA=0068AE2D
c3_at 0x9e12, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=0068AE2F
c3_at 0x9e19, 3, fld dword [byte ebp - 4] ; VA=0068AE36
c3_at 0x9e1c, 1, pop ecx ; VA=0068AE39
c3_at 0x9e1d, 1, pop ebp ; VA=0068AE3A
c3_at 0x9e1e, 3, ret 4 ; VA=0068AE3B
opaque 0x9e21, 0x28a23e, 0x2
c3_at 0x9e23, 1, push ebp ; VA=0068AE40
c3_at 0x9e24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AE41
c3_at 0x9e26, 5, call near 0x705944 ; VA=0068AE43
c3_at 0x9e2b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AE48
c3_at 0x9e2e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AE4B
c3_at 0x9e31, 3, mov eax, dword [byte eax + 4] ; VA=0068AE4E
c3_at 0x9e34, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AE51
c3_at 0x9e37, 5, call near 0x7e5fa8 ; VA=0068AE54
c3_at 0x9e3c, 5, call near 0x705944 ; VA=0068AE59
c3_at 0x9e41, 3, mov edx, dword [byte ebp + 8] ; VA=0068AE5E
c3_at 0x9e44, 5, call near 0x7063ac ; VA=0068AE61
c3_at 0x9e49, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AE66
c3_at 0x9e4b, 2, je short 0x68ae70 ; VA=0068AE68
c3_at 0x9e4d, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AE6A
c3_at 0x9e50, 3, mov dword [byte eax + 0x1c], edx ; VA=0068AE6D
c3_at 0x9e53, 1, pop ebp ; VA=0068AE70
c3_at 0x9e54, 3, ret 8 ; VA=0068AE71
c3_at 0x9e57, 1, push ecx ; VA=0068AE74
c3_at 0x9e58, 5, call near 0x705944 ; VA=0068AE75
c3_at 0x9e5d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AE7A
c3_at 0x9e60, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AE7D
c3_at 0x9e63, 3, mov eax, dword [byte eax + 4] ; VA=0068AE80
c3_at 0x9e66, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AE83
c3_at 0x9e69, 5, call near 0x7e5fa8 ; VA=0068AE86
c3_at 0x9e6e, 3, mov eax, dword [byte eax + 0x24] ; VA=0068AE8B
c3_at 0x9e71, 3, mov dword [esp], eax ; VA=0068AE8E
c3_at 0x9e74, 3, fld dword [esp] ; VA=0068AE91
c3_at 0x9e77, 1, pop edx ; VA=0068AE94
c3_at 0x9e78, 1, ret ; VA=0068AE95
opaque 0x9e79, 0x28a296, 0x2
c3_at 0x9e7b, 1, push ebp ; VA=0068AE98
c3_at 0x9e7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AE99
c3_at 0x9e7e, 5, call near 0x705944 ; VA=0068AE9B
c3_at 0x9e83, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AEA0
c3_at 0x9e86, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AEA3
c3_at 0x9e89, 3, mov eax, dword [byte eax + 4] ; VA=0068AEA6
c3_at 0x9e8c, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AEA9
c3_at 0x9e8f, 5, call near 0x7e5fa8 ; VA=0068AEAC
c3_at 0x9e94, 3, mov edx, dword [byte ebp + 8] ; VA=0068AEB1
c3_at 0x9e97, 5, call near 0x7e4a64 ; VA=0068AEB4
c3_at 0x9e9c, 1, pop ebp ; VA=0068AEB9
c3_at 0x9e9d, 3, ret 4 ; VA=0068AEBA
opaque 0x9ea0, 0x28a2bd, 0x3
c3_at 0x9ea3, 1, push ebp ; VA=0068AEC0
c3_at 0x9ea4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AEC1
c3_at 0x9ea6, 5, call near 0x705944 ; VA=0068AEC3
c3_at 0x9eab, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AEC8
c3_at 0x9eae, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AECB
c3_at 0x9eb1, 3, mov eax, dword [byte eax + 4] ; VA=0068AECE
c3_at 0x9eb4, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AED1
c3_at 0x9eb7, 5, call near 0x7e5fa8 ; VA=0068AED4
c3_at 0x9ebc, 5, call near 0x705944 ; VA=0068AED9
c3_at 0x9ec1, 3, mov edx, dword [byte ebp + 8] ; VA=0068AEDE
c3_at 0x9ec4, 5, call near 0x7063ac ; VA=0068AEE1
c3_at 0x9ec9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AEE6
c3_at 0x9ecb, 2, je short 0x68aeef ; VA=0068AEE8
c3_at 0x9ecd, 3, mov eax, dword [byte eax + 4] ; VA=0068AEEA
c3_at 0x9ed0, 2, jmp short 0x68aef2 ; VA=0068AEED
c3_at 0x9ed2, 3, or eax, strict byte 0xffffffff ; VA=0068AEEF
c3_at 0x9ed5, 1, pop ebp ; VA=0068AEF2
c3_at 0x9ed6, 3, ret 4 ; VA=0068AEF3
opaque 0x9ed9, 0x28a2f6, 0x2
c3_at 0x9edb, 1, push ebp ; VA=0068AEF8
c3_at 0x9edc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AEF9
c3_at 0x9ede, 5, call near 0x705944 ; VA=0068AEFB
c3_at 0x9ee3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AF00
c3_at 0x9ee6, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AF03
c3_at 0x9ee9, 3, mov eax, dword [byte eax + 4] ; VA=0068AF06
c3_at 0x9eec, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AF09
c3_at 0x9eef, 5, call near 0x7e5fa8 ; VA=0068AF0C
c3_at 0x9ef4, 3, mov edx, dword [byte ebp + 8] ; VA=0068AF11
c3_at 0x9ef7, 5, call near 0x7e4ca8 ; VA=0068AF14
c3_at 0x9efc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068AF19
c3_at 0x9efe, 2, je short 0x68af22 ; VA=0068AF1B
c3_at 0x9f00, 3, mov eax, dword [byte eax + 4] ; VA=0068AF1D
c3_at 0x9f03, 2, jmp short 0x68af25 ; VA=0068AF20
c3_at 0x9f05, 3, or eax, strict byte 0xffffffff ; VA=0068AF22
c3_at 0x9f08, 1, pop ebp ; VA=0068AF25
c3_at 0x9f09, 3, ret 4 ; VA=0068AF26
opaque 0x9f0c, 0x28a329, 0x3
c3_at 0x9f0f, 1, push ebp ; VA=0068AF2C
c3_at 0x9f10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AF2D
c3_at 0x9f12, 1, push ebx ; VA=0068AF2F
c3_at 0x9f13, 1, push esi ; VA=0068AF30
c3_at 0x9f14, 3, mov esi, dword [byte ebp + 8] ; VA=0068AF31
c3_at 0x9f17, 5, call near 0x705944 ; VA=0068AF34
c3_at 0x9f1c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AF39
c3_at 0x9f1f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AF3C
c3_at 0x9f22, 3, mov eax, dword [byte eax + 4] ; VA=0068AF3F
c3_at 0x9f25, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AF42
c3_at 0x9f28, 5, call near 0x7e5fa8 ; VA=0068AF45
c3_at 0x9f2d, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AF4A
c3_at 0x9f30, 5, call near 0x7e4a40 ; VA=0068AF4D
c3_at 0x9f35, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AF52
c3_at 0x9f37, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AF54
c3_at 0x9f39, 2, je short 0x68af64 ; VA=0068AF56
c3_at 0x9f3b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068AF58
c3_at 0x9f3d, 3, mov edx, dword [byte ebx + 8] ; VA=0068AF5A
c3_at 0x9f40, 5, call near 0x405454 ; VA=0068AF5D
c3_at 0x9f45, 2, jmp short 0x68af6b ; VA=0068AF62
c3_at 0x9f47, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068AF64
c3_at 0x9f49, 5, call near 0x405400 ; VA=0068AF66
c3_at 0x9f4e, 1, pop esi ; VA=0068AF6B
c3_at 0x9f4f, 1, pop ebx ; VA=0068AF6C
c3_at 0x9f50, 1, pop ebp ; VA=0068AF6D
c3_at 0x9f51, 3, ret 8 ; VA=0068AF6E
opaque 0x9f54, 0x28a371, 0x3
c3_at 0x9f57, 1, push ebp ; VA=0068AF74
c3_at 0x9f58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AF75
c3_at 0x9f5a, 1, push ebx ; VA=0068AF77
c3_at 0x9f5b, 5, call near 0x705944 ; VA=0068AF78
c3_at 0x9f60, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AF7D
c3_at 0x9f63, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AF80
c3_at 0x9f66, 3, mov eax, dword [byte eax + 4] ; VA=0068AF83
c3_at 0x9f69, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AF86
c3_at 0x9f6c, 5, call near 0x7e5fa8 ; VA=0068AF89
c3_at 0x9f71, 3, mov edx, dword [byte ebp + 8] ; VA=0068AF8E
c3_at 0x9f74, 5, call near 0x7e4a40 ; VA=0068AF91
c3_at 0x9f79, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068AF96
c3_at 0x9f7b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068AF98
c3_at 0x9f7d, 2, je short 0x68afa7 ; VA=0068AF9A
c3_at 0x9f7f, 3, lea eax, [byte ebx + 8] ; VA=0068AF9C
c3_at 0x9f82, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068AF9F
c3_at 0x9f85, 5, call near 0x405454 ; VA=0068AFA2
c3_at 0x9f8a, 1, pop ebx ; VA=0068AFA7
c3_at 0x9f8b, 1, pop ebp ; VA=0068AFA8
c3_at 0x9f8c, 3, ret 8 ; VA=0068AFA9
c3_at 0x9f8f, 1, push ebp ; VA=0068AFAC
c3_at 0x9f90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AFAD
c3_at 0x9f92, 1, push ebx ; VA=0068AFAF
c3_at 0x9f93, 1, push esi ; VA=0068AFB0
c3_at 0x9f94, 3, mov esi, dword [byte ebp + 8] ; VA=0068AFB1
c3_at 0x9f97, 5, call near 0x705944 ; VA=0068AFB4
c3_at 0x9f9c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AFB9
c3_at 0x9f9f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AFBC
c3_at 0x9fa2, 3, mov eax, dword [byte eax + 4] ; VA=0068AFBF
c3_at 0x9fa5, 3, mov ebx, dword [byte eax + 0x5c] ; VA=0068AFC2
c3_at 0x9fa8, 3, cmp esi, strict byte -1 ; VA=0068AFC5
c3_at 0x9fab, 2, jle short 0x68afdd ; VA=0068AFC8
c3_at 0x9fad, 3, cmp esi, dword [byte ebx + 0xc] ; VA=0068AFCA
c3_at 0x9fb0, 2, jge short 0x68afdd ; VA=0068AFCD
c3_at 0x9fb2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0068AFCF
c3_at 0x9fb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068AFD1
c3_at 0x9fb6, 5, call near 0x7e5f5c ; VA=0068AFD3
c3_at 0x9fbb, 3, mov dword [byte ebx + 0x1c], esi ; VA=0068AFD8
c3_at 0x9fbe, 2, jmp short 0x68afe4 ; VA=0068AFDB
c3_at 0x9fc0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068AFDD
c3_at 0x9fc2, 5, call near 0x7e5f80 ; VA=0068AFDF
c3_at 0x9fc7, 1, pop esi ; VA=0068AFE4
c3_at 0x9fc8, 1, pop ebx ; VA=0068AFE5
c3_at 0x9fc9, 1, pop ebp ; VA=0068AFE6
c3_at 0x9fca, 3, ret 4 ; VA=0068AFE7
opaque 0x9fcd, 0x28a3ea, 0x2
c3_at 0x9fcf, 1, push ebp ; VA=0068AFEC
c3_at 0x9fd0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068AFED
c3_at 0x9fd2, 1, push ebx ; VA=0068AFEF
c3_at 0x9fd3, 3, mov ebx, dword [byte ebp + 8] ; VA=0068AFF0
c3_at 0x9fd6, 5, call near 0x705944 ; VA=0068AFF3
c3_at 0x9fdb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068AFF8
c3_at 0x9fde, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068AFFB
c3_at 0x9fe1, 3, mov eax, dword [byte eax + 4] ; VA=0068AFFE
c3_at 0x9fe4, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B001
c3_at 0x9fe7, 3, cmp ebx, strict byte -1 ; VA=0068B004
c3_at 0x9fea, 2, jle short 0x68b011 ; VA=0068B007
c3_at 0x9fec, 3, cmp ebx, dword [byte eax + 0xc] ; VA=0068B009
c3_at 0x9fef, 2, jge short 0x68b011 ; VA=0068B00C
c3_at 0x9ff1, 3, mov dword [byte eax + 0x1c], ebx ; VA=0068B00E
c3_at 0x9ff4, 1, pop ebx ; VA=0068B011
c3_at 0x9ff5, 1, pop ebp ; VA=0068B012
c3_at 0x9ff6, 3, ret 4 ; VA=0068B013
opaque 0x9ff9, 0x28a416, 0x2
c3_at 0x9ffb, 5, call near 0x705944 ; VA=0068B018
c3_at 0xa000, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B01D
c3_at 0xa003, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B020
c3_at 0xa006, 3, mov eax, dword [byte eax + 4] ; VA=0068B023
c3_at 0xa009, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B026
c3_at 0xa00c, 3, mov eax, dword [byte eax + 0x1c] ; VA=0068B029
c3_at 0xa00f, 1, ret ; VA=0068B02C
opaque 0xa010, 0x28a42d, 0x3
c3_at 0xa013, 5, call near 0x705944 ; VA=0068B030
c3_at 0xa018, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B035
c3_at 0xa01b, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B038
c3_at 0xa01e, 3, mov eax, dword [byte eax + 0x58] ; VA=0068B03B
c3_at 0xa021, 1, ret ; VA=0068B03E
opaque 0xa022, 0x28a43f, 0x1
c3_at 0xa023, 1, push ebp ; VA=0068B040
c3_at 0xa024, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B041
c3_at 0xa026, 5, call near 0x705944 ; VA=0068B043
c3_at 0xa02b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B048
c3_at 0xa02e, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B04B
c3_at 0xa031, 3, mov eax, dword [byte eax + 0x58] ; VA=0068B04E
c3_at 0xa034, 3, mov edx, dword [byte ebp + 8] ; VA=0068B051
c3_at 0xa037, 5, call near 0x862854 ; VA=0068B054
c3_at 0xa03c, 1, pop ebp ; VA=0068B059
c3_at 0xa03d, 3, ret 4 ; VA=0068B05A
opaque 0xa040, 0x28a45d, 0x3
c3_at 0xa043, 5, call near 0x705944 ; VA=0068B060
c3_at 0xa048, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B065
c3_at 0xa04b, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B068
c3_at 0xa04e, 3, mov eax, dword [byte eax + 4] ; VA=0068B06B
c3_at 0xa051, 5, call near 0x7d7598 ; VA=0068B06E
c3_at 0xa056, 1, ret ; VA=0068B073
c3_at 0xa057, 5, call near 0x705944 ; VA=0068B074
c3_at 0xa05c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B079
c3_at 0xa05f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B07C
c3_at 0xa062, 3, mov eax, dword [byte eax + 4] ; VA=0068B07F
c3_at 0xa065, 5, call near 0x7d750c ; VA=0068B082
c3_at 0xa06a, 1, ret ; VA=0068B087
c3_at 0xa06b, 5, call near 0x705944 ; VA=0068B088
c3_at 0xa070, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B08D
c3_at 0xa073, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B090
c3_at 0xa076, 3, mov eax, dword [byte eax + 4] ; VA=0068B093
c3_at 0xa079, 5, call near 0x7d74f4 ; VA=0068B096
c3_at 0xa07e, 1, ret ; VA=0068B09B
c3_at 0xa07f, 5, call near 0x705944 ; VA=0068B09C
c3_at 0xa084, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B0A1
c3_at 0xa087, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B0A4
c3_at 0xa08a, 3, mov eax, dword [byte eax + 4] ; VA=0068B0A7
c3_at 0xa08d, 5, call near 0x7d75a8 ; VA=0068B0AA
c3_at 0xa092, 1, ret ; VA=0068B0AF
c3_at 0xa093, 5, call near 0x705944 ; VA=0068B0B0
c3_at 0xa098, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B0B5
c3_at 0xa09b, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B0B8
c3_at 0xa09e, 3, mov eax, dword [byte eax + 4] ; VA=0068B0BB
c3_at 0xa0a1, 5, call near 0x7d75b8 ; VA=0068B0BE
c3_at 0xa0a6, 1, ret ; VA=0068B0C3
c3_at 0xa0a7, 1, push ebp ; VA=0068B0C4
c3_at 0xa0a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B0C5
c3_at 0xa0aa, 5, call near 0x705944 ; VA=0068B0C7
c3_at 0xa0af, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B0CC
c3_at 0xa0b2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B0CF
c3_at 0xa0b5, 3, mov eax, dword [byte eax + 4] ; VA=0068B0D2
c3_at 0xa0b8, 3, mov edx, dword [byte ebp + 8] ; VA=0068B0D5
c3_at 0xa0bb, 5, call near 0x7d75c8 ; VA=0068B0D8
c3_at 0xa0c0, 1, pop ebp ; VA=0068B0DD
c3_at 0xa0c1, 3, ret 4 ; VA=0068B0DE
opaque 0xa0c4, 0x28a4e1, 0x3
c3_at 0xa0c7, 1, push ebp ; VA=0068B0E4
c3_at 0xa0c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B0E5
c3_at 0xa0ca, 5, call near 0x705944 ; VA=0068B0E7
c3_at 0xa0cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B0EC
c3_at 0xa0d2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B0EF
c3_at 0xa0d5, 3, mov eax, dword [byte eax + 4] ; VA=0068B0F2
c3_at 0xa0d8, 3, mov dl, byte [byte ebp + 8] ; VA=0068B0F5
c3_at 0xa0db, 5, call near 0x7d75d4 ; VA=0068B0F8
c3_at 0xa0e0, 1, pop ebp ; VA=0068B0FD
c3_at 0xa0e1, 3, ret 4 ; VA=0068B0FE
opaque 0xa0e4, 0x28a501, 0x3
c3_at 0xa0e7, 1, push ebp ; VA=0068B104
c3_at 0xa0e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B105
c3_at 0xa0ea, 5, call near 0x705944 ; VA=0068B107
c3_at 0xa0ef, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B10C
c3_at 0xa0f2, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B10F
c3_at 0xa0f5, 3, mov eax, dword [byte eax + 4] ; VA=0068B112
c3_at 0xa0f8, 3, mov edx, dword [byte ebp + 8] ; VA=0068B115
c3_at 0xa0fb, 5, call near 0x7d75e0 ; VA=0068B118
c3_at 0xa100, 1, pop ebp ; VA=0068B11D
c3_at 0xa101, 3, ret 4 ; VA=0068B11E
opaque 0xa104, 0x28a521, 0x3
c3_at 0xa107, 1, push ebp ; VA=0068B124
c3_at 0xa108, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B125
c3_at 0xa10a, 5, call near 0x705944 ; VA=0068B127
c3_at 0xa10f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B12C
c3_at 0xa112, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B12F
c3_at 0xa115, 3, mov eax, dword [byte eax + 4] ; VA=0068B132
c3_at 0xa118, 3, mov edx, dword [byte ebp + 8] ; VA=0068B135
c3_at 0xa11b, 5, call near 0x7d75ec ; VA=0068B138
c3_at 0xa120, 1, pop ebp ; VA=0068B13D
c3_at 0xa121, 3, ret 4 ; VA=0068B13E
opaque 0xa124, 0x28a541, 0x3
c3_at 0xa127, 1, push ebp ; VA=0068B144
c3_at 0xa128, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B145
c3_at 0xa12a, 5, call near 0x705944 ; VA=0068B147
c3_at 0xa12f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B14C
c3_at 0xa132, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B14F
c3_at 0xa135, 3, mov eax, dword [byte eax + 4] ; VA=0068B152
c3_at 0xa138, 3, mov edx, dword [byte ebp + 8] ; VA=0068B155
c3_at 0xa13b, 5, call near 0x7d75f8 ; VA=0068B158
c3_at 0xa140, 1, pop ebp ; VA=0068B15D
c3_at 0xa141, 3, ret 4 ; VA=0068B15E
opaque 0xa144, 0x28a561, 0x3
c3_at 0xa147, 1, push ebp ; VA=0068B164
c3_at 0xa148, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B165
c3_at 0xa14a, 5, call near 0x705944 ; VA=0068B167
c3_at 0xa14f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B16C
c3_at 0xa152, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B16F
c3_at 0xa155, 3, mov eax, dword [byte eax + 4] ; VA=0068B172
c3_at 0xa158, 3, mov edx, dword [byte ebp + 8] ; VA=0068B175
c3_at 0xa15b, 5, call near 0x7d7604 ; VA=0068B178
c3_at 0xa160, 1, pop ebp ; VA=0068B17D
c3_at 0xa161, 3, ret 4 ; VA=0068B17E
opaque 0xa164, 0x28a581, 0x3
c3_at 0xa167, 1, push ebp ; VA=0068B184
c3_at 0xa168, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B185
c3_at 0xa16a, 5, call near 0x705944 ; VA=0068B187
c3_at 0xa16f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B18C
c3_at 0xa172, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B18F
c3_at 0xa175, 3, mov eax, dword [byte eax + 4] ; VA=0068B192
c3_at 0xa178, 3, mov edx, dword [byte ebp + 8] ; VA=0068B195
c3_at 0xa17b, 5, call near 0x7d7610 ; VA=0068B198
c3_at 0xa180, 1, pop ebp ; VA=0068B19D
c3_at 0xa181, 3, ret 4 ; VA=0068B19E
opaque 0xa184, 0x28a5a1, 0x3
c3_at 0xa187, 5, call near 0x705944 ; VA=0068B1A4
c3_at 0xa18c, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B1A9
c3_at 0xa18f, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B1AC
c3_at 0xa192, 3, mov eax, dword [byte eax + 4] ; VA=0068B1AF
c3_at 0xa195, 5, call near 0x7d761c ; VA=0068B1B2
c3_at 0xa19a, 1, ret ; VA=0068B1B7
c3_at 0xa19b, 5, call near 0x705944 ; VA=0068B1B8
c3_at 0xa1a0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B1BD
c3_at 0xa1a3, 5, call near 0x710238 ; VA=0068B1C0
c3_at 0xa1a8, 6, mov eax, dword [dword eax + 0x194] ; VA=0068B1C5
c3_at 0xa1ae, 1, ret ; VA=0068B1CB
c3_at 0xa1af, 5, call near 0x705944 ; VA=0068B1CC
c3_at 0xa1b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B1D1
c3_at 0xa1b7, 5, call near 0x710238 ; VA=0068B1D4
c3_at 0xa1bc, 6, mov eax, dword [dword eax + 0x198] ; VA=0068B1D9
c3_at 0xa1c2, 1, ret ; VA=0068B1DF
c3_at 0xa1c3, 5, call near 0x705944 ; VA=0068B1E0
c3_at 0xa1c8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B1E5
c3_at 0xa1cb, 5, call near 0x710238 ; VA=0068B1E8
c3_at 0xa1d0, 6, mov eax, dword [dword eax + 0x190] ; VA=0068B1ED
c3_at 0xa1d6, 3, mov eax, dword [byte eax + 0xc] ; VA=0068B1F3
c3_at 0xa1d9, 1, ret ; VA=0068B1F6
opaque 0xa1da, 0x28a5f7, 0x1
c3_at 0xa1db, 1, push ebp ; VA=0068B1F8
c3_at 0xa1dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B1F9
c3_at 0xa1de, 1, push ebx ; VA=0068B1FB
c3_at 0xa1df, 3, mov ebx, dword [byte ebp + 8] ; VA=0068B1FC
c3_at 0xa1e2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068B1FF
c3_at 0xa1e4, 2, jle short 0x68b237 ; VA=0068B201
c3_at 0xa1e6, 5, call near 0x705944 ; VA=0068B203
c3_at 0xa1eb, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B208
c3_at 0xa1ee, 5, call near 0x710238 ; VA=0068B20B
c3_at 0xa1f3, 6, mov eax, dword [dword eax + 0x190] ; VA=0068B210
c3_at 0xa1f9, 3, cmp ebx, dword [byte eax + 0xc] ; VA=0068B216
c3_at 0xa1fc, 2, jge short 0x68b237 ; VA=0068B219
c3_at 0xa1fe, 5, call near 0x705944 ; VA=0068B21B
c3_at 0xa203, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B220
c3_at 0xa206, 5, call near 0x710238 ; VA=0068B223
c3_at 0xa20b, 6, mov eax, dword [dword eax + 0x190] ; VA=0068B228
c3_at 0xa211, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068B22E
c3_at 0xa213, 5, call near 0x89df30 ; VA=0068B230
c3_at 0xa218, 2, jmp short 0x68b239 ; VA=0068B235
c3_at 0xa21a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0068B237
c3_at 0xa21c, 1, pop ebx ; VA=0068B239
c3_at 0xa21d, 1, pop ebp ; VA=0068B23A
c3_at 0xa21e, 3, ret 4 ; VA=0068B23B
opaque 0xa221, 0x28a63e, 0x2
c3_at 0xa223, 1, push ebx ; VA=0068B240
c3_at 0xa224, 5, call near 0x705944 ; VA=0068B241
c3_at 0xa229, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B246
c3_at 0xa22c, 5, call near 0x710238 ; VA=0068B249
c3_at 0xa231, 7, cmp dword [dword eax + 0x198], strict byte 0 ; VA=0068B24E
c3_at 0xa238, 2, jle short 0x68b2c8 ; VA=0068B255
c3_at 0xa23a, 5, call near 0x705944 ; VA=0068B257
c3_at 0xa23f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B25C
c3_at 0xa242, 5, call near 0x710238 ; VA=0068B25F
c3_at 0xa247, 6, mov ebx, dword [dword eax + 0x198] ; VA=0068B264
c3_at 0xa24d, 5, call near 0x705944 ; VA=0068B26A
c3_at 0xa252, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B26F
c3_at 0xa255, 5, call near 0x710238 ; VA=0068B272
c3_at 0xa25a, 6, mov eax, dword [dword eax + 0x190] ; VA=0068B277
c3_at 0xa260, 3, cmp ebx, dword [byte eax + 0xc] ; VA=0068B27D
c3_at 0xa263, 2, jge short 0x68b2c8 ; VA=0068B280
c3_at 0xa265, 5, call near 0x705944 ; VA=0068B282
c3_at 0xa26a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B287
c3_at 0xa26d, 5, call near 0x710238 ; VA=0068B28A
c3_at 0xa272, 6, mov eax, dword [dword eax + 0x198] ; VA=0068B28F
c3_at 0xa278, 1, push eax ; VA=0068B295
c3_at 0xa279, 5, call near 0x705944 ; VA=0068B296
c3_at 0xa27e, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B29B
c3_at 0xa281, 5, call near 0x710238 ; VA=0068B29E
c3_at 0xa286, 6, mov eax, dword [dword eax + 0x190] ; VA=0068B2A3
c3_at 0xa28c, 1, pop edx ; VA=0068B2A9
c3_at 0xa28d, 5, call near 0x89df30 ; VA=0068B2AA
c3_at 0xa292, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068B2AF
c3_at 0xa294, 2, jne short 0x68b2c8 ; VA=0068B2B1
c3_at 0xa296, 5, call near 0x705944 ; VA=0068B2B3
c3_at 0xa29b, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B2B8
c3_at 0xa29e, 5, call near 0x710238 ; VA=0068B2BB
c3_at 0xa2a3, 6, mov eax, dword [dword eax + 0x198] ; VA=0068B2C0
c3_at 0xa2a9, 1, pop ebx ; VA=0068B2C6
c3_at 0xa2aa, 1, ret ; VA=0068B2C7
c3_at 0xa2ab, 5, call near 0x705944 ; VA=0068B2C8
c3_at 0xa2b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B2CD
c3_at 0xa2b3, 5, call near 0x710238 ; VA=0068B2D0
c3_at 0xa2b8, 6, mov eax, dword [dword eax + 0x190] ; VA=0068B2D5
c3_at 0xa2be, 3, mov eax, dword [byte eax + 0xc] ; VA=0068B2DB
c3_at 0xa2c1, 1, pop ebx ; VA=0068B2DE
c3_at 0xa2c2, 1, ret ; VA=0068B2DF
c3_at 0xa2c3, 5, call near 0x705944 ; VA=0068B2E0
c3_at 0xa2c8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B2E5
c3_at 0xa2cb, 5, call near 0x710238 ; VA=0068B2E8
c3_at 0xa2d0, 6, mov al, byte [dword eax + 0x19c] ; VA=0068B2ED
c3_at 0xa2d6, 1, ret ; VA=0068B2F3
c3_at 0xa2d7, 1, push ebp ; VA=0068B2F4
c3_at 0xa2d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B2F5
c3_at 0xa2da, 5, call near 0x705944 ; VA=0068B2F7
c3_at 0xa2df, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B2FC
c3_at 0xa2e2, 5, call near 0x710238 ; VA=0068B2FF
c3_at 0xa2e7, 3, mov dl, byte [byte ebp + 8] ; VA=0068B304
c3_at 0xa2ea, 5, call near 0x82202c ; VA=0068B307
c3_at 0xa2ef, 1, pop ebp ; VA=0068B30C
c3_at 0xa2f0, 3, ret 4 ; VA=0068B30D
c3_at 0xa2f3, 5, call near 0x705944 ; VA=0068B310
c3_at 0xa2f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B315
c3_at 0xa2fb, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B318
c3_at 0xa2fe, 5, call near 0x739c20 ; VA=0068B31B
c3_at 0xa303, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B320
c3_at 0xa309, 5, call near 0x425d38 ; VA=0068B326
c3_at 0xa30e, 1, ret ; VA=0068B32B
c3_at 0xa30f, 5, call near 0x705944 ; VA=0068B32C
c3_at 0xa314, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B331
c3_at 0xa317, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B334
c3_at 0xa31a, 5, call near 0x739c20 ; VA=0068B337
c3_at 0xa31f, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B33C
c3_at 0xa325, 5, call near 0x425ddc ; VA=0068B342
c3_at 0xa32a, 1, ret ; VA=0068B347
c3_at 0xa32b, 1, push ebp ; VA=0068B348
c3_at 0xa32c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B349
c3_at 0xa32e, 1, push ebx ; VA=0068B34B
c3_at 0xa32f, 5, call near 0x705944 ; VA=0068B34C
c3_at 0xa334, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B351
c3_at 0xa337, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B354
c3_at 0xa33a, 5, call near 0x739c20 ; VA=0068B357
c3_at 0xa33f, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B35C
c3_at 0xa345, 5, call near 0x5dd4fc ; VA=0068B362
c3_at 0xa34a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068B367
c3_at 0xa34c, 2, je short 0x68b37d ; VA=0068B369
c3_at 0xa34e, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068B36B
c3_at 0xa351, 3, mov dword [byte eax + 0x14], edx ; VA=0068B36E
c3_at 0xa354, 3, mov edx, dword [byte ebp + 8] ; VA=0068B371
c3_at 0xa357, 3, mov dword [byte eax + 0xc], edx ; VA=0068B374
c3_at 0xa35a, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068B377
c3_at 0xa35d, 3, mov dword [byte eax + 0x10], edx ; VA=0068B37A
c3_at 0xa360, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B37D
c3_at 0xa362, 1, pop ebx ; VA=0068B37F
c3_at 0xa363, 1, pop ebp ; VA=0068B380
c3_at 0xa364, 3, ret 0xc ; VA=0068B381
c3_at 0xa367, 1, push ebp ; VA=0068B384
c3_at 0xa368, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B385
c3_at 0xa36a, 5, call near 0x705944 ; VA=0068B387
c3_at 0xa36f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B38C
c3_at 0xa372, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B38F
c3_at 0xa375, 5, call near 0x739c20 ; VA=0068B392
c3_at 0xa37a, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B397
c3_at 0xa380, 3, mov edx, dword [byte ebp + 8] ; VA=0068B39D
c3_at 0xa383, 5, call near 0x5dd508 ; VA=0068B3A0
c3_at 0xa388, 1, pop ebp ; VA=0068B3A5
c3_at 0xa389, 3, ret 4 ; VA=0068B3A6
opaque 0xa38c, 0x28a7a9, 0x3
c3_at 0xa38f, 1, push ebp ; VA=0068B3AC
c3_at 0xa390, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B3AD
c3_at 0xa392, 5, call near 0x705944 ; VA=0068B3AF
c3_at 0xa397, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B3B4
c3_at 0xa39a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B3B7
c3_at 0xa39d, 5, call near 0x739c20 ; VA=0068B3BA
c3_at 0xa3a2, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B3BF
c3_at 0xa3a8, 3, mov edx, dword [byte ebp + 8] ; VA=0068B3C5
c3_at 0xa3ab, 5, call near 0x5dd52c ; VA=0068B3C8
c3_at 0xa3b0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068B3CD
c3_at 0xa3b2, 2, je short 0x68b3e9 ; VA=0068B3CF
c3_at 0xa3b4, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068B3D1
c3_at 0xa3b7, 3, mov ecx, dword [byte eax + 0xc] ; VA=0068B3D4
c3_at 0xa3ba, 2, mov dword [edx], ecx ; VA=0068B3D7
c3_at 0xa3bc, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068B3D9
c3_at 0xa3bf, 3, mov ecx, dword [byte eax + 0x10] ; VA=0068B3DC
c3_at 0xa3c2, 2, mov dword [edx], ecx ; VA=0068B3DF
c3_at 0xa3c4, 3, mov edx, dword [byte ebp + 0x14] ; VA=0068B3E1
c3_at 0xa3c7, 3, mov eax, dword [byte eax + 0x14] ; VA=0068B3E4
c3_at 0xa3ca, 2, mov dword [edx], eax ; VA=0068B3E7
c3_at 0xa3cc, 1, pop ebp ; VA=0068B3E9
c3_at 0xa3cd, 3, ret 0x10 ; VA=0068B3EA
opaque 0xa3d0, 0x28a7ed, 0x3
c3_at 0xa3d3, 1, push ebp ; VA=0068B3F0
c3_at 0xa3d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B3F1
c3_at 0xa3d6, 5, call near 0x705944 ; VA=0068B3F3
c3_at 0xa3db, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B3F8
c3_at 0xa3de, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B3FB
c3_at 0xa3e1, 5, call near 0x739c20 ; VA=0068B3FE
c3_at 0xa3e6, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B403
c3_at 0xa3ec, 3, mov edx, dword [byte ebp + 8] ; VA=0068B409
c3_at 0xa3ef, 5, call near 0x5dd554 ; VA=0068B40C
c3_at 0xa3f4, 1, pop ebp ; VA=0068B411
c3_at 0xa3f5, 3, ret 4 ; VA=0068B412
opaque 0xa3f8, 0x28a815, 0x3
c3_at 0xa3fb, 1, push ebp ; VA=0068B418
c3_at 0xa3fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B419
c3_at 0xa3fe, 1, push ebx ; VA=0068B41B
c3_at 0xa3ff, 3, push dword [byte ebp + 8] ; VA=0068B41C
c3_at 0xa402, 5, call near 0x705944 ; VA=0068B41F
c3_at 0xa407, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B424
c3_at 0xa40a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B427
c3_at 0xa40d, 5, call near 0x739c20 ; VA=0068B42A
c3_at 0xa412, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B42F
c3_at 0xa418, 5, call near 0x5dd594 ; VA=0068B435
c3_at 0xa41d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B43A
c3_at 0xa41f, 1, pop ebx ; VA=0068B43C
c3_at 0xa420, 1, pop ebp ; VA=0068B43D
c3_at 0xa421, 3, ret 4 ; VA=0068B43E
opaque 0xa424, 0x28a841, 0x3
c3_at 0xa427, 1, push ebp ; VA=0068B444
c3_at 0xa428, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B445
c3_at 0xa42a, 5, call near 0x705944 ; VA=0068B447
c3_at 0xa42f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B44C
c3_at 0xa432, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B44F
c3_at 0xa435, 5, call near 0x739c20 ; VA=0068B452
c3_at 0xa43a, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B457
c3_at 0xa440, 3, mov edx, dword [byte ebp + 8] ; VA=0068B45D
c3_at 0xa443, 5, call near 0x5dd5fc ; VA=0068B460
c3_at 0xa448, 1, pop ebp ; VA=0068B465
c3_at 0xa449, 3, ret 4 ; VA=0068B466
opaque 0xa44c, 0x28a869, 0x3
c3_at 0xa44f, 1, push ebp ; VA=0068B46C
c3_at 0xa450, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B46D
c3_at 0xa452, 5, call near 0x705944 ; VA=0068B46F
c3_at 0xa457, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B474
c3_at 0xa45a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B477
c3_at 0xa45d, 5, call near 0x739c20 ; VA=0068B47A
c3_at 0xa462, 6, mov eax, dword [dword eax + 0x118] ; VA=0068B47F
c3_at 0xa468, 3, mov edx, dword [byte ebp + 8] ; VA=0068B485
c3_at 0xa46b, 5, call near 0x5dd730 ; VA=0068B488
c3_at 0xa470, 1, pop ebp ; VA=0068B48D
c3_at 0xa471, 3, ret 4 ; VA=0068B48E
opaque 0xa474, 0x28a891, 0x3
c3_at 0xa477, 1, push ebp ; VA=0068B494
c3_at 0xa478, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B495
c3_at 0xa47a, 3, add esp, strict byte -0x30 ; VA=0068B497
c3_at 0xa47d, 1, push ebx ; VA=0068B49A
c3_at 0xa47e, 1, push esi ; VA=0068B49B
c3_at 0xa47f, 3, mov esi, dword [byte ebp + 8] ; VA=0068B49C
c3_at 0xa482, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0068B49F
c3_at 0xa484, 6, jl near 0x68b5ee ; VA=0068B4A1
c3_at 0xa48a, 5, call near 0x705944 ; VA=0068B4A7
c3_at 0xa48f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B4AC
c3_at 0xa492, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B4AF
c3_at 0xa495, 3, mov eax, dword [byte eax + 0x18] ; VA=0068B4B2
c3_at 0xa498, 5, call near 0x576e34 ; VA=0068B4B5
c3_at 0xa49d, 5, call near 0x82e3dc ; VA=0068B4BA
c3_at 0xa4a2, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0068B4BF
c3_at 0xa4a4, 6, jge near 0x68b5ee ; VA=0068B4C1
c3_at 0xa4aa, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=0068B4C7
c3_at 0xa4ae, 6, jl near 0x68b5ee ; VA=0068B4CB
c3_at 0xa4b4, 5, call near 0x705944 ; VA=0068B4D1
c3_at 0xa4b9, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B4D6
c3_at 0xa4bc, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B4D9
c3_at 0xa4bf, 3, mov eax, dword [byte eax + 0x18] ; VA=0068B4DC
c3_at 0xa4c2, 5, call near 0x576e34 ; VA=0068B4DF
c3_at 0xa4c7, 5, call near 0x82e3dc ; VA=0068B4E4
c3_at 0xa4cc, 3, cmp eax, dword [byte ebp + 0xc] ; VA=0068B4E9
c3_at 0xa4cf, 6, jle near 0x68b5ee ; VA=0068B4EC
c3_at 0xa4d5, 5, call near 0x705944 ; VA=0068B4F2
c3_at 0xa4da, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B4F7
c3_at 0xa4dd, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B4FA
c3_at 0xa4e0, 5, call near 0x739bf8 ; VA=0068B4FD
c3_at 0xa4e5, 6, mov eax, dword [dword eax + 0xc8] ; VA=0068B502
c3_at 0xa4eb, 3, mov eax, dword [byte eax + 4] ; VA=0068B508
c3_at 0xa4ee, 1, dec eax ; VA=0068B50B
c3_at 0xa4ef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068B50C
c3_at 0xa4f1, 6, jl near 0x68b5ee ; VA=0068B50E
c3_at 0xa4f7, 1, inc eax ; VA=0068B514
c3_at 0xa4f8, 3, mov dword [byte ebp - 0x10], eax ; VA=0068B515
c3_at 0xa4fb, 7, mov dword [byte ebp - 8], strict dword 0 ; VA=0068B518
c3_at 0xa502, 5, call near 0x705944 ; VA=0068B51F
c3_at 0xa507, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B524
c3_at 0xa50a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B527
c3_at 0xa50d, 5, call near 0x739bf8 ; VA=0068B52A
c3_at 0xa512, 6, mov eax, dword [dword eax + 0xc8] ; VA=0068B52F
c3_at 0xa518, 3, mov eax, dword [byte eax + 8] ; VA=0068B535
c3_at 0xa51b, 1, dec eax ; VA=0068B538
c3_at 0xa51c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0068B539
c3_at 0xa51e, 6, jl near 0x68b5e2 ; VA=0068B53B
c3_at 0xa524, 1, inc eax ; VA=0068B541
c3_at 0xa525, 3, mov dword [byte ebp - 0x14], eax ; VA=0068B542
c3_at 0xa528, 7, mov dword [byte ebp - 0xc], strict dword 0 ; VA=0068B545
c3_at 0xa52f, 3, lea eax, [byte ebp - 0x30] ; VA=0068B54C
c3_at 0xa532, 1, push eax ; VA=0068B54F
c3_at 0xa533, 5, call near 0x705944 ; VA=0068B550
c3_at 0xa538, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B555
c3_at 0xa53b, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B558
c3_at 0xa53e, 5, call near 0x739bf8 ; VA=0068B55B
c3_at 0xa543, 6, mov eax, dword [dword eax + 0xc8] ; VA=0068B560
c3_at 0xa549, 3, mov ecx, dword [byte ebp - 0xc] ; VA=0068B566
c3_at 0xa54c, 3, mov edx, dword [byte ebp - 8] ; VA=0068B569
c3_at 0xa54f, 5, call near 0x82ec5c ; VA=0068B56C
c3_at 0xa554, 5, mov ecx, strict dword 2 ; VA=0068B571
c3_at 0xa559, 3, lea eax, [byte ebp - 0x30] ; VA=0068B576
c3_at 0xa55c, 3, mov dword [byte ebp - 0x18], eax ; VA=0068B579
c3_at 0xa55f, 5, mov edx, strict dword 2 ; VA=0068B57C
c3_at 0xa564, 3, mov eax, dword [byte ebp - 0x18] ; VA=0068B581
c3_at 0xa567, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0068B584
c3_at 0xa569, 2, mov bl, byte [eax] ; VA=0068B586
c3_at 0xa56b, 2, c3rr 0x3b, esi, ebx ; cmp esi, ebx ; VA=0068B588
c3_at 0xa56d, 2, jne short 0x68b593 ; VA=0068B58A
c3_at 0xa56f, 3, mov bl, byte [byte ebp + 0xc] ; VA=0068B58C
c3_at 0xa572, 2, mov byte [eax], bl ; VA=0068B58F
c3_at 0xa574, 2, jmp short 0x68b5a6 ; VA=0068B591
c3_at 0xa576, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0068B593
c3_at 0xa57a, 2, je short 0x68b5a6 ; VA=0068B597
c3_at 0xa57c, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0068B599
c3_at 0xa57e, 2, mov bl, byte [eax] ; VA=0068B59B
c3_at 0xa580, 3, cmp ebx, dword [byte ebp + 0xc] ; VA=0068B59D
c3_at 0xa583, 2, jne short 0x68b5a6 ; VA=0068B5A0
c3_at 0xa585, 2, c3rr 0x8b, ebx, esi ; mov ebx, esi ; VA=0068B5A2
c3_at 0xa587, 2, mov byte [eax], bl ; VA=0068B5A4
c3_at 0xa589, 1, inc eax ; VA=0068B5A6
c3_at 0xa58a, 1, dec edx ; VA=0068B5A7
c3_at 0xa58b, 2, jne short 0x68b584 ; VA=0068B5A8
c3_at 0xa58d, 4, add dword [byte ebp - 0x18], strict byte 2 ; VA=0068B5AA
c3_at 0xa591, 1, dec ecx ; VA=0068B5AE
c3_at 0xa592, 2, jne short 0x68b57c ; VA=0068B5AF
c3_at 0xa594, 3, lea eax, [byte ebp - 0x30] ; VA=0068B5B1
c3_at 0xa597, 1, push eax ; VA=0068B5B4
c3_at 0xa598, 5, call near 0x705944 ; VA=0068B5B5
c3_at 0xa59d, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B5BA
c3_at 0xa5a0, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B5BD
c3_at 0xa5a3, 5, call near 0x739bf8 ; VA=0068B5C0
c3_at 0xa5a8, 6, mov eax, dword [dword eax + 0xc8] ; VA=0068B5C5
c3_at 0xa5ae, 3, mov ecx, dword [byte ebp - 0xc] ; VA=0068B5CB
c3_at 0xa5b1, 3, mov edx, dword [byte ebp - 8] ; VA=0068B5CE
c3_at 0xa5b4, 5, call near 0x82ecac ; VA=0068B5D1
c3_at 0xa5b9, 3, inc dword [byte ebp - 0xc] ; VA=0068B5D6
c3_at 0xa5bc, 3, dec dword [byte ebp - 0x14] ; VA=0068B5D9
c3_at 0xa5bf, 6, jne near 0x68b54c ; VA=0068B5DC
c3_at 0xa5c5, 3, inc dword [byte ebp - 8] ; VA=0068B5E2
c3_at 0xa5c8, 3, dec dword [byte ebp - 0x10] ; VA=0068B5E5
c3_at 0xa5cb, 6, jne near 0x68b51f ; VA=0068B5E8
c3_at 0xa5d1, 3, mov eax, dword [byte ebp - 4] ; VA=0068B5EE
c3_at 0xa5d4, 1, pop esi ; VA=0068B5F1
c3_at 0xa5d5, 1, pop ebx ; VA=0068B5F2
c3_at 0xa5d6, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0068B5F3
c3_at 0xa5d8, 1, pop ebp ; VA=0068B5F5
c3_at 0xa5d9, 3, ret 0xc ; VA=0068B5F6
opaque 0xa5dc, 0x28a9f9, 0x3
c3_at 0xa5df, 1, push ebp ; VA=0068B5FC
c3_at 0xa5e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B5FD
c3_at 0xa5e2, 1, push ebx ; VA=0068B5FF
c3_at 0xa5e3, 1, push esi ; VA=0068B600
c3_at 0xa5e4, 3, mov esi, dword [byte ebp + 8] ; VA=0068B601
c3_at 0xa5e7, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0068B604
c3_at 0xa5ea, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0068B607
c3_at 0xa5ec, 2, jl short 0x68b64d ; VA=0068B609
c3_at 0xa5ee, 5, call near 0x705944 ; VA=0068B60B
c3_at 0xa5f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B610
c3_at 0xa5f6, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B613
c3_at 0xa5f9, 3, mov eax, dword [byte eax + 0x18] ; VA=0068B616
c3_at 0xa5fc, 5, call near 0x576e34 ; VA=0068B619
c3_at 0xa601, 5, call near 0x82e3dc ; VA=0068B61E
c3_at 0xa606, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=0068B623
c3_at 0xa608, 2, jge short 0x68b64d ; VA=0068B625
c3_at 0xa60a, 5, call near 0x705944 ; VA=0068B627
c3_at 0xa60f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B62C
c3_at 0xa612, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B62F
c3_at 0xa615, 3, mov eax, dword [byte eax + 0x18] ; VA=0068B632
c3_at 0xa618, 5, call near 0x576e34 ; VA=0068B635
c3_at 0xa61d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068B63A
c3_at 0xa61f, 5, call near 0x82e2f4 ; VA=0068B63C
c3_at 0xa624, 3, mov edx, dword [byte eax + 0x18] ; VA=0068B641
c3_at 0xa627, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068B644
c3_at 0xa629, 5, call near 0x405454 ; VA=0068B646
c3_at 0xa62e, 2, jmp short 0x68b654 ; VA=0068B64B
c3_at 0xa630, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0068B64D
c3_at 0xa632, 5, call near 0x405400 ; VA=0068B64F
c3_at 0xa637, 1, pop esi ; VA=0068B654
c3_at 0xa638, 1, pop ebx ; VA=0068B655
c3_at 0xa639, 1, pop ebp ; VA=0068B656
c3_at 0xa63a, 3, ret 8 ; VA=0068B657
opaque 0xa63d, 0x28aa5a, 0x2
c3_at 0xa63f, 1, push ebp ; VA=0068B65C
c3_at 0xa640, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B65D
c3_at 0xa642, 1, push ecx ; VA=0068B65F
c3_at 0xa643, 1, push ebx ; VA=0068B660
c3_at 0xa644, 1, push esi ; VA=0068B661
c3_at 0xa645, 1, push edi ; VA=0068B662
c3_at 0xa646, 3, mov edi, dword [byte ebp + 8] ; VA=0068B663
c3_at 0xa649, 7, mov dword [byte ebp - 4], strict dword 0xffffffff ; VA=0068B666
c3_at 0xa650, 5, call near 0x705944 ; VA=0068B66D
c3_at 0xa655, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B672
c3_at 0xa658, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B675
c3_at 0xa65b, 3, mov eax, dword [byte eax + 0x18] ; VA=0068B678
c3_at 0xa65e, 5, call near 0x576e34 ; VA=0068B67B
c3_at 0xa663, 5, call near 0x82e3dc ; VA=0068B680
c3_at 0xa668, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0068B685
c3_at 0xa66a, 1, dec esi ; VA=0068B687
c3_at 0xa66b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0068B688
c3_at 0xa66d, 2, jl short 0x68b6c0 ; VA=0068B68A
c3_at 0xa66f, 1, inc esi ; VA=0068B68C
c3_at 0xa670, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0068B68D
c3_at 0xa672, 5, call near 0x705944 ; VA=0068B68F
c3_at 0xa677, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B694
c3_at 0xa67a, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B697
c3_at 0xa67d, 3, mov eax, dword [byte eax + 0x18] ; VA=0068B69A
c3_at 0xa680, 5, call near 0x576e34 ; VA=0068B69D
c3_at 0xa685, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0068B6A2
c3_at 0xa687, 5, call near 0x82e2f4 ; VA=0068B6A4
c3_at 0xa68c, 3, mov edx, dword [byte eax + 0x18] ; VA=0068B6A9
c3_at 0xa68f, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0068B6AC
c3_at 0xa691, 5, call near 0x40be30 ; VA=0068B6AE
c3_at 0xa696, 2, c3rr 0x84, al, al ; test al, al ; VA=0068B6B3
c3_at 0xa698, 2, je short 0x68b6bc ; VA=0068B6B5
c3_at 0xa69a, 3, mov dword [byte ebp - 4], ebx ; VA=0068B6B7
c3_at 0xa69d, 2, jmp short 0x68b6c0 ; VA=0068B6BA
c3_at 0xa69f, 1, inc ebx ; VA=0068B6BC
c3_at 0xa6a0, 1, dec esi ; VA=0068B6BD
c3_at 0xa6a1, 2, jne short 0x68b68f ; VA=0068B6BE
c3_at 0xa6a3, 3, mov eax, dword [byte ebp - 4] ; VA=0068B6C0
c3_at 0xa6a6, 1, pop edi ; VA=0068B6C3
c3_at 0xa6a7, 1, pop esi ; VA=0068B6C4
c3_at 0xa6a8, 1, pop ebx ; VA=0068B6C5
c3_at 0xa6a9, 1, pop ecx ; VA=0068B6C6
c3_at 0xa6aa, 1, pop ebp ; VA=0068B6C7
c3_at 0xa6ab, 3, ret 4 ; VA=0068B6C8
opaque 0xa6ae, 0x28aacb, 0x1
c3_at 0xa6af, 1, push ebp ; VA=0068B6CC
c3_at 0xa6b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B6CD
c3_at 0xa6b2, 1, push ecx ; VA=0068B6CF
c3_at 0xa6b3, 3, push dword [byte ebp + 8] ; VA=0068B6D0
c3_at 0xa6b6, 3, push dword [byte ebp + 0xc] ; VA=0068B6D3
c3_at 0xa6b9, 3, push dword [byte ebp + 0x10] ; VA=0068B6D6
c3_at 0xa6bc, 5, call near 0x705944 ; VA=0068B6D9
c3_at 0xa6c1, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B6DE
c3_at 0xa6c4, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B6E1
c3_at 0xa6c7, 5, call near 0x739bf8 ; VA=0068B6E4
c3_at 0xa6cc, 5, call near 0x811e70 ; VA=0068B6E9
c3_at 0xa6d1, 3, fstp dword [byte ebp - 4] ; VA=0068B6EE
c3_at 0xa6d4, 1, wait ; VA=0068B6F1
c3_at 0xa6d5, 3, fld dword [byte ebp - 4] ; VA=0068B6F2
c3_at 0xa6d8, 1, pop ecx ; VA=0068B6F5
c3_at 0xa6d9, 1, pop ebp ; VA=0068B6F6
c3_at 0xa6da, 3, ret 0xc ; VA=0068B6F7
opaque 0xa6dd, 0x28aafa, 0x2
c3_at 0xa6df, 1, push ebp ; VA=0068B6FC
c3_at 0xa6e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B6FD
c3_at 0xa6e2, 1, push ecx ; VA=0068B6FF
c3_at 0xa6e3, 3, push dword [byte ebp + 8] ; VA=0068B700
c3_at 0xa6e6, 3, push dword [byte ebp + 0xc] ; VA=0068B703
c3_at 0xa6e9, 3, push dword [byte ebp + 0x10] ; VA=0068B706
c3_at 0xa6ec, 5, call near 0x705944 ; VA=0068B709
c3_at 0xa6f1, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B70E
c3_at 0xa6f4, 3, mov eax, dword [byte eax + 0x5c] ; VA=0068B711
c3_at 0xa6f7, 5, call near 0x739bf8 ; VA=0068B714
c3_at 0xa6fc, 5, call near 0x811ed4 ; VA=0068B719
c3_at 0xa701, 3, fstp dword [byte ebp - 4] ; VA=0068B71E
c3_at 0xa704, 1, wait ; VA=0068B721
c3_at 0xa705, 3, fld dword [byte ebp - 4] ; VA=0068B722
c3_at 0xa708, 1, pop ecx ; VA=0068B725
c3_at 0xa709, 1, pop ebp ; VA=0068B726
c3_at 0xa70a, 3, ret 0xc ; VA=0068B727
opaque 0xa70d, 0x28ab2a, 0x2
c3_at 0xa70f, 1, push ebp ; VA=0068B72C
c3_at 0xa710, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0068B72D
c3_at 0xa712, 5, call near 0x705944 ; VA=0068B72F
c3_at 0xa717, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B734
c3_at 0xa71a, 7, mov byte [dword eax + 0x154], strict byte 1 ; VA=0068B737
c3_at 0xa721, 5, call near 0x705944 ; VA=0068B73E
c3_at 0xa726, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B743
c3_at 0xa729, 3, mov edx, dword [byte ebp + 8] ; VA=0068B746
c3_at 0xa72c, 6, mov dword [dword eax + 0x158], edx ; VA=0068B749
c3_at 0xa732, 5, call near 0x705944 ; VA=0068B74F
c3_at 0xa737, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B754
c3_at 0xa73a, 3, mov edx, dword [byte ebp + 0xc] ; VA=0068B757
c3_at 0xa73d, 6, mov dword [dword eax + 0x15c], edx ; VA=0068B75A
c3_at 0xa743, 5, call near 0x705944 ; VA=0068B760
c3_at 0xa748, 3, mov eax, dword [byte eax + 0x4c] ; VA=0068B765
c3_at 0xa74b, 3, mov edx, dword [byte ebp + 0x10] ; VA=0068B768
c3_at 0xa74e, 6, mov dword [dword eax + 0x160], edx ; VA=0068B76B
c3_at 0xa754, 1, pop ebp ; VA=0068B771
c3_at 0xa755, 3, ret 0xc ; VA=0068B772
opaque 0xa758, 0x28ab75, 0x63
c3_at 0xa7bb, 1, push ebx ; VA=0068B7D8
c3_at 0xa7bc, 1, push esi ; VA=0068B7D9
c3_at 0xa7bd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0068B7DA
c3_at 0xa7bf, 5, mov ecx, strict dword 0x694108 ; VA=0068B7DC
c3_at 0xa7c4, 5, mov edx, strict dword 0x68cc70 ; VA=0068B7E1
c3_at 0xa7c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B7E6
c3_at 0xa7cb, 2, mov esi, dword [eax] ; VA=0068B7E8
c3_at 0xa7cd, 3, call dword [byte esi + 0x30] ; VA=0068B7EA
c3_at 0xa7d0, 5, mov ecx, strict dword 0x694140 ; VA=0068B7ED
c3_at 0xa7d5, 5, mov edx, strict dword 0x68ccb8 ; VA=0068B7F2
c3_at 0xa7da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B7F7
c3_at 0xa7dc, 2, mov esi, dword [eax] ; VA=0068B7F9
c3_at 0xa7de, 3, call dword [byte esi + 0x30] ; VA=0068B7FB
c3_at 0xa7e1, 5, mov ecx, strict dword 0x694178 ; VA=0068B7FE
c3_at 0xa7e6, 5, mov edx, strict dword 0x68cd08 ; VA=0068B803
c3_at 0xa7eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B808
c3_at 0xa7ed, 2, mov esi, dword [eax] ; VA=0068B80A
c3_at 0xa7ef, 3, call dword [byte esi + 0x30] ; VA=0068B80C
c3_at 0xa7f2, 5, mov ecx, strict dword 0x6941b0 ; VA=0068B80F
c3_at 0xa7f7, 5, mov edx, strict dword 0x68cd50 ; VA=0068B814
c3_at 0xa7fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B819
c3_at 0xa7fe, 2, mov esi, dword [eax] ; VA=0068B81B
c3_at 0xa800, 3, call dword [byte esi + 0x30] ; VA=0068B81D
c3_at 0xa803, 5, mov ecx, strict dword 0x6941e8 ; VA=0068B820
c3_at 0xa808, 5, mov edx, strict dword 0x68cda0 ; VA=0068B825
c3_at 0xa80d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B82A
c3_at 0xa80f, 2, mov esi, dword [eax] ; VA=0068B82C
c3_at 0xa811, 3, call dword [byte esi + 0x30] ; VA=0068B82E
c3_at 0xa814, 5, mov ecx, strict dword 0x694210 ; VA=0068B831
c3_at 0xa819, 5, mov edx, strict dword 0x68ce04 ; VA=0068B836
c3_at 0xa81e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B83B
c3_at 0xa820, 2, mov esi, dword [eax] ; VA=0068B83D
c3_at 0xa822, 3, call dword [byte esi + 0x30] ; VA=0068B83F
c3_at 0xa825, 5, mov ecx, strict dword 0x694248 ; VA=0068B842
c3_at 0xa82a, 5, mov edx, strict dword 0x68ce5c ; VA=0068B847
c3_at 0xa82f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B84C
c3_at 0xa831, 2, mov esi, dword [eax] ; VA=0068B84E
c3_at 0xa833, 3, call dword [byte esi + 0x30] ; VA=0068B850
c3_at 0xa836, 5, mov ecx, strict dword 0x694270 ; VA=0068B853
c3_at 0xa83b, 5, mov edx, strict dword 0x68cec0 ; VA=0068B858
c3_at 0xa840, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B85D
c3_at 0xa842, 2, mov esi, dword [eax] ; VA=0068B85F
c3_at 0xa844, 3, call dword [byte esi + 0x30] ; VA=0068B861
c3_at 0xa847, 5, mov ecx, strict dword 0x694298 ; VA=0068B864
c3_at 0xa84c, 5, mov edx, strict dword 0x68cf1c ; VA=0068B869
c3_at 0xa851, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B86E
c3_at 0xa853, 2, mov esi, dword [eax] ; VA=0068B870
c3_at 0xa855, 3, call dword [byte esi + 0x30] ; VA=0068B872
c3_at 0xa858, 5, mov ecx, strict dword 0x6942c0 ; VA=0068B875
c3_at 0xa85d, 5, mov edx, strict dword 0x68cf80 ; VA=0068B87A
c3_at 0xa862, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B87F
c3_at 0xa864, 2, mov esi, dword [eax] ; VA=0068B881
c3_at 0xa866, 3, call dword [byte esi + 0x30] ; VA=0068B883
c3_at 0xa869, 5, mov ecx, strict dword 0x6942f4 ; VA=0068B886
c3_at 0xa86e, 5, mov edx, strict dword 0x68cfdc ; VA=0068B88B
c3_at 0xa873, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B890
c3_at 0xa875, 2, mov esi, dword [eax] ; VA=0068B892
c3_at 0xa877, 3, call dword [byte esi + 0x30] ; VA=0068B894
c3_at 0xa87a, 5, mov ecx, strict dword 0x69431c ; VA=0068B897
c3_at 0xa87f, 5, mov edx, strict dword 0x68d038 ; VA=0068B89C
c3_at 0xa884, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B8A1
c3_at 0xa886, 2, mov esi, dword [eax] ; VA=0068B8A3
c3_at 0xa888, 3, call dword [byte esi + 0x30] ; VA=0068B8A5
c3_at 0xa88b, 5, mov ecx, strict dword 0x694344 ; VA=0068B8A8
c3_at 0xa890, 5, mov edx, strict dword 0x68d09c ; VA=0068B8AD
c3_at 0xa895, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B8B2
c3_at 0xa897, 2, mov esi, dword [eax] ; VA=0068B8B4
c3_at 0xa899, 3, call dword [byte esi + 0x30] ; VA=0068B8B6
c3_at 0xa89c, 5, mov ecx, strict dword 0x69436c ; VA=0068B8B9
c3_at 0xa8a1, 5, mov edx, strict dword 0x68d100 ; VA=0068B8BE
c3_at 0xa8a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B8C3
c3_at 0xa8a8, 2, mov esi, dword [eax] ; VA=0068B8C5
c3_at 0xa8aa, 3, call dword [byte esi + 0x30] ; VA=0068B8C7
c3_at 0xa8ad, 5, mov ecx, strict dword 0x6943a4 ; VA=0068B8CA
c3_at 0xa8b2, 5, mov edx, strict dword 0x68d158 ; VA=0068B8CF
c3_at 0xa8b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B8D4
c3_at 0xa8b9, 2, mov esi, dword [eax] ; VA=0068B8D6
c3_at 0xa8bb, 3, call dword [byte esi + 0x30] ; VA=0068B8D8
c3_at 0xa8be, 5, mov ecx, strict dword 0x6943cc ; VA=0068B8DB
c3_at 0xa8c3, 5, mov edx, strict dword 0x68d1b4 ; VA=0068B8E0
c3_at 0xa8c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B8E5
c3_at 0xa8ca, 2, mov esi, dword [eax] ; VA=0068B8E7
c3_at 0xa8cc, 3, call dword [byte esi + 0x30] ; VA=0068B8E9
c3_at 0xa8cf, 5, mov ecx, strict dword 0x6943f4 ; VA=0068B8EC
c3_at 0xa8d4, 5, mov edx, strict dword 0x68d218 ; VA=0068B8F1
c3_at 0xa8d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B8F6
c3_at 0xa8db, 2, mov esi, dword [eax] ; VA=0068B8F8
c3_at 0xa8dd, 3, call dword [byte esi + 0x30] ; VA=0068B8FA
c3_at 0xa8e0, 5, mov ecx, strict dword 0x694428 ; VA=0068B8FD
c3_at 0xa8e5, 5, mov edx, strict dword 0x68d274 ; VA=0068B902
c3_at 0xa8ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B907
c3_at 0xa8ec, 2, mov esi, dword [eax] ; VA=0068B909
c3_at 0xa8ee, 3, call dword [byte esi + 0x30] ; VA=0068B90B
c3_at 0xa8f1, 5, mov ecx, strict dword 0x694450 ; VA=0068B90E
c3_at 0xa8f6, 5, mov edx, strict dword 0x68d2d8 ; VA=0068B913
c3_at 0xa8fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B918
c3_at 0xa8fd, 2, mov esi, dword [eax] ; VA=0068B91A
c3_at 0xa8ff, 3, call dword [byte esi + 0x30] ; VA=0068B91C
c3_at 0xa902, 5, mov ecx, strict dword 0x694478 ; VA=0068B91F
c3_at 0xa907, 5, mov edx, strict dword 0x68d334 ; VA=0068B924
c3_at 0xa90c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B929
c3_at 0xa90e, 2, mov esi, dword [eax] ; VA=0068B92B
c3_at 0xa910, 3, call dword [byte esi + 0x30] ; VA=0068B92D
c3_at 0xa913, 5, mov ecx, strict dword 0x6944a0 ; VA=0068B930
c3_at 0xa918, 5, mov edx, strict dword 0x68d398 ; VA=0068B935
c3_at 0xa91d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B93A
c3_at 0xa91f, 2, mov esi, dword [eax] ; VA=0068B93C
c3_at 0xa921, 3, call dword [byte esi + 0x30] ; VA=0068B93E
c3_at 0xa924, 5, mov ecx, strict dword 0x6944fc ; VA=0068B941
c3_at 0xa929, 5, mov edx, strict dword 0x68d3f0 ; VA=0068B946
c3_at 0xa92e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B94B
c3_at 0xa930, 2, mov esi, dword [eax] ; VA=0068B94D
c3_at 0xa932, 3, call dword [byte esi + 0x30] ; VA=0068B94F
c3_at 0xa935, 5, mov ecx, strict dword 0x69454c ; VA=0068B952
c3_at 0xa93a, 5, mov edx, strict dword 0x68d43c ; VA=0068B957
c3_at 0xa93f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B95C
c3_at 0xa941, 2, mov esi, dword [eax] ; VA=0068B95E
c3_at 0xa943, 3, call dword [byte esi + 0x30] ; VA=0068B960
c3_at 0xa946, 5, mov ecx, strict dword 0x694590 ; VA=0068B963
c3_at 0xa94b, 5, mov edx, strict dword 0x68d498 ; VA=0068B968
c3_at 0xa950, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B96D
c3_at 0xa952, 2, mov esi, dword [eax] ; VA=0068B96F
c3_at 0xa954, 3, call dword [byte esi + 0x30] ; VA=0068B971
c3_at 0xa957, 5, mov ecx, strict dword 0x6945c8 ; VA=0068B974
c3_at 0xa95c, 5, mov edx, strict dword 0x68d4e4 ; VA=0068B979
c3_at 0xa961, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B97E
c3_at 0xa963, 2, mov esi, dword [eax] ; VA=0068B980
c3_at 0xa965, 3, call dword [byte esi + 0x30] ; VA=0068B982
c3_at 0xa968, 5, mov ecx, strict dword 0x6945f8 ; VA=0068B985
c3_at 0xa96d, 5, mov edx, strict dword 0x68d544 ; VA=0068B98A
c3_at 0xa972, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B98F
c3_at 0xa974, 2, mov esi, dword [eax] ; VA=0068B991
c3_at 0xa976, 3, call dword [byte esi + 0x30] ; VA=0068B993
c3_at 0xa979, 5, mov ecx, strict dword 0x694618 ; VA=0068B996
c3_at 0xa97e, 5, mov edx, strict dword 0x68d594 ; VA=0068B99B
c3_at 0xa983, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B9A0
c3_at 0xa985, 2, mov esi, dword [eax] ; VA=0068B9A2
c3_at 0xa987, 3, call dword [byte esi + 0x30] ; VA=0068B9A4
c3_at 0xa98a, 5, mov ecx, strict dword 0x694638 ; VA=0068B9A7
c3_at 0xa98f, 5, mov edx, strict dword 0x68d5f0 ; VA=0068B9AC
c3_at 0xa994, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B9B1
c3_at 0xa996, 2, mov esi, dword [eax] ; VA=0068B9B3
c3_at 0xa998, 3, call dword [byte esi + 0x30] ; VA=0068B9B5
c3_at 0xa99b, 5, mov ecx, strict dword 0x694698 ; VA=0068B9B8
c3_at 0xa9a0, 5, mov edx, strict dword 0x68d654 ; VA=0068B9BD
c3_at 0xa9a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B9C2
c3_at 0xa9a7, 2, mov esi, dword [eax] ; VA=0068B9C4
c3_at 0xa9a9, 3, call dword [byte esi + 0x30] ; VA=0068B9C6
c3_at 0xa9ac, 5, mov ecx, strict dword 0x694758 ; VA=0068B9C9
c3_at 0xa9b1, 5, mov edx, strict dword 0x68d6dc ; VA=0068B9CE
c3_at 0xa9b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B9D3
c3_at 0xa9b8, 2, mov esi, dword [eax] ; VA=0068B9D5
c3_at 0xa9ba, 3, call dword [byte esi + 0x30] ; VA=0068B9D7
c3_at 0xa9bd, 5, mov ecx, strict dword 0x694790 ; VA=0068B9DA
c3_at 0xa9c2, 5, mov edx, strict dword 0x68d730 ; VA=0068B9DF
c3_at 0xa9c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B9E4
c3_at 0xa9c9, 2, mov esi, dword [eax] ; VA=0068B9E6
c3_at 0xa9cb, 3, call dword [byte esi + 0x30] ; VA=0068B9E8
c3_at 0xa9ce, 5, mov ecx, strict dword 0x694814 ; VA=0068B9EB
c3_at 0xa9d3, 5, mov edx, strict dword 0x68d7e4 ; VA=0068B9F0
c3_at 0xa9d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068B9F5
c3_at 0xa9da, 2, mov esi, dword [eax] ; VA=0068B9F7
c3_at 0xa9dc, 3, call dword [byte esi + 0x30] ; VA=0068B9F9
c3_at 0xa9df, 5, mov ecx, strict dword 0x694860 ; VA=0068B9FC
c3_at 0xa9e4, 5, mov edx, strict dword 0x68d82c ; VA=0068BA01
c3_at 0xa9e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA06
c3_at 0xa9eb, 2, mov esi, dword [eax] ; VA=0068BA08
c3_at 0xa9ed, 3, call dword [byte esi + 0x30] ; VA=0068BA0A
c3_at 0xa9f0, 5, mov ecx, strict dword 0x6948a0 ; VA=0068BA0D
c3_at 0xa9f5, 5, mov edx, strict dword 0x68d888 ; VA=0068BA12
c3_at 0xa9fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA17
c3_at 0xa9fc, 2, mov esi, dword [eax] ; VA=0068BA19
c3_at 0xa9fe, 3, call dword [byte esi + 0x30] ; VA=0068BA1B
c3_at 0xaa01, 5, mov ecx, strict dword 0x6948d4 ; VA=0068BA1E
c3_at 0xaa06, 5, mov edx, strict dword 0x68d8d0 ; VA=0068BA23
c3_at 0xaa0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA28
c3_at 0xaa0d, 2, mov esi, dword [eax] ; VA=0068BA2A
c3_at 0xaa0f, 3, call dword [byte esi + 0x30] ; VA=0068BA2C
c3_at 0xaa12, 5, mov ecx, strict dword 0x694920 ; VA=0068BA2F
c3_at 0xaa17, 5, mov edx, strict dword 0x68d91c ; VA=0068BA34
c3_at 0xaa1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA39
c3_at 0xaa1e, 2, mov esi, dword [eax] ; VA=0068BA3B
c3_at 0xaa20, 3, call dword [byte esi + 0x30] ; VA=0068BA3D
c3_at 0xaa23, 5, mov ecx, strict dword 0x694944 ; VA=0068BA40
c3_at 0xaa28, 5, mov edx, strict dword 0x68d94c ; VA=0068BA45
c3_at 0xaa2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA4A
c3_at 0xaa2f, 2, mov esi, dword [eax] ; VA=0068BA4C
c3_at 0xaa31, 3, call dword [byte esi + 0x30] ; VA=0068BA4E
c3_at 0xaa34, 5, mov ecx, strict dword 0x6949c4 ; VA=0068BA51
c3_at 0xaa39, 5, mov edx, strict dword 0x68d99c ; VA=0068BA56
c3_at 0xaa3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA5B
c3_at 0xaa40, 2, mov esi, dword [eax] ; VA=0068BA5D
c3_at 0xaa42, 3, call dword [byte esi + 0x30] ; VA=0068BA5F
c3_at 0xaa45, 5, mov ecx, strict dword 0x694a08 ; VA=0068BA62
c3_at 0xaa4a, 5, mov edx, strict dword 0x68d9d4 ; VA=0068BA67
c3_at 0xaa4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA6C
c3_at 0xaa51, 2, mov esi, dword [eax] ; VA=0068BA6E
c3_at 0xaa53, 3, call dword [byte esi + 0x30] ; VA=0068BA70
c3_at 0xaa56, 5, mov ecx, strict dword 0x694a2c ; VA=0068BA73
c3_at 0xaa5b, 5, mov edx, strict dword 0x68da0c ; VA=0068BA78
c3_at 0xaa60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA7D
c3_at 0xaa62, 2, mov esi, dword [eax] ; VA=0068BA7F
c3_at 0xaa64, 3, call dword [byte esi + 0x30] ; VA=0068BA81
c3_at 0xaa67, 5, mov ecx, strict dword 0x694a58 ; VA=0068BA84
c3_at 0xaa6c, 5, mov edx, strict dword 0x68da44 ; VA=0068BA89
c3_at 0xaa71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA8E
c3_at 0xaa73, 2, mov esi, dword [eax] ; VA=0068BA90
c3_at 0xaa75, 3, call dword [byte esi + 0x30] ; VA=0068BA92
c3_at 0xaa78, 5, mov ecx, strict dword 0x694a88 ; VA=0068BA95
c3_at 0xaa7d, 5, mov edx, strict dword 0x68da8c ; VA=0068BA9A
c3_at 0xaa82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BA9F
c3_at 0xaa84, 2, mov esi, dword [eax] ; VA=0068BAA1
c3_at 0xaa86, 3, call dword [byte esi + 0x30] ; VA=0068BAA3
c3_at 0xaa89, 5, mov ecx, strict dword 0x694ae0 ; VA=0068BAA6
c3_at 0xaa8e, 5, mov edx, strict dword 0x68dae8 ; VA=0068BAAB
c3_at 0xaa93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BAB0
c3_at 0xaa95, 2, mov esi, dword [eax] ; VA=0068BAB2
c3_at 0xaa97, 3, call dword [byte esi + 0x30] ; VA=0068BAB4
c3_at 0xaa9a, 5, mov ecx, strict dword 0x694b38 ; VA=0068BAB7
c3_at 0xaa9f, 5, mov edx, strict dword 0x68db48 ; VA=0068BABC
c3_at 0xaaa4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BAC1
c3_at 0xaaa6, 2, mov esi, dword [eax] ; VA=0068BAC3
c3_at 0xaaa8, 3, call dword [byte esi + 0x30] ; VA=0068BAC5
c3_at 0xaaab, 5, mov ecx, strict dword 0x694b98 ; VA=0068BAC8
c3_at 0xaab0, 5, mov edx, strict dword 0x68dbc0 ; VA=0068BACD
c3_at 0xaab5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BAD2
c3_at 0xaab7, 2, mov esi, dword [eax] ; VA=0068BAD4
c3_at 0xaab9, 3, call dword [byte esi + 0x30] ; VA=0068BAD6
c3_at 0xaabc, 5, mov ecx, strict dword 0x694bb8 ; VA=0068BAD9
c3_at 0xaac1, 5, mov edx, strict dword 0x68dc08 ; VA=0068BADE
c3_at 0xaac6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BAE3
c3_at 0xaac8, 2, mov esi, dword [eax] ; VA=0068BAE5
c3_at 0xaaca, 3, call dword [byte esi + 0x30] ; VA=0068BAE7
c3_at 0xaacd, 5, mov ecx, strict dword 0x694c50 ; VA=0068BAEA
c3_at 0xaad2, 5, mov edx, strict dword 0x68dcf0 ; VA=0068BAEF
c3_at 0xaad7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BAF4
c3_at 0xaad9, 2, mov esi, dword [eax] ; VA=0068BAF6
c3_at 0xaadb, 3, call dword [byte esi + 0x30] ; VA=0068BAF8
c3_at 0xaade, 5, mov ecx, strict dword 0x694c64 ; VA=0068BAFB
c3_at 0xaae3, 5, mov edx, strict dword 0x68dd14 ; VA=0068BB00
c3_at 0xaae8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB05
c3_at 0xaaea, 2, mov esi, dword [eax] ; VA=0068BB07
c3_at 0xaaec, 3, call dword [byte esi + 0x30] ; VA=0068BB09
c3_at 0xaaef, 5, mov ecx, strict dword 0x694cb8 ; VA=0068BB0C
c3_at 0xaaf4, 5, mov edx, strict dword 0x68dd78 ; VA=0068BB11
c3_at 0xaaf9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB16
c3_at 0xaafb, 2, mov esi, dword [eax] ; VA=0068BB18
c3_at 0xaafd, 3, call dword [byte esi + 0x30] ; VA=0068BB1A
c3_at 0xab00, 5, mov ecx, strict dword 0x694d0c ; VA=0068BB1D
c3_at 0xab05, 5, mov edx, strict dword 0x68dddc ; VA=0068BB22
c3_at 0xab0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB27
c3_at 0xab0c, 2, mov esi, dword [eax] ; VA=0068BB29
c3_at 0xab0e, 3, call dword [byte esi + 0x30] ; VA=0068BB2B
c3_at 0xab11, 5, mov ecx, strict dword 0x694d54 ; VA=0068BB2E
c3_at 0xab16, 5, mov edx, strict dword 0x68de44 ; VA=0068BB33
c3_at 0xab1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB38
c3_at 0xab1d, 2, mov esi, dword [eax] ; VA=0068BB3A
c3_at 0xab1f, 3, call dword [byte esi + 0x30] ; VA=0068BB3C
c3_at 0xab22, 5, mov ecx, strict dword 0x694d9c ; VA=0068BB3F
c3_at 0xab27, 5, mov edx, strict dword 0x68deac ; VA=0068BB44
c3_at 0xab2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB49
c3_at 0xab2e, 2, mov esi, dword [eax] ; VA=0068BB4B
c3_at 0xab30, 3, call dword [byte esi + 0x30] ; VA=0068BB4D
c3_at 0xab33, 5, mov ecx, strict dword 0x694e10 ; VA=0068BB50
c3_at 0xab38, 5, mov edx, strict dword 0x68df64 ; VA=0068BB55
c3_at 0xab3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB5A
c3_at 0xab3f, 2, mov esi, dword [eax] ; VA=0068BB5C
c3_at 0xab41, 3, call dword [byte esi + 0x30] ; VA=0068BB5E
c3_at 0xab44, 5, mov ecx, strict dword 0x694e68 ; VA=0068BB61
c3_at 0xab49, 5, mov edx, strict dword 0x68e028 ; VA=0068BB66
c3_at 0xab4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB6B
c3_at 0xab50, 2, mov esi, dword [eax] ; VA=0068BB6D
c3_at 0xab52, 3, call dword [byte esi + 0x30] ; VA=0068BB6F
c3_at 0xab55, 5, mov ecx, strict dword 0x694ea0 ; VA=0068BB72
c3_at 0xab5a, 5, mov edx, strict dword 0x68e05c ; VA=0068BB77
c3_at 0xab5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB7C
c3_at 0xab61, 2, mov esi, dword [eax] ; VA=0068BB7E
c3_at 0xab63, 3, call dword [byte esi + 0x30] ; VA=0068BB80
c3_at 0xab66, 5, mov ecx, strict dword 0x694ec8 ; VA=0068BB83
c3_at 0xab6b, 5, mov edx, strict dword 0x68e0b0 ; VA=0068BB88
c3_at 0xab70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB8D
c3_at 0xab72, 2, mov esi, dword [eax] ; VA=0068BB8F
c3_at 0xab74, 3, call dword [byte esi + 0x30] ; VA=0068BB91
c3_at 0xab77, 5, mov ecx, strict dword 0x694efc ; VA=0068BB94
c3_at 0xab7c, 5, mov edx, strict dword 0x68e108 ; VA=0068BB99
c3_at 0xab81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BB9E
c3_at 0xab83, 2, mov esi, dword [eax] ; VA=0068BBA0
c3_at 0xab85, 3, call dword [byte esi + 0x30] ; VA=0068BBA2
c3_at 0xab88, 5, mov ecx, strict dword 0x694f50 ; VA=0068BBA5
c3_at 0xab8d, 5, mov edx, strict dword 0x68e168 ; VA=0068BBAA
c3_at 0xab92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BBAF
c3_at 0xab94, 2, mov esi, dword [eax] ; VA=0068BBB1
c3_at 0xab96, 3, call dword [byte esi + 0x30] ; VA=0068BBB3
c3_at 0xab99, 5, mov ecx, strict dword 0x694fb4 ; VA=0068BBB6
c3_at 0xab9e, 5, mov edx, strict dword 0x68e1c8 ; VA=0068BBBB
c3_at 0xaba3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BBC0
c3_at 0xaba5, 2, mov esi, dword [eax] ; VA=0068BBC2
c3_at 0xaba7, 3, call dword [byte esi + 0x30] ; VA=0068BBC4
c3_at 0xabaa, 5, mov ecx, strict dword 0x694fd8 ; VA=0068BBC7
c3_at 0xabaf, 5, mov edx, strict dword 0x68e220 ; VA=0068BBCC
c3_at 0xabb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BBD1
c3_at 0xabb6, 2, mov esi, dword [eax] ; VA=0068BBD3
c3_at 0xabb8, 3, call dword [byte esi + 0x30] ; VA=0068BBD5
c3_at 0xabbb, 5, mov ecx, strict dword 0x69503c ; VA=0068BBD8
c3_at 0xabc0, 5, mov edx, strict dword 0x68e280 ; VA=0068BBDD
c3_at 0xabc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BBE2
c3_at 0xabc7, 2, mov esi, dword [eax] ; VA=0068BBE4
c3_at 0xabc9, 3, call dword [byte esi + 0x30] ; VA=0068BBE6
c3_at 0xabcc, 5, mov ecx, strict dword 0x695058 ; VA=0068BBE9
c3_at 0xabd1, 5, mov edx, strict dword 0x68e2cc ; VA=0068BBEE
c3_at 0xabd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BBF3
c3_at 0xabd8, 2, mov esi, dword [eax] ; VA=0068BBF5
c3_at 0xabda, 3, call dword [byte esi + 0x30] ; VA=0068BBF7
c3_at 0xabdd, 5, mov ecx, strict dword 0x69507c ; VA=0068BBFA
c3_at 0xabe2, 5, mov edx, strict dword 0x68e320 ; VA=0068BBFF
c3_at 0xabe7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC04
c3_at 0xabe9, 2, mov esi, dword [eax] ; VA=0068BC06
c3_at 0xabeb, 3, call dword [byte esi + 0x30] ; VA=0068BC08
c3_at 0xabee, 5, mov ecx, strict dword 0x6950a0 ; VA=0068BC0B
c3_at 0xabf3, 5, mov edx, strict dword 0x68e370 ; VA=0068BC10
c3_at 0xabf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC15
c3_at 0xabfa, 2, mov esi, dword [eax] ; VA=0068BC17
c3_at 0xabfc, 3, call dword [byte esi + 0x30] ; VA=0068BC19
c3_at 0xabff, 5, mov ecx, strict dword 0x6950c8 ; VA=0068BC1C
c3_at 0xac04, 5, mov edx, strict dword 0x68e3d8 ; VA=0068BC21
c3_at 0xac09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC26
c3_at 0xac0b, 2, mov esi, dword [eax] ; VA=0068BC28
c3_at 0xac0d, 3, call dword [byte esi + 0x30] ; VA=0068BC2A
c3_at 0xac10, 5, mov ecx, strict dword 0x69510c ; VA=0068BC2D
c3_at 0xac15, 5, mov edx, strict dword 0x68e420 ; VA=0068BC32
c3_at 0xac1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC37
c3_at 0xac1c, 2, mov esi, dword [eax] ; VA=0068BC39
c3_at 0xac1e, 3, call dword [byte esi + 0x30] ; VA=0068BC3B
c3_at 0xac21, 5, mov ecx, strict dword 0x695148 ; VA=0068BC3E
c3_at 0xac26, 5, mov edx, strict dword 0x68e468 ; VA=0068BC43
c3_at 0xac2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC48
c3_at 0xac2d, 2, mov esi, dword [eax] ; VA=0068BC4A
c3_at 0xac2f, 3, call dword [byte esi + 0x30] ; VA=0068BC4C
c3_at 0xac32, 5, mov ecx, strict dword 0x695168 ; VA=0068BC4F
c3_at 0xac37, 5, mov edx, strict dword 0x68e4ac ; VA=0068BC54
c3_at 0xac3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC59
c3_at 0xac3e, 2, mov esi, dword [eax] ; VA=0068BC5B
c3_at 0xac40, 3, call dword [byte esi + 0x30] ; VA=0068BC5D
c3_at 0xac43, 5, mov ecx, strict dword 0x6951b4 ; VA=0068BC60
c3_at 0xac48, 5, mov edx, strict dword 0x68e4ec ; VA=0068BC65
c3_at 0xac4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC6A
c3_at 0xac4f, 2, mov esi, dword [eax] ; VA=0068BC6C
c3_at 0xac51, 3, call dword [byte esi + 0x30] ; VA=0068BC6E
c3_at 0xac54, 5, mov ecx, strict dword 0x6951d4 ; VA=0068BC71
c3_at 0xac59, 5, mov edx, strict dword 0x68e528 ; VA=0068BC76
c3_at 0xac5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC7B
c3_at 0xac60, 2, mov esi, dword [eax] ; VA=0068BC7D
c3_at 0xac62, 3, call dword [byte esi + 0x30] ; VA=0068BC7F
c3_at 0xac65, 5, mov ecx, strict dword 0x6951f8 ; VA=0068BC82
c3_at 0xac6a, 5, mov edx, strict dword 0x68e57c ; VA=0068BC87
c3_at 0xac6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC8C
c3_at 0xac71, 2, mov esi, dword [eax] ; VA=0068BC8E
c3_at 0xac73, 3, call dword [byte esi + 0x30] ; VA=0068BC90
c3_at 0xac76, 5, mov ecx, strict dword 0x695228 ; VA=0068BC93
c3_at 0xac7b, 5, mov edx, strict dword 0x68e5bc ; VA=0068BC98
c3_at 0xac80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BC9D
c3_at 0xac82, 2, mov esi, dword [eax] ; VA=0068BC9F
c3_at 0xac84, 3, call dword [byte esi + 0x30] ; VA=0068BCA1
c3_at 0xac87, 5, mov ecx, strict dword 0x695270 ; VA=0068BCA4
c3_at 0xac8c, 5, mov edx, strict dword 0x68e624 ; VA=0068BCA9
c3_at 0xac91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BCAE
c3_at 0xac93, 2, mov esi, dword [eax] ; VA=0068BCB0
c3_at 0xac95, 3, call dword [byte esi + 0x30] ; VA=0068BCB2
c3_at 0xac98, 5, mov ecx, strict dword 0x695294 ; VA=0068BCB5
c3_at 0xac9d, 5, mov edx, strict dword 0x68e674 ; VA=0068BCBA
c3_at 0xaca2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BCBF
c3_at 0xaca4, 2, mov esi, dword [eax] ; VA=0068BCC1
c3_at 0xaca6, 3, call dword [byte esi + 0x30] ; VA=0068BCC3
c3_at 0xaca9, 5, mov ecx, strict dword 0x6952b8 ; VA=0068BCC6
c3_at 0xacae, 5, mov edx, strict dword 0x68e6c4 ; VA=0068BCCB
c3_at 0xacb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BCD0
c3_at 0xacb5, 2, mov esi, dword [eax] ; VA=0068BCD2
c3_at 0xacb7, 3, call dword [byte esi + 0x30] ; VA=0068BCD4
c3_at 0xacba, 5, mov ecx, strict dword 0x6952e0 ; VA=0068BCD7
c3_at 0xacbf, 5, mov edx, strict dword 0x68e714 ; VA=0068BCDC
c3_at 0xacc4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BCE1
c3_at 0xacc6, 2, mov esi, dword [eax] ; VA=0068BCE3
c3_at 0xacc8, 3, call dword [byte esi + 0x30] ; VA=0068BCE5
c3_at 0xaccb, 5, mov ecx, strict dword 0x695304 ; VA=0068BCE8
c3_at 0xacd0, 5, mov edx, strict dword 0x68e764 ; VA=0068BCED
c3_at 0xacd5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BCF2
c3_at 0xacd7, 2, mov esi, dword [eax] ; VA=0068BCF4
c3_at 0xacd9, 3, call dword [byte esi + 0x30] ; VA=0068BCF6
c3_at 0xacdc, 5, mov ecx, strict dword 0x695334 ; VA=0068BCF9
c3_at 0xace1, 5, mov edx, strict dword 0x68e7b8 ; VA=0068BCFE
c3_at 0xace6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD03
c3_at 0xace8, 2, mov esi, dword [eax] ; VA=0068BD05
c3_at 0xacea, 3, call dword [byte esi + 0x30] ; VA=0068BD07
c3_at 0xaced, 5, mov ecx, strict dword 0x695364 ; VA=0068BD0A
c3_at 0xacf2, 5, mov edx, strict dword 0x68e810 ; VA=0068BD0F
c3_at 0xacf7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD14
c3_at 0xacf9, 2, mov esi, dword [eax] ; VA=0068BD16
c3_at 0xacfb, 3, call dword [byte esi + 0x30] ; VA=0068BD18
c3_at 0xacfe, 5, mov ecx, strict dword 0x69548c ; VA=0068BD1B
c3_at 0xad03, 5, mov edx, strict dword 0x68e868 ; VA=0068BD20
c3_at 0xad08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD25
c3_at 0xad0a, 2, mov esi, dword [eax] ; VA=0068BD27
c3_at 0xad0c, 3, call dword [byte esi + 0x30] ; VA=0068BD29
c3_at 0xad0f, 5, mov ecx, strict dword 0x695394 ; VA=0068BD2C
c3_at 0xad14, 5, mov edx, strict dword 0x68e8bc ; VA=0068BD31
c3_at 0xad19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD36
c3_at 0xad1b, 2, mov esi, dword [eax] ; VA=0068BD38
c3_at 0xad1d, 3, call dword [byte esi + 0x30] ; VA=0068BD3A
c3_at 0xad20, 5, mov ecx, strict dword 0x6953b8 ; VA=0068BD3D
c3_at 0xad25, 5, mov edx, strict dword 0x68e910 ; VA=0068BD42
c3_at 0xad2a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD47
c3_at 0xad2c, 2, mov esi, dword [eax] ; VA=0068BD49
c3_at 0xad2e, 3, call dword [byte esi + 0x30] ; VA=0068BD4B
c3_at 0xad31, 5, mov ecx, strict dword 0x69541c ; VA=0068BD4E
c3_at 0xad36, 5, mov edx, strict dword 0x68e96c ; VA=0068BD53
c3_at 0xad3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD58
c3_at 0xad3d, 2, mov esi, dword [eax] ; VA=0068BD5A
c3_at 0xad3f, 3, call dword [byte esi + 0x30] ; VA=0068BD5C
c3_at 0xad42, 5, mov ecx, strict dword 0x695468 ; VA=0068BD5F
c3_at 0xad47, 5, mov edx, strict dword 0x68e9d0 ; VA=0068BD64
c3_at 0xad4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD69
c3_at 0xad4e, 2, mov esi, dword [eax] ; VA=0068BD6B
c3_at 0xad50, 3, call dword [byte esi + 0x30] ; VA=0068BD6D
c3_at 0xad53, 5, mov ecx, strict dword 0x6954b0 ; VA=0068BD70
c3_at 0xad58, 5, mov edx, strict dword 0x68ea28 ; VA=0068BD75
c3_at 0xad5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD7A
c3_at 0xad5f, 2, mov esi, dword [eax] ; VA=0068BD7C
c3_at 0xad61, 3, call dword [byte esi + 0x30] ; VA=0068BD7E
c3_at 0xad64, 5, mov ecx, strict dword 0x6954d4 ; VA=0068BD81
c3_at 0xad69, 5, mov edx, strict dword 0x68ea80 ; VA=0068BD86
c3_at 0xad6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD8B
c3_at 0xad70, 2, mov esi, dword [eax] ; VA=0068BD8D
c3_at 0xad72, 3, call dword [byte esi + 0x30] ; VA=0068BD8F
c3_at 0xad75, 5, mov ecx, strict dword 0x6954f8 ; VA=0068BD92
c3_at 0xad7a, 5, mov edx, strict dword 0x68ead0 ; VA=0068BD97
c3_at 0xad7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BD9C
c3_at 0xad81, 2, mov esi, dword [eax] ; VA=0068BD9E
c3_at 0xad83, 3, call dword [byte esi + 0x30] ; VA=0068BDA0
c3_at 0xad86, 5, mov ecx, strict dword 0x6955f0 ; VA=0068BDA3
c3_at 0xad8b, 5, mov edx, strict dword 0x68eb70 ; VA=0068BDA8
c3_at 0xad90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BDAD
c3_at 0xad92, 2, mov esi, dword [eax] ; VA=0068BDAF
c3_at 0xad94, 3, call dword [byte esi + 0x30] ; VA=0068BDB1
c3_at 0xad97, 5, mov ecx, strict dword 0x6956e8 ; VA=0068BDB4
c3_at 0xad9c, 5, mov edx, strict dword 0x68ec10 ; VA=0068BDB9
c3_at 0xada1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BDBE
c3_at 0xada3, 2, mov esi, dword [eax] ; VA=0068BDC0
c3_at 0xada5, 3, call dword [byte esi + 0x30] ; VA=0068BDC2
c3_at 0xada8, 5, mov ecx, strict dword 0x6957e0 ; VA=0068BDC5
c3_at 0xadad, 5, mov edx, strict dword 0x68ecac ; VA=0068BDCA
c3_at 0xadb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BDCF
c3_at 0xadb4, 2, mov esi, dword [eax] ; VA=0068BDD1
c3_at 0xadb6, 3, call dword [byte esi + 0x30] ; VA=0068BDD3
c3_at 0xadb9, 5, mov ecx, strict dword 0x6958d8 ; VA=0068BDD6
c3_at 0xadbe, 5, mov edx, strict dword 0x68ed48 ; VA=0068BDDB
c3_at 0xadc3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BDE0
c3_at 0xadc5, 2, mov esi, dword [eax] ; VA=0068BDE2
c3_at 0xadc7, 3, call dword [byte esi + 0x30] ; VA=0068BDE4
c3_at 0xadca, 5, mov ecx, strict dword 0x6959d0 ; VA=0068BDE7
c3_at 0xadcf, 5, mov edx, strict dword 0x68edec ; VA=0068BDEC
c3_at 0xadd4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BDF1
c3_at 0xadd6, 2, mov esi, dword [eax] ; VA=0068BDF3
c3_at 0xadd8, 3, call dword [byte esi + 0x30] ; VA=0068BDF5
c3_at 0xaddb, 5, mov ecx, strict dword 0x695ac8 ; VA=0068BDF8
c3_at 0xade0, 5, mov edx, strict dword 0x68ee8c ; VA=0068BDFD
c3_at 0xade5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE02
c3_at 0xade7, 2, mov esi, dword [eax] ; VA=0068BE04
c3_at 0xade9, 3, call dword [byte esi + 0x30] ; VA=0068BE06
c3_at 0xadec, 5, mov ecx, strict dword 0x695bc0 ; VA=0068BE09
c3_at 0xadf1, 5, mov edx, strict dword 0x68ef2c ; VA=0068BE0E
c3_at 0xadf6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE13
c3_at 0xadf8, 2, mov esi, dword [eax] ; VA=0068BE15
c3_at 0xadfa, 3, call dword [byte esi + 0x30] ; VA=0068BE17
c3_at 0xadfd, 5, mov ecx, strict dword 0x695cb8 ; VA=0068BE1A
c3_at 0xae02, 5, mov edx, strict dword 0x68efcc ; VA=0068BE1F
c3_at 0xae07, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE24
c3_at 0xae09, 2, mov esi, dword [eax] ; VA=0068BE26
c3_at 0xae0b, 3, call dword [byte esi + 0x30] ; VA=0068BE28
c3_at 0xae0e, 5, mov ecx, strict dword 0x695db0 ; VA=0068BE2B
c3_at 0xae13, 5, mov edx, strict dword 0x68f060 ; VA=0068BE30
c3_at 0xae18, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE35
c3_at 0xae1a, 2, mov esi, dword [eax] ; VA=0068BE37
c3_at 0xae1c, 3, call dword [byte esi + 0x30] ; VA=0068BE39
c3_at 0xae1f, 5, mov ecx, strict dword 0x695ea8 ; VA=0068BE3C
c3_at 0xae24, 5, mov edx, strict dword 0x68f0f8 ; VA=0068BE41
c3_at 0xae29, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE46
c3_at 0xae2b, 2, mov esi, dword [eax] ; VA=0068BE48
c3_at 0xae2d, 3, call dword [byte esi + 0x30] ; VA=0068BE4A
c3_at 0xae30, 5, mov ecx, strict dword 0x695f38 ; VA=0068BE4D
c3_at 0xae35, 5, mov edx, strict dword 0x68f160 ; VA=0068BE52
c3_at 0xae3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE57
c3_at 0xae3c, 2, mov esi, dword [eax] ; VA=0068BE59
c3_at 0xae3e, 3, call dword [byte esi + 0x30] ; VA=0068BE5B
c3_at 0xae41, 5, mov ecx, strict dword 0x695f74 ; VA=0068BE5E
c3_at 0xae46, 5, mov edx, strict dword 0x68f1b0 ; VA=0068BE63
c3_at 0xae4b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE68
c3_at 0xae4d, 2, mov esi, dword [eax] ; VA=0068BE6A
c3_at 0xae4f, 3, call dword [byte esi + 0x30] ; VA=0068BE6C
c3_at 0xae52, 5, mov ecx, strict dword 0x69603c ; VA=0068BE6F
c3_at 0xae57, 5, mov edx, strict dword 0x68f238 ; VA=0068BE74
c3_at 0xae5c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE79
c3_at 0xae5e, 2, mov esi, dword [eax] ; VA=0068BE7B
c3_at 0xae60, 3, call dword [byte esi + 0x30] ; VA=0068BE7D
c3_at 0xae63, 5, mov ecx, strict dword 0x6960c0 ; VA=0068BE80
c3_at 0xae68, 5, mov edx, strict dword 0x68f2c4 ; VA=0068BE85
c3_at 0xae6d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE8A
c3_at 0xae6f, 2, mov esi, dword [eax] ; VA=0068BE8C
c3_at 0xae71, 3, call dword [byte esi + 0x30] ; VA=0068BE8E
c3_at 0xae74, 5, mov ecx, strict dword 0x6961cc ; VA=0068BE91
c3_at 0xae79, 5, mov edx, strict dword 0x68f310 ; VA=0068BE96
c3_at 0xae7e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BE9B
c3_at 0xae80, 2, mov esi, dword [eax] ; VA=0068BE9D
c3_at 0xae82, 3, call dword [byte esi + 0x30] ; VA=0068BE9F
c3_at 0xae85, 5, mov ecx, strict dword 0x6961f8 ; VA=0068BEA2
c3_at 0xae8a, 5, mov edx, strict dword 0x68f354 ; VA=0068BEA7
c3_at 0xae8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BEAC
c3_at 0xae91, 2, mov esi, dword [eax] ; VA=0068BEAE
c3_at 0xae93, 3, call dword [byte esi + 0x30] ; VA=0068BEB0
c3_at 0xae96, 5, mov ecx, strict dword 0x696228 ; VA=0068BEB3
c3_at 0xae9b, 5, mov edx, strict dword 0x68f3a4 ; VA=0068BEB8
c3_at 0xaea0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BEBD
c3_at 0xaea2, 2, mov esi, dword [eax] ; VA=0068BEBF
c3_at 0xaea4, 3, call dword [byte esi + 0x30] ; VA=0068BEC1
c3_at 0xaea7, 5, mov ecx, strict dword 0x696258 ; VA=0068BEC4
c3_at 0xaeac, 5, mov edx, strict dword 0x68f3f4 ; VA=0068BEC9
c3_at 0xaeb1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BECE
c3_at 0xaeb3, 2, mov esi, dword [eax] ; VA=0068BED0
c3_at 0xaeb5, 3, call dword [byte esi + 0x30] ; VA=0068BED2
c3_at 0xaeb8, 5, mov ecx, strict dword 0x696294 ; VA=0068BED5
c3_at 0xaebd, 5, mov edx, strict dword 0x68f440 ; VA=0068BEDA
c3_at 0xaec2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BEDF
c3_at 0xaec4, 2, mov esi, dword [eax] ; VA=0068BEE1
c3_at 0xaec6, 3, call dword [byte esi + 0x30] ; VA=0068BEE3
c3_at 0xaec9, 5, mov ecx, strict dword 0x6962c8 ; VA=0068BEE6
c3_at 0xaece, 5, mov edx, strict dword 0x68f494 ; VA=0068BEEB
c3_at 0xaed3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BEF0
c3_at 0xaed5, 2, mov esi, dword [eax] ; VA=0068BEF2
c3_at 0xaed7, 3, call dword [byte esi + 0x30] ; VA=0068BEF4
c3_at 0xaeda, 5, mov ecx, strict dword 0x6962fc ; VA=0068BEF7
c3_at 0xaedf, 5, mov edx, strict dword 0x68f4d8 ; VA=0068BEFC
c3_at 0xaee4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF01
c3_at 0xaee6, 2, mov esi, dword [eax] ; VA=0068BF03
c3_at 0xaee8, 3, call dword [byte esi + 0x30] ; VA=0068BF05
c3_at 0xaeeb, 5, mov ecx, strict dword 0x696324 ; VA=0068BF08
c3_at 0xaef0, 5, mov edx, strict dword 0x68f520 ; VA=0068BF0D
c3_at 0xaef5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF12
c3_at 0xaef7, 2, mov esi, dword [eax] ; VA=0068BF14
c3_at 0xaef9, 3, call dword [byte esi + 0x30] ; VA=0068BF16
c3_at 0xaefc, 5, mov ecx, strict dword 0x696354 ; VA=0068BF19
c3_at 0xaf01, 5, mov edx, strict dword 0x68f57c ; VA=0068BF1E
c3_at 0xaf06, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF23
c3_at 0xaf08, 2, mov esi, dword [eax] ; VA=0068BF25
c3_at 0xaf0a, 3, call dword [byte esi + 0x30] ; VA=0068BF27
c3_at 0xaf0d, 5, mov ecx, strict dword 0x696388 ; VA=0068BF2A
c3_at 0xaf12, 5, mov edx, strict dword 0x68f5dc ; VA=0068BF2F
c3_at 0xaf17, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF34
c3_at 0xaf19, 2, mov esi, dword [eax] ; VA=0068BF36
c3_at 0xaf1b, 3, call dword [byte esi + 0x30] ; VA=0068BF38
c3_at 0xaf1e, 5, mov ecx, strict dword 0x6963c0 ; VA=0068BF3B
c3_at 0xaf23, 5, mov edx, strict dword 0x68f64c ; VA=0068BF40
c3_at 0xaf28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF45
c3_at 0xaf2a, 2, mov esi, dword [eax] ; VA=0068BF47
c3_at 0xaf2c, 3, call dword [byte esi + 0x30] ; VA=0068BF49
c3_at 0xaf2f, 5, mov ecx, strict dword 0x6963f8 ; VA=0068BF4C
c3_at 0xaf34, 5, mov edx, strict dword 0x68f6c8 ; VA=0068BF51
c3_at 0xaf39, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF56
c3_at 0xaf3b, 2, mov esi, dword [eax] ; VA=0068BF58
c3_at 0xaf3d, 3, call dword [byte esi + 0x30] ; VA=0068BF5A
c3_at 0xaf40, 5, mov ecx, strict dword 0x696434 ; VA=0068BF5D
c3_at 0xaf45, 5, mov edx, strict dword 0x68f754 ; VA=0068BF62
c3_at 0xaf4a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF67
c3_at 0xaf4c, 2, mov esi, dword [eax] ; VA=0068BF69
c3_at 0xaf4e, 3, call dword [byte esi + 0x30] ; VA=0068BF6B
c3_at 0xaf51, 5, mov ecx, strict dword 0x696488 ; VA=0068BF6E
c3_at 0xaf56, 5, mov edx, strict dword 0x68f7e0 ; VA=0068BF73
c3_at 0xaf5b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF78
c3_at 0xaf5d, 2, mov esi, dword [eax] ; VA=0068BF7A
c3_at 0xaf5f, 3, call dword [byte esi + 0x30] ; VA=0068BF7C
c3_at 0xaf62, 5, mov ecx, strict dword 0x6964d8 ; VA=0068BF7F
c3_at 0xaf67, 5, mov edx, strict dword 0x68f880 ; VA=0068BF84
c3_at 0xaf6c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF89
c3_at 0xaf6e, 2, mov esi, dword [eax] ; VA=0068BF8B
c3_at 0xaf70, 3, call dword [byte esi + 0x30] ; VA=0068BF8D
c3_at 0xaf73, 5, mov ecx, strict dword 0x696540 ; VA=0068BF90
c3_at 0xaf78, 5, mov edx, strict dword 0x68f924 ; VA=0068BF95
c3_at 0xaf7d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BF9A
c3_at 0xaf7f, 2, mov esi, dword [eax] ; VA=0068BF9C
c3_at 0xaf81, 3, call dword [byte esi + 0x30] ; VA=0068BF9E
c3_at 0xaf84, 5, mov ecx, strict dword 0x6965c0 ; VA=0068BFA1
c3_at 0xaf89, 5, mov edx, strict dword 0x68f99c ; VA=0068BFA6
c3_at 0xaf8e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BFAB
c3_at 0xaf90, 2, mov esi, dword [eax] ; VA=0068BFAD
c3_at 0xaf92, 3, call dword [byte esi + 0x30] ; VA=0068BFAF
c3_at 0xaf95, 5, mov ecx, strict dword 0x696624 ; VA=0068BFB2
c3_at 0xaf9a, 5, mov edx, strict dword 0x68fa04 ; VA=0068BFB7
c3_at 0xaf9f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BFBC
c3_at 0xafa1, 2, mov esi, dword [eax] ; VA=0068BFBE
c3_at 0xafa3, 3, call dword [byte esi + 0x30] ; VA=0068BFC0
c3_at 0xafa6, 5, mov ecx, strict dword 0x696658 ; VA=0068BFC3
c3_at 0xafab, 5, mov edx, strict dword 0x68fa68 ; VA=0068BFC8
c3_at 0xafb0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BFCD
c3_at 0xafb2, 2, mov esi, dword [eax] ; VA=0068BFCF
c3_at 0xafb4, 3, call dword [byte esi + 0x30] ; VA=0068BFD1
c3_at 0xafb7, 5, mov ecx, strict dword 0x696690 ; VA=0068BFD4
c3_at 0xafbc, 5, mov edx, strict dword 0x68fae4 ; VA=0068BFD9
c3_at 0xafc1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BFDE
c3_at 0xafc3, 2, mov esi, dword [eax] ; VA=0068BFE0
c3_at 0xafc5, 3, call dword [byte esi + 0x30] ; VA=0068BFE2
c3_at 0xafc8, 5, mov ecx, strict dword 0x6966e4 ; VA=0068BFE5
c3_at 0xafcd, 5, mov edx, strict dword 0x68fb70 ; VA=0068BFEA
c3_at 0xafd2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068BFEF
c3_at 0xafd4, 2, mov esi, dword [eax] ; VA=0068BFF1
c3_at 0xafd6, 3, call dword [byte esi + 0x30] ; VA=0068BFF3
c3_at 0xafd9, 5, mov ecx, strict dword 0x69673c ; VA=0068BFF6
c3_at 0xafde, 5, mov edx, strict dword 0x68fbf4 ; VA=0068BFFB
c3_at 0xafe3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C000
c3_at 0xafe5, 2, mov esi, dword [eax] ; VA=0068C002
c3_at 0xafe7, 3, call dword [byte esi + 0x30] ; VA=0068C004
c3_at 0xafea, 5, mov ecx, strict dword 0x696868 ; VA=0068C007
c3_at 0xafef, 5, mov edx, strict dword 0x68fcb4 ; VA=0068C00C
c3_at 0xaff4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C011
c3_at 0xaff6, 2, mov esi, dword [eax] ; VA=0068C013
c3_at 0xaff8, 3, call dword [byte esi + 0x30] ; VA=0068C015
c3_at 0xaffb, 5, mov ecx, strict dword 0x6969d0 ; VA=0068C018
c3_at 0xb000, 5, mov edx, strict dword 0x68fd70 ; VA=0068C01D
c3_at 0xb005, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C022
c3_at 0xb007, 2, mov esi, dword [eax] ; VA=0068C024
c3_at 0xb009, 3, call dword [byte esi + 0x30] ; VA=0068C026
c3_at 0xb00c, 5, mov ecx, strict dword 0x696a3c ; VA=0068C029
c3_at 0xb011, 5, mov edx, strict dword 0x68fe00 ; VA=0068C02E
c3_at 0xb016, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C033
c3_at 0xb018, 2, mov esi, dword [eax] ; VA=0068C035
c3_at 0xb01a, 3, call dword [byte esi + 0x30] ; VA=0068C037
c3_at 0xb01d, 5, mov ecx, strict dword 0x696aac ; VA=0068C03A
c3_at 0xb022, 5, mov edx, strict dword 0x68fe70 ; VA=0068C03F
c3_at 0xb027, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C044
c3_at 0xb029, 2, mov esi, dword [eax] ; VA=0068C046
c3_at 0xb02b, 3, call dword [byte esi + 0x30] ; VA=0068C048
c3_at 0xb02e, 5, mov ecx, strict dword 0x696b1c ; VA=0068C04B
c3_at 0xb033, 5, mov edx, strict dword 0x68fee0 ; VA=0068C050
c3_at 0xb038, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C055
c3_at 0xb03a, 2, mov esi, dword [eax] ; VA=0068C057
c3_at 0xb03c, 3, call dword [byte esi + 0x30] ; VA=0068C059
c3_at 0xb03f, 5, mov ecx, strict dword 0x696b70 ; VA=0068C05C
c3_at 0xb044, 5, mov edx, strict dword 0x68ff70 ; VA=0068C061
c3_at 0xb049, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C066
c3_at 0xb04b, 2, mov esi, dword [eax] ; VA=0068C068
c3_at 0xb04d, 3, call dword [byte esi + 0x30] ; VA=0068C06A
c3_at 0xb050, 5, mov ecx, strict dword 0x696c0c ; VA=0068C06D
c3_at 0xb055, 5, mov edx, strict dword 0x68fff4 ; VA=0068C072
c3_at 0xb05a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C077
c3_at 0xb05c, 2, mov esi, dword [eax] ; VA=0068C079
c3_at 0xb05e, 3, call dword [byte esi + 0x30] ; VA=0068C07B
c3_at 0xb061, 5, mov ecx, strict dword 0x696cb0 ; VA=0068C07E
c3_at 0xb066, 5, mov edx, strict dword 0x690088 ; VA=0068C083
c3_at 0xb06b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C088
c3_at 0xb06d, 2, mov esi, dword [eax] ; VA=0068C08A
c3_at 0xb06f, 3, call dword [byte esi + 0x30] ; VA=0068C08C
c3_at 0xb072, 5, mov ecx, strict dword 0x696d5c ; VA=0068C08F
c3_at 0xb077, 5, mov edx, strict dword 0x690110 ; VA=0068C094
c3_at 0xb07c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C099
c3_at 0xb07e, 2, mov esi, dword [eax] ; VA=0068C09B
c3_at 0xb080, 3, call dword [byte esi + 0x30] ; VA=0068C09D
c3_at 0xb083, 5, mov ecx, strict dword 0x696e00 ; VA=0068C0A0
c3_at 0xb088, 5, mov edx, strict dword 0x6901a0 ; VA=0068C0A5
c3_at 0xb08d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C0AA
c3_at 0xb08f, 2, mov esi, dword [eax] ; VA=0068C0AC
c3_at 0xb091, 3, call dword [byte esi + 0x30] ; VA=0068C0AE
c3_at 0xb094, 5, mov ecx, strict dword 0x696eb8 ; VA=0068C0B1
c3_at 0xb099, 5, mov edx, strict dword 0x690228 ; VA=0068C0B6
c3_at 0xb09e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C0BB
c3_at 0xb0a0, 2, mov esi, dword [eax] ; VA=0068C0BD
c3_at 0xb0a2, 3, call dword [byte esi + 0x30] ; VA=0068C0BF
c3_at 0xb0a5, 5, mov ecx, strict dword 0x696f6c ; VA=0068C0C2
c3_at 0xb0aa, 5, mov edx, strict dword 0x6902b8 ; VA=0068C0C7
c3_at 0xb0af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C0CC
c3_at 0xb0b1, 2, mov esi, dword [eax] ; VA=0068C0CE
c3_at 0xb0b3, 3, call dword [byte esi + 0x30] ; VA=0068C0D0
c3_at 0xb0b6, 5, mov ecx, strict dword 0x697000 ; VA=0068C0D3
c3_at 0xb0bb, 5, mov edx, strict dword 0x690348 ; VA=0068C0D8
c3_at 0xb0c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C0DD
c3_at 0xb0c2, 2, mov esi, dword [eax] ; VA=0068C0DF
c3_at 0xb0c4, 3, call dword [byte esi + 0x30] ; VA=0068C0E1
c3_at 0xb0c7, 5, mov ecx, strict dword 0x697064 ; VA=0068C0E4
c3_at 0xb0cc, 5, mov edx, strict dword 0x6903cc ; VA=0068C0E9
c3_at 0xb0d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C0EE
c3_at 0xb0d3, 2, mov esi, dword [eax] ; VA=0068C0F0
c3_at 0xb0d5, 3, call dword [byte esi + 0x30] ; VA=0068C0F2
c3_at 0xb0d8, 5, mov ecx, strict dword 0x6970fc ; VA=0068C0F5
c3_at 0xb0dd, 5, mov edx, strict dword 0x690454 ; VA=0068C0FA
c3_at 0xb0e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C0FF
c3_at 0xb0e4, 2, mov esi, dword [eax] ; VA=0068C101
c3_at 0xb0e6, 3, call dword [byte esi + 0x30] ; VA=0068C103
c3_at 0xb0e9, 5, mov ecx, strict dword 0x697194 ; VA=0068C106
c3_at 0xb0ee, 5, mov edx, strict dword 0x6904e4 ; VA=0068C10B
c3_at 0xb0f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C110
c3_at 0xb0f5, 2, mov esi, dword [eax] ; VA=0068C112
c3_at 0xb0f7, 3, call dword [byte esi + 0x30] ; VA=0068C114
c3_at 0xb0fa, 5, mov ecx, strict dword 0x697240 ; VA=0068C117
c3_at 0xb0ff, 5, mov edx, strict dword 0x69056c ; VA=0068C11C
c3_at 0xb104, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C121
c3_at 0xb106, 2, mov esi, dword [eax] ; VA=0068C123
c3_at 0xb108, 3, call dword [byte esi + 0x30] ; VA=0068C125
c3_at 0xb10b, 5, mov ecx, strict dword 0x6972e8 ; VA=0068C128
c3_at 0xb110, 5, mov edx, strict dword 0x6905fc ; VA=0068C12D
c3_at 0xb115, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C132
c3_at 0xb117, 2, mov esi, dword [eax] ; VA=0068C134
c3_at 0xb119, 3, call dword [byte esi + 0x30] ; VA=0068C136
c3_at 0xb11c, 5, mov ecx, strict dword 0x697330 ; VA=0068C139
c3_at 0xb121, 5, mov edx, strict dword 0x690688 ; VA=0068C13E
c3_at 0xb126, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C143
c3_at 0xb128, 2, mov esi, dword [eax] ; VA=0068C145
c3_at 0xb12a, 3, call dword [byte esi + 0x30] ; VA=0068C147
c3_at 0xb12d, 5, mov ecx, strict dword 0x69734c ; VA=0068C14A
c3_at 0xb132, 5, mov edx, strict dword 0x6906c0 ; VA=0068C14F
c3_at 0xb137, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C154
c3_at 0xb139, 2, mov esi, dword [eax] ; VA=0068C156
c3_at 0xb13b, 3, call dword [byte esi + 0x30] ; VA=0068C158
c3_at 0xb13e, 5, mov ecx, strict dword 0x697370 ; VA=0068C15B
c3_at 0xb143, 5, mov edx, strict dword 0x6906f8 ; VA=0068C160
c3_at 0xb148, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C165
c3_at 0xb14a, 2, mov esi, dword [eax] ; VA=0068C167
c3_at 0xb14c, 3, call dword [byte esi + 0x30] ; VA=0068C169
c3_at 0xb14f, 5, mov ecx, strict dword 0x697390 ; VA=0068C16C
c3_at 0xb154, 5, mov edx, strict dword 0x690734 ; VA=0068C171
c3_at 0xb159, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C176
c3_at 0xb15b, 2, mov esi, dword [eax] ; VA=0068C178
c3_at 0xb15d, 3, call dword [byte esi + 0x30] ; VA=0068C17A
c3_at 0xb160, 5, mov ecx, strict dword 0x6973b4 ; VA=0068C17D
c3_at 0xb165, 5, mov edx, strict dword 0x690764 ; VA=0068C182
c3_at 0xb16a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C187
c3_at 0xb16c, 2, mov esi, dword [eax] ; VA=0068C189
c3_at 0xb16e, 3, call dword [byte esi + 0x30] ; VA=0068C18B
c3_at 0xb171, 5, mov ecx, strict dword 0x6973d4 ; VA=0068C18E
c3_at 0xb176, 5, mov edx, strict dword 0x690798 ; VA=0068C193
c3_at 0xb17b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C198
c3_at 0xb17d, 2, mov esi, dword [eax] ; VA=0068C19A
c3_at 0xb17f, 3, call dword [byte esi + 0x30] ; VA=0068C19C
c3_at 0xb182, 5, mov ecx, strict dword 0x6973f8 ; VA=0068C19F
c3_at 0xb187, 5, mov edx, strict dword 0x6907f8 ; VA=0068C1A4
c3_at 0xb18c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C1A9
c3_at 0xb18e, 2, mov esi, dword [eax] ; VA=0068C1AB
c3_at 0xb190, 3, call dword [byte esi + 0x30] ; VA=0068C1AD
c3_at 0xb193, 5, mov ecx, strict dword 0x697428 ; VA=0068C1B0
c3_at 0xb198, 5, mov edx, strict dword 0x690864 ; VA=0068C1B5
c3_at 0xb19d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C1BA
c3_at 0xb19f, 2, mov esi, dword [eax] ; VA=0068C1BC
c3_at 0xb1a1, 3, call dword [byte esi + 0x30] ; VA=0068C1BE
c3_at 0xb1a4, 5, mov ecx, strict dword 0x697458 ; VA=0068C1C1
c3_at 0xb1a9, 5, mov edx, strict dword 0x6908cc ; VA=0068C1C6
c3_at 0xb1ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C1CB
c3_at 0xb1b0, 2, mov esi, dword [eax] ; VA=0068C1CD
c3_at 0xb1b2, 3, call dword [byte esi + 0x30] ; VA=0068C1CF
c3_at 0xb1b5, 5, mov ecx, strict dword 0x69748c ; VA=0068C1D2
c3_at 0xb1ba, 5, mov edx, strict dword 0x690934 ; VA=0068C1D7
c3_at 0xb1bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C1DC
c3_at 0xb1c1, 2, mov esi, dword [eax] ; VA=0068C1DE
c3_at 0xb1c3, 3, call dword [byte esi + 0x30] ; VA=0068C1E0
c3_at 0xb1c6, 5, mov ecx, strict dword 0x6974e0 ; VA=0068C1E3
c3_at 0xb1cb, 5, mov edx, strict dword 0x6909cc ; VA=0068C1E8
c3_at 0xb1d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C1ED
c3_at 0xb1d2, 2, mov esi, dword [eax] ; VA=0068C1EF
c3_at 0xb1d4, 3, call dword [byte esi + 0x30] ; VA=0068C1F1
c3_at 0xb1d7, 5, mov ecx, strict dword 0x69753c ; VA=0068C1F4
c3_at 0xb1dc, 5, mov edx, strict dword 0x690a5c ; VA=0068C1F9
c3_at 0xb1e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C1FE
c3_at 0xb1e3, 2, mov esi, dword [eax] ; VA=0068C200
c3_at 0xb1e5, 3, call dword [byte esi + 0x30] ; VA=0068C202
c3_at 0xb1e8, 5, mov ecx, strict dword 0x697660 ; VA=0068C205
c3_at 0xb1ed, 5, mov edx, strict dword 0x690b20 ; VA=0068C20A
c3_at 0xb1f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C20F
c3_at 0xb1f4, 2, mov esi, dword [eax] ; VA=0068C211
c3_at 0xb1f6, 3, call dword [byte esi + 0x30] ; VA=0068C213
c3_at 0xb1f9, 5, mov ecx, strict dword 0x6976a8 ; VA=0068C216
c3_at 0xb1fe, 5, mov edx, strict dword 0x690b88 ; VA=0068C21B
c3_at 0xb203, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C220
c3_at 0xb205, 2, mov esi, dword [eax] ; VA=0068C222
c3_at 0xb207, 3, call dword [byte esi + 0x30] ; VA=0068C224
c3_at 0xb20a, 5, mov ecx, strict dword 0x6976f8 ; VA=0068C227
c3_at 0xb20f, 5, mov edx, strict dword 0x690be0 ; VA=0068C22C
c3_at 0xb214, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C231
c3_at 0xb216, 2, mov esi, dword [eax] ; VA=0068C233
c3_at 0xb218, 3, call dword [byte esi + 0x30] ; VA=0068C235
c3_at 0xb21b, 5, mov ecx, strict dword 0x697788 ; VA=0068C238
c3_at 0xb220, 5, mov edx, strict dword 0x690c6c ; VA=0068C23D
c3_at 0xb225, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C242
c3_at 0xb227, 2, mov esi, dword [eax] ; VA=0068C244
c3_at 0xb229, 3, call dword [byte esi + 0x30] ; VA=0068C246
c3_at 0xb22c, 5, mov ecx, strict dword 0x697808 ; VA=0068C249
c3_at 0xb231, 5, mov edx, strict dword 0x690ce4 ; VA=0068C24E
c3_at 0xb236, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C253
c3_at 0xb238, 2, mov esi, dword [eax] ; VA=0068C255
c3_at 0xb23a, 3, call dword [byte esi + 0x30] ; VA=0068C257
c3_at 0xb23d, 5, mov ecx, strict dword 0x69787c ; VA=0068C25A
c3_at 0xb242, 5, mov edx, strict dword 0x690da4 ; VA=0068C25F
c3_at 0xb247, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C264
c3_at 0xb249, 2, mov esi, dword [eax] ; VA=0068C266
c3_at 0xb24b, 3, call dword [byte esi + 0x30] ; VA=0068C268
c3_at 0xb24e, 5, mov ecx, strict dword 0x6978e0 ; VA=0068C26B
c3_at 0xb253, 5, mov edx, strict dword 0x690e24 ; VA=0068C270
c3_at 0xb258, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C275
c3_at 0xb25a, 2, mov esi, dword [eax] ; VA=0068C277
c3_at 0xb25c, 3, call dword [byte esi + 0x30] ; VA=0068C279
c3_at 0xb25f, 5, mov ecx, strict dword 0x697914 ; VA=0068C27C
c3_at 0xb264, 5, mov edx, strict dword 0x690ebc ; VA=0068C281
c3_at 0xb269, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C286
c3_at 0xb26b, 2, mov esi, dword [eax] ; VA=0068C288
c3_at 0xb26d, 3, call dword [byte esi + 0x30] ; VA=0068C28A
c3_at 0xb270, 5, mov ecx, strict dword 0x697a14 ; VA=0068C28D
c3_at 0xb275, 5, mov edx, strict dword 0x690f6c ; VA=0068C292
c3_at 0xb27a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C297
c3_at 0xb27c, 2, mov esi, dword [eax] ; VA=0068C299
c3_at 0xb27e, 3, call dword [byte esi + 0x30] ; VA=0068C29B
c3_at 0xb281, 5, mov ecx, strict dword 0x697a40 ; VA=0068C29E
c3_at 0xb286, 5, mov edx, strict dword 0x690fec ; VA=0068C2A3
c3_at 0xb28b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C2A8
c3_at 0xb28d, 2, mov esi, dword [eax] ; VA=0068C2AA
c3_at 0xb28f, 3, call dword [byte esi + 0x30] ; VA=0068C2AC
c3_at 0xb292, 5, mov ecx, strict dword 0x697a78 ; VA=0068C2AF
c3_at 0xb297, 5, mov edx, strict dword 0x691078 ; VA=0068C2B4
c3_at 0xb29c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C2B9
c3_at 0xb29e, 2, mov esi, dword [eax] ; VA=0068C2BB
c3_at 0xb2a0, 3, call dword [byte esi + 0x30] ; VA=0068C2BD
c3_at 0xb2a3, 5, mov ecx, strict dword 0x697b6c ; VA=0068C2C0
c3_at 0xb2a8, 5, mov edx, strict dword 0x691130 ; VA=0068C2C5
c3_at 0xb2ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C2CA
c3_at 0xb2af, 2, mov esi, dword [eax] ; VA=0068C2CC
c3_at 0xb2b1, 3, call dword [byte esi + 0x30] ; VA=0068C2CE
c3_at 0xb2b4, 5, mov ecx, strict dword 0x697bc8 ; VA=0068C2D1
c3_at 0xb2b9, 5, mov edx, strict dword 0x6911e0 ; VA=0068C2D6
c3_at 0xb2be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C2DB
c3_at 0xb2c0, 2, mov esi, dword [eax] ; VA=0068C2DD
c3_at 0xb2c2, 3, call dword [byte esi + 0x30] ; VA=0068C2DF
c3_at 0xb2c5, 5, mov ecx, strict dword 0x697c34 ; VA=0068C2E2
c3_at 0xb2ca, 5, mov edx, strict dword 0x691268 ; VA=0068C2E7
c3_at 0xb2cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C2EC
c3_at 0xb2d1, 2, mov esi, dword [eax] ; VA=0068C2EE
c3_at 0xb2d3, 3, call dword [byte esi + 0x30] ; VA=0068C2F0
c3_at 0xb2d6, 5, mov ecx, strict dword 0x697ca0 ; VA=0068C2F3
c3_at 0xb2db, 5, mov edx, strict dword 0x6912f8 ; VA=0068C2F8
c3_at 0xb2e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C2FD
c3_at 0xb2e2, 2, mov esi, dword [eax] ; VA=0068C2FF
c3_at 0xb2e4, 3, call dword [byte esi + 0x30] ; VA=0068C301
c3_at 0xb2e7, 5, mov ecx, strict dword 0x697cf4 ; VA=0068C304
c3_at 0xb2ec, 5, mov edx, strict dword 0x6913ac ; VA=0068C309
c3_at 0xb2f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C30E
c3_at 0xb2f3, 2, mov esi, dword [eax] ; VA=0068C310
c3_at 0xb2f5, 3, call dword [byte esi + 0x30] ; VA=0068C312
c3_at 0xb2f8, 5, mov ecx, strict dword 0x697d6c ; VA=0068C315
c3_at 0xb2fd, 5, mov edx, strict dword 0x691460 ; VA=0068C31A
c3_at 0xb302, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C31F
c3_at 0xb304, 2, mov esi, dword [eax] ; VA=0068C321
c3_at 0xb306, 3, call dword [byte esi + 0x30] ; VA=0068C323
c3_at 0xb309, 5, mov ecx, strict dword 0x697e0c ; VA=0068C326
c3_at 0xb30e, 5, mov edx, strict dword 0x6914dc ; VA=0068C32B
c3_at 0xb313, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C330
c3_at 0xb315, 2, mov esi, dword [eax] ; VA=0068C332
c3_at 0xb317, 3, call dword [byte esi + 0x30] ; VA=0068C334
c3_at 0xb31a, 5, mov ecx, strict dword 0x697e88 ; VA=0068C337
c3_at 0xb31f, 5, mov edx, strict dword 0x69155c ; VA=0068C33C
c3_at 0xb324, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C341
c3_at 0xb326, 2, mov esi, dword [eax] ; VA=0068C343
c3_at 0xb328, 3, call dword [byte esi + 0x30] ; VA=0068C345
c3_at 0xb32b, 5, mov ecx, strict dword 0x697f0c ; VA=0068C348
c3_at 0xb330, 5, mov edx, strict dword 0x6915e8 ; VA=0068C34D
c3_at 0xb335, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C352
c3_at 0xb337, 2, mov esi, dword [eax] ; VA=0068C354
c3_at 0xb339, 3, call dword [byte esi + 0x30] ; VA=0068C356
c3_at 0xb33c, 5, mov ecx, strict dword 0x697fc4 ; VA=0068C359
c3_at 0xb341, 5, mov edx, strict dword 0x691678 ; VA=0068C35E
c3_at 0xb346, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C363
c3_at 0xb348, 2, mov esi, dword [eax] ; VA=0068C365
c3_at 0xb34a, 3, call dword [byte esi + 0x30] ; VA=0068C367
c3_at 0xb34d, 5, mov ecx, strict dword 0x698060 ; VA=0068C36A
c3_at 0xb352, 5, mov edx, strict dword 0x6916f8 ; VA=0068C36F
c3_at 0xb357, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C374
c3_at 0xb359, 2, mov esi, dword [eax] ; VA=0068C376
c3_at 0xb35b, 3, call dword [byte esi + 0x30] ; VA=0068C378
c3_at 0xb35e, 5, mov ecx, strict dword 0x697d50 ; VA=0068C37B
c3_at 0xb363, 5, mov edx, strict dword 0x691780 ; VA=0068C380
c3_at 0xb368, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C385
c3_at 0xb36a, 2, mov esi, dword [eax] ; VA=0068C387
c3_at 0xb36c, 3, call dword [byte esi + 0x30] ; VA=0068C389
c3_at 0xb36f, 5, mov ecx, strict dword 0x698134 ; VA=0068C38C
c3_at 0xb374, 5, mov edx, strict dword 0x6917bc ; VA=0068C391
c3_at 0xb379, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C396
c3_at 0xb37b, 2, mov esi, dword [eax] ; VA=0068C398
c3_at 0xb37d, 3, call dword [byte esi + 0x30] ; VA=0068C39A
c3_at 0xb380, 5, mov ecx, strict dword 0x698150 ; VA=0068C39D
c3_at 0xb385, 5, mov edx, strict dword 0x691804 ; VA=0068C3A2
c3_at 0xb38a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C3A7
c3_at 0xb38c, 2, mov esi, dword [eax] ; VA=0068C3A9
c3_at 0xb38e, 3, call dword [byte esi + 0x30] ; VA=0068C3AB
c3_at 0xb391, 5, mov ecx, strict dword 0x69816c ; VA=0068C3AE
c3_at 0xb396, 5, mov edx, strict dword 0x69183c ; VA=0068C3B3
c3_at 0xb39b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C3B8
c3_at 0xb39d, 2, mov esi, dword [eax] ; VA=0068C3BA
c3_at 0xb39f, 3, call dword [byte esi + 0x30] ; VA=0068C3BC
c3_at 0xb3a2, 5, mov ecx, strict dword 0x698188 ; VA=0068C3BF
c3_at 0xb3a7, 5, mov edx, strict dword 0x691880 ; VA=0068C3C4
c3_at 0xb3ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C3C9
c3_at 0xb3ae, 2, mov esi, dword [eax] ; VA=0068C3CB
c3_at 0xb3b0, 3, call dword [byte esi + 0x30] ; VA=0068C3CD
c3_at 0xb3b3, 5, mov ecx, strict dword 0x6981d0 ; VA=0068C3D0
c3_at 0xb3b8, 5, mov edx, strict dword 0x6918bc ; VA=0068C3D5
c3_at 0xb3bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C3DA
c3_at 0xb3bf, 2, mov esi, dword [eax] ; VA=0068C3DC
c3_at 0xb3c1, 3, call dword [byte esi + 0x30] ; VA=0068C3DE
c3_at 0xb3c4, 5, mov ecx, strict dword 0x698208 ; VA=0068C3E1
c3_at 0xb3c9, 5, mov edx, strict dword 0x691910 ; VA=0068C3E6
c3_at 0xb3ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C3EB
c3_at 0xb3d0, 2, mov esi, dword [eax] ; VA=0068C3ED
c3_at 0xb3d2, 3, call dword [byte esi + 0x30] ; VA=0068C3EF
c3_at 0xb3d5, 5, mov ecx, strict dword 0x698240 ; VA=0068C3F2
c3_at 0xb3da, 5, mov edx, strict dword 0x691964 ; VA=0068C3F7
c3_at 0xb3df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C3FC
c3_at 0xb3e1, 2, mov esi, dword [eax] ; VA=0068C3FE
c3_at 0xb3e3, 3, call dword [byte esi + 0x30] ; VA=0068C400
c3_at 0xb3e6, 5, mov ecx, strict dword 0x698278 ; VA=0068C403
c3_at 0xb3eb, 5, mov edx, strict dword 0x6919b8 ; VA=0068C408
c3_at 0xb3f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C40D
c3_at 0xb3f2, 2, mov esi, dword [eax] ; VA=0068C40F
c3_at 0xb3f4, 3, call dword [byte esi + 0x30] ; VA=0068C411
c3_at 0xb3f7, 5, mov ecx, strict dword 0x6982b0 ; VA=0068C414
c3_at 0xb3fc, 5, mov edx, strict dword 0x691a10 ; VA=0068C419
c3_at 0xb401, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C41E
c3_at 0xb403, 2, mov esi, dword [eax] ; VA=0068C420
c3_at 0xb405, 3, call dword [byte esi + 0x30] ; VA=0068C422
c3_at 0xb408, 5, mov ecx, strict dword 0x6982d0 ; VA=0068C425
c3_at 0xb40d, 5, mov edx, strict dword 0x691a50 ; VA=0068C42A
c3_at 0xb412, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C42F
c3_at 0xb414, 2, mov esi, dword [eax] ; VA=0068C431
c3_at 0xb416, 3, call dword [byte esi + 0x30] ; VA=0068C433
c3_at 0xb419, 5, mov ecx, strict dword 0x6982f0 ; VA=0068C436
c3_at 0xb41e, 5, mov edx, strict dword 0x691a90 ; VA=0068C43B
c3_at 0xb423, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C440
c3_at 0xb425, 2, mov esi, dword [eax] ; VA=0068C442
c3_at 0xb427, 3, call dword [byte esi + 0x30] ; VA=0068C444
c3_at 0xb42a, 5, mov ecx, strict dword 0x698328 ; VA=0068C447
c3_at 0xb42f, 5, mov edx, strict dword 0x691ad8 ; VA=0068C44C
c3_at 0xb434, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C451
c3_at 0xb436, 2, mov esi, dword [eax] ; VA=0068C453
c3_at 0xb438, 3, call dword [byte esi + 0x30] ; VA=0068C455
c3_at 0xb43b, 5, mov ecx, strict dword 0x69834c ; VA=0068C458
c3_at 0xb440, 5, mov edx, strict dword 0x691b20 ; VA=0068C45D
c3_at 0xb445, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C462
c3_at 0xb447, 2, mov esi, dword [eax] ; VA=0068C464
c3_at 0xb449, 3, call dword [byte esi + 0x30] ; VA=0068C466
c3_at 0xb44c, 5, mov ecx, strict dword 0x698370 ; VA=0068C469
c3_at 0xb451, 5, mov edx, strict dword 0x691b68 ; VA=0068C46E
c3_at 0xb456, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C473
c3_at 0xb458, 2, mov esi, dword [eax] ; VA=0068C475
c3_at 0xb45a, 3, call dword [byte esi + 0x30] ; VA=0068C477
c3_at 0xb45d, 5, mov ecx, strict dword 0x6983b4 ; VA=0068C47A
c3_at 0xb462, 5, mov edx, strict dword 0x691bc4 ; VA=0068C47F
c3_at 0xb467, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C484
c3_at 0xb469, 2, mov esi, dword [eax] ; VA=0068C486
c3_at 0xb46b, 3, call dword [byte esi + 0x30] ; VA=0068C488
c3_at 0xb46e, 5, mov ecx, strict dword 0x6983f8 ; VA=0068C48B
c3_at 0xb473, 5, mov edx, strict dword 0x691c10 ; VA=0068C490
c3_at 0xb478, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C495
c3_at 0xb47a, 2, mov esi, dword [eax] ; VA=0068C497
c3_at 0xb47c, 3, call dword [byte esi + 0x30] ; VA=0068C499
c3_at 0xb47f, 5, mov ecx, strict dword 0x698460 ; VA=0068C49C
c3_at 0xb484, 5, mov edx, strict dword 0x691c60 ; VA=0068C4A1
c3_at 0xb489, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C4A6
c3_at 0xb48b, 2, mov esi, dword [eax] ; VA=0068C4A8
c3_at 0xb48d, 3, call dword [byte esi + 0x30] ; VA=0068C4AA
c3_at 0xb490, 5, mov ecx, strict dword 0x698480 ; VA=0068C4AD
c3_at 0xb495, 5, mov edx, strict dword 0x691cb4 ; VA=0068C4B2
c3_at 0xb49a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C4B7
c3_at 0xb49c, 2, mov esi, dword [eax] ; VA=0068C4B9
c3_at 0xb49e, 3, call dword [byte esi + 0x30] ; VA=0068C4BB
c3_at 0xb4a1, 5, mov ecx, strict dword 0x6984a0 ; VA=0068C4BE
c3_at 0xb4a6, 5, mov edx, strict dword 0x691d10 ; VA=0068C4C3
c3_at 0xb4ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C4C8
c3_at 0xb4ad, 2, mov esi, dword [eax] ; VA=0068C4CA
c3_at 0xb4af, 3, call dword [byte esi + 0x30] ; VA=0068C4CC
c3_at 0xb4b2, 5, mov ecx, strict dword 0x6984c4 ; VA=0068C4CF
c3_at 0xb4b7, 5, mov edx, strict dword 0x691d68 ; VA=0068C4D4
c3_at 0xb4bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C4D9
c3_at 0xb4be, 2, mov esi, dword [eax] ; VA=0068C4DB
c3_at 0xb4c0, 3, call dword [byte esi + 0x30] ; VA=0068C4DD
c3_at 0xb4c3, 5, mov ecx, strict dword 0x6984e8 ; VA=0068C4E0
c3_at 0xb4c8, 5, mov edx, strict dword 0x691db8 ; VA=0068C4E5
c3_at 0xb4cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C4EA
c3_at 0xb4cf, 2, mov esi, dword [eax] ; VA=0068C4EC
c3_at 0xb4d1, 3, call dword [byte esi + 0x30] ; VA=0068C4EE
c3_at 0xb4d4, 5, mov ecx, strict dword 0x698530 ; VA=0068C4F1
c3_at 0xb4d9, 5, mov edx, strict dword 0x691e20 ; VA=0068C4F6
c3_at 0xb4de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C4FB
c3_at 0xb4e0, 2, mov esi, dword [eax] ; VA=0068C4FD
c3_at 0xb4e2, 3, call dword [byte esi + 0x30] ; VA=0068C4FF
c3_at 0xb4e5, 5, mov ecx, strict dword 0x698578 ; VA=0068C502
c3_at 0xb4ea, 5, mov edx, strict dword 0x691e88 ; VA=0068C507
c3_at 0xb4ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C50C
c3_at 0xb4f1, 2, mov esi, dword [eax] ; VA=0068C50E
c3_at 0xb4f3, 3, call dword [byte esi + 0x30] ; VA=0068C510
c3_at 0xb4f6, 5, mov ecx, strict dword 0x6985b4 ; VA=0068C513
c3_at 0xb4fb, 5, mov edx, strict dword 0x691efc ; VA=0068C518
c3_at 0xb500, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C51D
c3_at 0xb502, 2, mov esi, dword [eax] ; VA=0068C51F
c3_at 0xb504, 3, call dword [byte esi + 0x30] ; VA=0068C521
c3_at 0xb507, 5, mov ecx, strict dword 0x6985f0 ; VA=0068C524
c3_at 0xb50c, 5, mov edx, strict dword 0x691f70 ; VA=0068C529
c3_at 0xb511, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C52E
c3_at 0xb513, 2, mov esi, dword [eax] ; VA=0068C530
c3_at 0xb515, 3, call dword [byte esi + 0x30] ; VA=0068C532
c3_at 0xb518, 5, mov ecx, strict dword 0x69862c ; VA=0068C535
c3_at 0xb51d, 5, mov edx, strict dword 0x691fe4 ; VA=0068C53A
c3_at 0xb522, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C53F
c3_at 0xb524, 2, mov esi, dword [eax] ; VA=0068C541
c3_at 0xb526, 3, call dword [byte esi + 0x30] ; VA=0068C543
c3_at 0xb529, 5, mov ecx, strict dword 0x698668 ; VA=0068C546
c3_at 0xb52e, 5, mov edx, strict dword 0x692060 ; VA=0068C54B
c3_at 0xb533, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C550
c3_at 0xb535, 2, mov esi, dword [eax] ; VA=0068C552
c3_at 0xb537, 3, call dword [byte esi + 0x30] ; VA=0068C554
c3_at 0xb53a, 5, mov ecx, strict dword 0x698764 ; VA=0068C557
c3_at 0xb53f, 5, mov edx, strict dword 0x6920ac ; VA=0068C55C
c3_at 0xb544, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C561
c3_at 0xb546, 2, mov esi, dword [eax] ; VA=0068C563
c3_at 0xb548, 3, call dword [byte esi + 0x30] ; VA=0068C565
c3_at 0xb54b, 5, mov ecx, strict dword 0x6987b8 ; VA=0068C568
c3_at 0xb550, 5, mov edx, strict dword 0x692138 ; VA=0068C56D
c3_at 0xb555, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C572
c3_at 0xb557, 2, mov esi, dword [eax] ; VA=0068C574
c3_at 0xb559, 3, call dword [byte esi + 0x30] ; VA=0068C576
c3_at 0xb55c, 5, mov ecx, strict dword 0x69880c ; VA=0068C579
c3_at 0xb561, 5, mov edx, strict dword 0x6921c8 ; VA=0068C57E
c3_at 0xb566, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C583
c3_at 0xb568, 2, mov esi, dword [eax] ; VA=0068C585
c3_at 0xb56a, 3, call dword [byte esi + 0x30] ; VA=0068C587
c3_at 0xb56d, 5, mov ecx, strict dword 0x69884c ; VA=0068C58A
c3_at 0xb572, 5, mov edx, strict dword 0x692220 ; VA=0068C58F
c3_at 0xb577, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C594
c3_at 0xb579, 2, mov esi, dword [eax] ; VA=0068C596
c3_at 0xb57b, 3, call dword [byte esi + 0x30] ; VA=0068C598
c3_at 0xb57e, 5, mov ecx, strict dword 0x698894 ; VA=0068C59B
c3_at 0xb583, 5, mov edx, strict dword 0x692290 ; VA=0068C5A0
c3_at 0xb588, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C5A5
c3_at 0xb58a, 2, mov esi, dword [eax] ; VA=0068C5A7
c3_at 0xb58c, 3, call dword [byte esi + 0x30] ; VA=0068C5A9
c3_at 0xb58f, 5, mov ecx, strict dword 0x6988c8 ; VA=0068C5AC
c3_at 0xb594, 5, mov edx, strict dword 0x69230c ; VA=0068C5B1
c3_at 0xb599, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C5B6
c3_at 0xb59b, 2, mov esi, dword [eax] ; VA=0068C5B8
c3_at 0xb59d, 3, call dword [byte esi + 0x30] ; VA=0068C5BA
c3_at 0xb5a0, 5, mov ecx, strict dword 0x698908 ; VA=0068C5BD
c3_at 0xb5a5, 5, mov edx, strict dword 0x6923a4 ; VA=0068C5C2
c3_at 0xb5aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C5C7
c3_at 0xb5ac, 2, mov esi, dword [eax] ; VA=0068C5C9
c3_at 0xb5ae, 3, call dword [byte esi + 0x30] ; VA=0068C5CB
c3_at 0xb5b1, 5, mov ecx, strict dword 0x698924 ; VA=0068C5CE
c3_at 0xb5b6, 5, mov edx, strict dword 0x6923d4 ; VA=0068C5D3
c3_at 0xb5bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C5D8
c3_at 0xb5bd, 2, mov esi, dword [eax] ; VA=0068C5DA
c3_at 0xb5bf, 3, call dword [byte esi + 0x30] ; VA=0068C5DC
c3_at 0xb5c2, 5, mov ecx, strict dword 0x6989c4 ; VA=0068C5DF
c3_at 0xb5c7, 5, mov edx, strict dword 0x692418 ; VA=0068C5E4
c3_at 0xb5cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C5E9
c3_at 0xb5ce, 2, mov esi, dword [eax] ; VA=0068C5EB
c3_at 0xb5d0, 3, call dword [byte esi + 0x30] ; VA=0068C5ED
c3_at 0xb5d3, 5, mov ecx, strict dword 0x698b8c ; VA=0068C5F0
c3_at 0xb5d8, 5, mov edx, strict dword 0x692474 ; VA=0068C5F5
c3_at 0xb5dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C5FA
c3_at 0xb5df, 2, mov esi, dword [eax] ; VA=0068C5FC
c3_at 0xb5e1, 3, call dword [byte esi + 0x30] ; VA=0068C5FE
c3_at 0xb5e4, 5, mov ecx, strict dword 0x698de8 ; VA=0068C601
c3_at 0xb5e9, 5, mov edx, strict dword 0x6924d4 ; VA=0068C606
c3_at 0xb5ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C60B
c3_at 0xb5f0, 2, mov esi, dword [eax] ; VA=0068C60D
c3_at 0xb5f2, 3, call dword [byte esi + 0x30] ; VA=0068C60F
c3_at 0xb5f5, 5, mov ecx, strict dword 0x69929c ; VA=0068C612
c3_at 0xb5fa, 5, mov edx, strict dword 0x692528 ; VA=0068C617
c3_at 0xb5ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C61C
c3_at 0xb601, 2, mov esi, dword [eax] ; VA=0068C61E
c3_at 0xb603, 3, call dword [byte esi + 0x30] ; VA=0068C620
c3_at 0xb606, 5, mov ecx, strict dword 0x6992c8 ; VA=0068C623
c3_at 0xb60b, 5, mov edx, strict dword 0x692574 ; VA=0068C628
c3_at 0xb610, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C62D
c3_at 0xb612, 2, mov esi, dword [eax] ; VA=0068C62F
c3_at 0xb614, 3, call dword [byte esi + 0x30] ; VA=0068C631
c3_at 0xb617, 5, mov ecx, strict dword 0x699304 ; VA=0068C634
c3_at 0xb61c, 5, mov edx, strict dword 0x6925cc ; VA=0068C639
c3_at 0xb621, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C63E
c3_at 0xb623, 2, mov esi, dword [eax] ; VA=0068C640
c3_at 0xb625, 3, call dword [byte esi + 0x30] ; VA=0068C642
c3_at 0xb628, 5, mov ecx, strict dword 0x699328 ; VA=0068C645
c3_at 0xb62d, 5, mov edx, strict dword 0x69260c ; VA=0068C64A
c3_at 0xb632, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C64F
c3_at 0xb634, 2, mov esi, dword [eax] ; VA=0068C651
c3_at 0xb636, 3, call dword [byte esi + 0x30] ; VA=0068C653
c3_at 0xb639, 5, mov ecx, strict dword 0x699350 ; VA=0068C656
c3_at 0xb63e, 5, mov edx, strict dword 0x692658 ; VA=0068C65B
c3_at 0xb643, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C660
c3_at 0xb645, 2, mov esi, dword [eax] ; VA=0068C662
c3_at 0xb647, 3, call dword [byte esi + 0x30] ; VA=0068C664
c3_at 0xb64a, 5, mov ecx, strict dword 0x69937c ; VA=0068C667
c3_at 0xb64f, 5, mov edx, strict dword 0x692690 ; VA=0068C66C
c3_at 0xb654, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C671
c3_at 0xb656, 2, mov esi, dword [eax] ; VA=0068C673
c3_at 0xb658, 3, call dword [byte esi + 0x30] ; VA=0068C675
c3_at 0xb65b, 5, mov ecx, strict dword 0x6993a8 ; VA=0068C678
c3_at 0xb660, 5, mov edx, strict dword 0x6926d0 ; VA=0068C67D
c3_at 0xb665, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C682
c3_at 0xb667, 2, mov esi, dword [eax] ; VA=0068C684
c3_at 0xb669, 3, call dword [byte esi + 0x30] ; VA=0068C686
c3_at 0xb66c, 5, mov ecx, strict dword 0x69943c ; VA=0068C689
c3_at 0xb671, 5, mov edx, strict dword 0x692760 ; VA=0068C68E
c3_at 0xb676, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C693
c3_at 0xb678, 2, mov esi, dword [eax] ; VA=0068C695
c3_at 0xb67a, 3, call dword [byte esi + 0x30] ; VA=0068C697
c3_at 0xb67d, 5, mov ecx, strict dword 0x699538 ; VA=0068C69A
c3_at 0xb682, 5, mov edx, strict dword 0x6927bc ; VA=0068C69F
c3_at 0xb687, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C6A4
c3_at 0xb689, 2, mov esi, dword [eax] ; VA=0068C6A6
c3_at 0xb68b, 3, call dword [byte esi + 0x30] ; VA=0068C6A8
c3_at 0xb68e, 5, mov ecx, strict dword 0x699560 ; VA=0068C6AB
c3_at 0xb693, 5, mov edx, strict dword 0x6927f4 ; VA=0068C6B0
c3_at 0xb698, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C6B5
c3_at 0xb69a, 2, mov esi, dword [eax] ; VA=0068C6B7
c3_at 0xb69c, 3, call dword [byte esi + 0x30] ; VA=0068C6B9
c3_at 0xb69f, 5, mov ecx, strict dword 0x6995e8 ; VA=0068C6BC
c3_at 0xb6a4, 5, mov edx, strict dword 0x69284c ; VA=0068C6C1
c3_at 0xb6a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C6C6
c3_at 0xb6ab, 2, mov esi, dword [eax] ; VA=0068C6C8
c3_at 0xb6ad, 3, call dword [byte esi + 0x30] ; VA=0068C6CA
c3_at 0xb6b0, 5, mov ecx, strict dword 0x699618 ; VA=0068C6CD
c3_at 0xb6b5, 5, mov edx, strict dword 0x692888 ; VA=0068C6D2
c3_at 0xb6ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C6D7
c3_at 0xb6bc, 2, mov esi, dword [eax] ; VA=0068C6D9
c3_at 0xb6be, 3, call dword [byte esi + 0x30] ; VA=0068C6DB
c3_at 0xb6c1, 5, mov ecx, strict dword 0x699640 ; VA=0068C6DE
c3_at 0xb6c6, 5, mov edx, strict dword 0x6928cc ; VA=0068C6E3
c3_at 0xb6cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C6E8
c3_at 0xb6cd, 2, mov esi, dword [eax] ; VA=0068C6EA
c3_at 0xb6cf, 3, call dword [byte esi + 0x30] ; VA=0068C6EC
c3_at 0xb6d2, 5, mov ecx, strict dword 0x699670 ; VA=0068C6EF
c3_at 0xb6d7, 5, mov edx, strict dword 0x692908 ; VA=0068C6F4
c3_at 0xb6dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C6F9
c3_at 0xb6de, 2, mov esi, dword [eax] ; VA=0068C6FB
c3_at 0xb6e0, 3, call dword [byte esi + 0x30] ; VA=0068C6FD
c3_at 0xb6e3, 5, mov ecx, strict dword 0x699698 ; VA=0068C700
c3_at 0xb6e8, 5, mov edx, strict dword 0x69294c ; VA=0068C705
c3_at 0xb6ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C70A
c3_at 0xb6ef, 2, mov esi, dword [eax] ; VA=0068C70C
c3_at 0xb6f1, 3, call dword [byte esi + 0x30] ; VA=0068C70E
c3_at 0xb6f4, 5, mov ecx, strict dword 0x6996bc ; VA=0068C711
c3_at 0xb6f9, 5, mov edx, strict dword 0x69298c ; VA=0068C716
c3_at 0xb6fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C71B
c3_at 0xb700, 2, mov esi, dword [eax] ; VA=0068C71D
c3_at 0xb702, 3, call dword [byte esi + 0x30] ; VA=0068C71F
c3_at 0xb705, 5, mov ecx, strict dword 0x6996e4 ; VA=0068C722
c3_at 0xb70a, 5, mov edx, strict dword 0x6929d4 ; VA=0068C727
c3_at 0xb70f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C72C
c3_at 0xb711, 2, mov esi, dword [eax] ; VA=0068C72E
c3_at 0xb713, 3, call dword [byte esi + 0x30] ; VA=0068C730
c3_at 0xb716, 5, mov ecx, strict dword 0x699708 ; VA=0068C733
c3_at 0xb71b, 5, mov edx, strict dword 0x692a10 ; VA=0068C738
c3_at 0xb720, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C73D
c3_at 0xb722, 2, mov esi, dword [eax] ; VA=0068C73F
c3_at 0xb724, 3, call dword [byte esi + 0x30] ; VA=0068C741
c3_at 0xb727, 5, mov ecx, strict dword 0x699770 ; VA=0068C744
c3_at 0xb72c, 5, mov edx, strict dword 0x692a70 ; VA=0068C749
c3_at 0xb731, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C74E
c3_at 0xb733, 2, mov esi, dword [eax] ; VA=0068C750
c3_at 0xb735, 3, call dword [byte esi + 0x30] ; VA=0068C752
c3_at 0xb738, 5, mov ecx, strict dword 0x699794 ; VA=0068C755
c3_at 0xb73d, 5, mov edx, strict dword 0x692aac ; VA=0068C75A
c3_at 0xb742, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C75F
c3_at 0xb744, 2, mov esi, dword [eax] ; VA=0068C761
c3_at 0xb746, 3, call dword [byte esi + 0x30] ; VA=0068C763
c3_at 0xb749, 5, mov ecx, strict dword 0x6997bc ; VA=0068C766
c3_at 0xb74e, 5, mov edx, strict dword 0x692af0 ; VA=0068C76B
c3_at 0xb753, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C770
c3_at 0xb755, 2, mov esi, dword [eax] ; VA=0068C772
c3_at 0xb757, 3, call dword [byte esi + 0x30] ; VA=0068C774
c3_at 0xb75a, 5, mov ecx, strict dword 0x6997e0 ; VA=0068C777
c3_at 0xb75f, 5, mov edx, strict dword 0x692b30 ; VA=0068C77C
c3_at 0xb764, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C781
c3_at 0xb766, 2, mov esi, dword [eax] ; VA=0068C783
c3_at 0xb768, 3, call dword [byte esi + 0x30] ; VA=0068C785
c3_at 0xb76b, 5, mov ecx, strict dword 0x699808 ; VA=0068C788
c3_at 0xb770, 5, mov edx, strict dword 0x692b78 ; VA=0068C78D
c3_at 0xb775, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C792
c3_at 0xb777, 2, mov esi, dword [eax] ; VA=0068C794
c3_at 0xb779, 3, call dword [byte esi + 0x30] ; VA=0068C796
c3_at 0xb77c, 5, mov ecx, strict dword 0x699838 ; VA=0068C799
c3_at 0xb781, 5, mov edx, strict dword 0x692bb0 ; VA=0068C79E
c3_at 0xb786, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C7A3
c3_at 0xb788, 2, mov esi, dword [eax] ; VA=0068C7A5
c3_at 0xb78a, 3, call dword [byte esi + 0x30] ; VA=0068C7A7
c3_at 0xb78d, 5, mov ecx, strict dword 0x699860 ; VA=0068C7AA
c3_at 0xb792, 5, mov edx, strict dword 0x692bf0 ; VA=0068C7AF
c3_at 0xb797, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C7B4
c3_at 0xb799, 2, mov esi, dword [eax] ; VA=0068C7B6
c3_at 0xb79b, 3, call dword [byte esi + 0x30] ; VA=0068C7B8
c3_at 0xb79e, 5, mov ecx, strict dword 0x699890 ; VA=0068C7BB
c3_at 0xb7a3, 5, mov edx, strict dword 0x692c30 ; VA=0068C7C0
c3_at 0xb7a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C7C5
c3_at 0xb7aa, 2, mov esi, dword [eax] ; VA=0068C7C7
c3_at 0xb7ac, 3, call dword [byte esi + 0x30] ; VA=0068C7C9
c3_at 0xb7af, 5, mov ecx, strict dword 0x6998b8 ; VA=0068C7CC
c3_at 0xb7b4, 5, mov edx, strict dword 0x692c78 ; VA=0068C7D1
c3_at 0xb7b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C7D6
c3_at 0xb7bb, 2, mov esi, dword [eax] ; VA=0068C7D8
c3_at 0xb7bd, 3, call dword [byte esi + 0x30] ; VA=0068C7DA
c3_at 0xb7c0, 5, mov ecx, strict dword 0x6998e8 ; VA=0068C7DD
c3_at 0xb7c5, 5, mov edx, strict dword 0x692cb0 ; VA=0068C7E2
c3_at 0xb7ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C7E7
c3_at 0xb7cc, 2, mov esi, dword [eax] ; VA=0068C7E9
c3_at 0xb7ce, 3, call dword [byte esi + 0x30] ; VA=0068C7EB
c3_at 0xb7d1, 5, mov ecx, strict dword 0x699910 ; VA=0068C7EE
c3_at 0xb7d6, 5, mov edx, strict dword 0x692cf0 ; VA=0068C7F3
c3_at 0xb7db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C7F8
c3_at 0xb7dd, 2, mov esi, dword [eax] ; VA=0068C7FA
c3_at 0xb7df, 3, call dword [byte esi + 0x30] ; VA=0068C7FC
c3_at 0xb7e2, 5, mov ecx, strict dword 0x699978 ; VA=0068C7FF
c3_at 0xb7e7, 5, mov edx, strict dword 0x692d54 ; VA=0068C804
c3_at 0xb7ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C809
c3_at 0xb7ee, 2, mov esi, dword [eax] ; VA=0068C80B
c3_at 0xb7f0, 3, call dword [byte esi + 0x30] ; VA=0068C80D
c3_at 0xb7f3, 5, mov ecx, strict dword 0x69999c ; VA=0068C810
c3_at 0xb7f8, 5, mov edx, strict dword 0x692d94 ; VA=0068C815
c3_at 0xb7fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C81A
c3_at 0xb7ff, 2, mov esi, dword [eax] ; VA=0068C81C
c3_at 0xb801, 3, call dword [byte esi + 0x30] ; VA=0068C81E
c3_at 0xb804, 5, mov ecx, strict dword 0x6999c4 ; VA=0068C821
c3_at 0xb809, 5, mov edx, strict dword 0x692ddc ; VA=0068C826
c3_at 0xb80e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C82B
c3_at 0xb810, 2, mov esi, dword [eax] ; VA=0068C82D
c3_at 0xb812, 3, call dword [byte esi + 0x30] ; VA=0068C82F
c3_at 0xb815, 5, mov ecx, strict dword 0x6999f4 ; VA=0068C832
c3_at 0xb81a, 5, mov edx, strict dword 0x692e10 ; VA=0068C837
c3_at 0xb81f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C83C
c3_at 0xb821, 2, mov esi, dword [eax] ; VA=0068C83E
c3_at 0xb823, 3, call dword [byte esi + 0x30] ; VA=0068C840
c3_at 0xb826, 5, mov ecx, strict dword 0x699a1c ; VA=0068C843
c3_at 0xb82b, 5, mov edx, strict dword 0x692e4c ; VA=0068C848
c3_at 0xb830, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C84D
c3_at 0xb832, 2, mov esi, dword [eax] ; VA=0068C84F
c3_at 0xb834, 3, call dword [byte esi + 0x30] ; VA=0068C851
c3_at 0xb837, 5, mov ecx, strict dword 0x699a4c ; VA=0068C854
c3_at 0xb83c, 5, mov edx, strict dword 0x692e80 ; VA=0068C859
c3_at 0xb841, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C85E
c3_at 0xb843, 2, mov esi, dword [eax] ; VA=0068C860
c3_at 0xb845, 3, call dword [byte esi + 0x30] ; VA=0068C862
c3_at 0xb848, 5, mov ecx, strict dword 0x699a74 ; VA=0068C865
c3_at 0xb84d, 5, mov edx, strict dword 0x692ebc ; VA=0068C86A
c3_at 0xb852, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C86F
c3_at 0xb854, 2, mov esi, dword [eax] ; VA=0068C871
c3_at 0xb856, 3, call dword [byte esi + 0x30] ; VA=0068C873
c3_at 0xb859, 5, mov ecx, strict dword 0x699aa4 ; VA=0068C876
c3_at 0xb85e, 5, mov edx, strict dword 0x692ef0 ; VA=0068C87B
c3_at 0xb863, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C880
c3_at 0xb865, 2, mov esi, dword [eax] ; VA=0068C882
c3_at 0xb867, 3, call dword [byte esi + 0x30] ; VA=0068C884
c3_at 0xb86a, 5, mov ecx, strict dword 0x699acc ; VA=0068C887
c3_at 0xb86f, 5, mov edx, strict dword 0x692f2c ; VA=0068C88C
c3_at 0xb874, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C891
c3_at 0xb876, 2, mov esi, dword [eax] ; VA=0068C893
c3_at 0xb878, 3, call dword [byte esi + 0x30] ; VA=0068C895
c3_at 0xb87b, 5, mov ecx, strict dword 0x699b00 ; VA=0068C898
c3_at 0xb880, 5, mov edx, strict dword 0x692f68 ; VA=0068C89D
c3_at 0xb885, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C8A2
c3_at 0xb887, 2, mov esi, dword [eax] ; VA=0068C8A4
c3_at 0xb889, 3, call dword [byte esi + 0x30] ; VA=0068C8A6
c3_at 0xb88c, 5, mov ecx, strict dword 0x699b2c ; VA=0068C8A9
c3_at 0xb891, 5, mov edx, strict dword 0x692fac ; VA=0068C8AE
c3_at 0xb896, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C8B3
c3_at 0xb898, 2, mov esi, dword [eax] ; VA=0068C8B5
c3_at 0xb89a, 3, call dword [byte esi + 0x30] ; VA=0068C8B7
c3_at 0xb89d, 5, mov ecx, strict dword 0x699b60 ; VA=0068C8BA
c3_at 0xb8a2, 5, mov edx, strict dword 0x692fe8 ; VA=0068C8BF
c3_at 0xb8a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C8C4
c3_at 0xb8a9, 2, mov esi, dword [eax] ; VA=0068C8C6
c3_at 0xb8ab, 3, call dword [byte esi + 0x30] ; VA=0068C8C8
c3_at 0xb8ae, 5, mov ecx, strict dword 0x699b8c ; VA=0068C8CB
c3_at 0xb8b3, 5, mov edx, strict dword 0x69302c ; VA=0068C8D0
c3_at 0xb8b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C8D5
c3_at 0xb8ba, 2, mov esi, dword [eax] ; VA=0068C8D7
c3_at 0xb8bc, 3, call dword [byte esi + 0x30] ; VA=0068C8D9
c3_at 0xb8bf, 5, mov ecx, strict dword 0x699bb4 ; VA=0068C8DC
c3_at 0xb8c4, 5, mov edx, strict dword 0x693064 ; VA=0068C8E1
c3_at 0xb8c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C8E6
c3_at 0xb8cb, 2, mov esi, dword [eax] ; VA=0068C8E8
c3_at 0xb8cd, 3, call dword [byte esi + 0x30] ; VA=0068C8EA
c3_at 0xb8d0, 5, mov ecx, strict dword 0x699be0 ; VA=0068C8ED
c3_at 0xb8d5, 5, mov edx, strict dword 0x6930a4 ; VA=0068C8F2
c3_at 0xb8da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C8F7
c3_at 0xb8dc, 2, mov esi, dword [eax] ; VA=0068C8F9
c3_at 0xb8de, 3, call dword [byte esi + 0x30] ; VA=0068C8FB
c3_at 0xb8e1, 5, mov ecx, strict dword 0x699c08 ; VA=0068C8FE
c3_at 0xb8e6, 5, mov edx, strict dword 0x6930dc ; VA=0068C903
c3_at 0xb8eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C908
c3_at 0xb8ed, 2, mov esi, dword [eax] ; VA=0068C90A
c3_at 0xb8ef, 3, call dword [byte esi + 0x30] ; VA=0068C90C
c3_at 0xb8f2, 5, mov ecx, strict dword 0x699c34 ; VA=0068C90F
c3_at 0xb8f7, 5, mov edx, strict dword 0x69311c ; VA=0068C914
c3_at 0xb8fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C919
c3_at 0xb8fe, 2, mov esi, dword [eax] ; VA=0068C91B
c3_at 0xb900, 3, call dword [byte esi + 0x30] ; VA=0068C91D
c3_at 0xb903, 5, mov ecx, strict dword 0x699c58 ; VA=0068C920
c3_at 0xb908, 5, mov edx, strict dword 0x69315c ; VA=0068C925
c3_at 0xb90d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C92A
c3_at 0xb90f, 2, mov esi, dword [eax] ; VA=0068C92C
c3_at 0xb911, 3, call dword [byte esi + 0x30] ; VA=0068C92E
c3_at 0xb914, 5, mov ecx, strict dword 0x699c80 ; VA=0068C931
c3_at 0xb919, 5, mov edx, strict dword 0x6931a4 ; VA=0068C936
c3_at 0xb91e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C93B
c3_at 0xb920, 2, mov esi, dword [eax] ; VA=0068C93D
c3_at 0xb922, 3, call dword [byte esi + 0x30] ; VA=0068C93F
c3_at 0xb925, 5, mov ecx, strict dword 0x699ca4 ; VA=0068C942
c3_at 0xb92a, 5, mov edx, strict dword 0x6931e4 ; VA=0068C947
c3_at 0xb92f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C94C
c3_at 0xb931, 2, mov esi, dword [eax] ; VA=0068C94E
c3_at 0xb933, 3, call dword [byte esi + 0x30] ; VA=0068C950
c3_at 0xb936, 5, mov ecx, strict dword 0x699ccc ; VA=0068C953
c3_at 0xb93b, 5, mov edx, strict dword 0x69322c ; VA=0068C958
c3_at 0xb940, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C95D
c3_at 0xb942, 2, mov esi, dword [eax] ; VA=0068C95F
c3_at 0xb944, 3, call dword [byte esi + 0x30] ; VA=0068C961
c3_at 0xb947, 5, mov ecx, strict dword 0x699cec ; VA=0068C964
c3_at 0xb94c, 5, mov edx, strict dword 0x693270 ; VA=0068C969
c3_at 0xb951, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C96E
c3_at 0xb953, 2, mov esi, dword [eax] ; VA=0068C970
c3_at 0xb955, 3, call dword [byte esi + 0x30] ; VA=0068C972
c3_at 0xb958, 5, mov ecx, strict dword 0x699d60 ; VA=0068C975
c3_at 0xb95d, 5, mov edx, strict dword 0x6932b8 ; VA=0068C97A
c3_at 0xb962, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C97F
c3_at 0xb964, 2, mov esi, dword [eax] ; VA=0068C981
c3_at 0xb966, 3, call dword [byte esi + 0x30] ; VA=0068C983
c3_at 0xb969, 5, mov ecx, strict dword 0x699d98 ; VA=0068C986
c3_at 0xb96e, 5, mov edx, strict dword 0x693308 ; VA=0068C98B
c3_at 0xb973, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C990
c3_at 0xb975, 2, mov esi, dword [eax] ; VA=0068C992
c3_at 0xb977, 3, call dword [byte esi + 0x30] ; VA=0068C994
c3_at 0xb97a, 5, mov ecx, strict dword 0x699e18 ; VA=0068C997
c3_at 0xb97f, 5, mov edx, strict dword 0x69337c ; VA=0068C99C
c3_at 0xb984, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C9A1
c3_at 0xb986, 2, mov esi, dword [eax] ; VA=0068C9A3
c3_at 0xb988, 3, call dword [byte esi + 0x30] ; VA=0068C9A5
c3_at 0xb98b, 5, mov ecx, strict dword 0x699e7c ; VA=0068C9A8
c3_at 0xb990, 5, mov edx, strict dword 0x6933ec ; VA=0068C9AD
c3_at 0xb995, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C9B2
c3_at 0xb997, 2, mov esi, dword [eax] ; VA=0068C9B4
c3_at 0xb999, 3, call dword [byte esi + 0x30] ; VA=0068C9B6
c3_at 0xb99c, 5, mov ecx, strict dword 0x699ecc ; VA=0068C9B9
c3_at 0xb9a1, 5, mov edx, strict dword 0x693464 ; VA=0068C9BE
c3_at 0xb9a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C9C3
c3_at 0xb9a8, 2, mov esi, dword [eax] ; VA=0068C9C5
c3_at 0xb9aa, 3, call dword [byte esi + 0x30] ; VA=0068C9C7
c3_at 0xb9ad, 5, mov ecx, strict dword 0x699f90 ; VA=0068C9CA
c3_at 0xb9b2, 5, mov edx, strict dword 0x693510 ; VA=0068C9CF
c3_at 0xb9b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C9D4
c3_at 0xb9b9, 2, mov esi, dword [eax] ; VA=0068C9D6
c3_at 0xb9bb, 3, call dword [byte esi + 0x30] ; VA=0068C9D8
c3_at 0xb9be, 5, mov ecx, strict dword 0x699fb0 ; VA=0068C9DB
c3_at 0xb9c3, 5, mov edx, strict dword 0x69355c ; VA=0068C9E0
c3_at 0xb9c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C9E5
c3_at 0xb9ca, 2, mov esi, dword [eax] ; VA=0068C9E7
c3_at 0xb9cc, 3, call dword [byte esi + 0x30] ; VA=0068C9E9
c3_at 0xb9cf, 5, mov ecx, strict dword 0x699ff4 ; VA=0068C9EC
c3_at 0xb9d4, 5, mov edx, strict dword 0x6935c4 ; VA=0068C9F1
c3_at 0xb9d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068C9F6
c3_at 0xb9db, 2, mov esi, dword [eax] ; VA=0068C9F8
c3_at 0xb9dd, 3, call dword [byte esi + 0x30] ; VA=0068C9FA
c3_at 0xb9e0, 5, mov ecx, strict dword 0x69a014 ; VA=0068C9FD
c3_at 0xb9e5, 5, mov edx, strict dword 0x693610 ; VA=0068CA02
c3_at 0xb9ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA07
c3_at 0xb9ec, 2, mov esi, dword [eax] ; VA=0068CA09
c3_at 0xb9ee, 3, call dword [byte esi + 0x30] ; VA=0068CA0B
c3_at 0xb9f1, 5, mov ecx, strict dword 0x69a034 ; VA=0068CA0E
c3_at 0xb9f6, 5, mov edx, strict dword 0x693660 ; VA=0068CA13
c3_at 0xb9fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA18
c3_at 0xb9fd, 2, mov esi, dword [eax] ; VA=0068CA1A
c3_at 0xb9ff, 3, call dword [byte esi + 0x30] ; VA=0068CA1C
c3_at 0xba02, 5, mov ecx, strict dword 0x69a054 ; VA=0068CA1F
c3_at 0xba07, 5, mov edx, strict dword 0x6936ac ; VA=0068CA24
c3_at 0xba0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA29
c3_at 0xba0e, 2, mov esi, dword [eax] ; VA=0068CA2B
c3_at 0xba10, 3, call dword [byte esi + 0x30] ; VA=0068CA2D
c3_at 0xba13, 5, mov ecx, strict dword 0x69a074 ; VA=0068CA30
c3_at 0xba18, 5, mov edx, strict dword 0x6936fc ; VA=0068CA35
c3_at 0xba1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA3A
c3_at 0xba1f, 2, mov esi, dword [eax] ; VA=0068CA3C
c3_at 0xba21, 3, call dword [byte esi + 0x30] ; VA=0068CA3E
c3_at 0xba24, 5, mov ecx, strict dword 0x69a094 ; VA=0068CA41
c3_at 0xba29, 5, mov edx, strict dword 0x693748 ; VA=0068CA46
c3_at 0xba2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA4B
c3_at 0xba30, 2, mov esi, dword [eax] ; VA=0068CA4D
c3_at 0xba32, 3, call dword [byte esi + 0x30] ; VA=0068CA4F
c3_at 0xba35, 5, mov ecx, strict dword 0x69a0b4 ; VA=0068CA52
c3_at 0xba3a, 5, mov edx, strict dword 0x693798 ; VA=0068CA57
c3_at 0xba3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA5C
c3_at 0xba41, 2, mov esi, dword [eax] ; VA=0068CA5E
c3_at 0xba43, 3, call dword [byte esi + 0x30] ; VA=0068CA60
c3_at 0xba46, 5, mov ecx, strict dword 0x69a0e8 ; VA=0068CA63
c3_at 0xba4b, 5, mov edx, strict dword 0x6937e8 ; VA=0068CA68
c3_at 0xba50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA6D
c3_at 0xba52, 2, mov esi, dword [eax] ; VA=0068CA6F
c3_at 0xba54, 3, call dword [byte esi + 0x30] ; VA=0068CA71
c3_at 0xba57, 5, mov ecx, strict dword 0x69a144 ; VA=0068CA74
c3_at 0xba5c, 5, mov edx, strict dword 0x69383c ; VA=0068CA79
c3_at 0xba61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA7E
c3_at 0xba63, 2, mov esi, dword [eax] ; VA=0068CA80
c3_at 0xba65, 3, call dword [byte esi + 0x30] ; VA=0068CA82
c3_at 0xba68, 5, mov ecx, strict dword 0x69a178 ; VA=0068CA85
c3_at 0xba6d, 5, mov edx, strict dword 0x693888 ; VA=0068CA8A
c3_at 0xba72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CA8F
c3_at 0xba74, 2, mov esi, dword [eax] ; VA=0068CA91
c3_at 0xba76, 3, call dword [byte esi + 0x30] ; VA=0068CA93
c3_at 0xba79, 5, mov ecx, strict dword 0x69a1d4 ; VA=0068CA96
c3_at 0xba7e, 5, mov edx, strict dword 0x6938dc ; VA=0068CA9B
c3_at 0xba83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CAA0
c3_at 0xba85, 2, mov esi, dword [eax] ; VA=0068CAA2
c3_at 0xba87, 3, call dword [byte esi + 0x30] ; VA=0068CAA4
c3_at 0xba8a, 5, mov ecx, strict dword 0x69a208 ; VA=0068CAA7
c3_at 0xba8f, 5, mov edx, strict dword 0x69392c ; VA=0068CAAC
c3_at 0xba94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CAB1
c3_at 0xba96, 2, mov esi, dword [eax] ; VA=0068CAB3
c3_at 0xba98, 3, call dword [byte esi + 0x30] ; VA=0068CAB5
c3_at 0xba9b, 5, mov ecx, strict dword 0x69a264 ; VA=0068CAB8
c3_at 0xbaa0, 5, mov edx, strict dword 0x693980 ; VA=0068CABD
c3_at 0xbaa5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CAC2
c3_at 0xbaa7, 2, mov esi, dword [eax] ; VA=0068CAC4
c3_at 0xbaa9, 3, call dword [byte esi + 0x30] ; VA=0068CAC6
c3_at 0xbaac, 5, mov ecx, strict dword 0x69a298 ; VA=0068CAC9
c3_at 0xbab1, 5, mov edx, strict dword 0x6939cc ; VA=0068CACE
c3_at 0xbab6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CAD3
c3_at 0xbab8, 2, mov esi, dword [eax] ; VA=0068CAD5
c3_at 0xbaba, 3, call dword [byte esi + 0x30] ; VA=0068CAD7
c3_at 0xbabd, 5, mov ecx, strict dword 0x69a2f4 ; VA=0068CADA
c3_at 0xbac2, 5, mov edx, strict dword 0x693a20 ; VA=0068CADF
c3_at 0xbac7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CAE4
c3_at 0xbac9, 2, mov esi, dword [eax] ; VA=0068CAE6
c3_at 0xbacb, 3, call dword [byte esi + 0x30] ; VA=0068CAE8
c3_at 0xbace, 5, mov ecx, strict dword 0x69a2fc ; VA=0068CAEB
c3_at 0xbad3, 5, mov edx, strict dword 0x693a58 ; VA=0068CAF0
c3_at 0xbad8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CAF5
c3_at 0xbada, 2, mov esi, dword [eax] ; VA=0068CAF7
c3_at 0xbadc, 3, call dword [byte esi + 0x30] ; VA=0068CAF9
c3_at 0xbadf, 5, mov ecx, strict dword 0x69a348 ; VA=0068CAFC
c3_at 0xbae4, 5, mov edx, strict dword 0x693a94 ; VA=0068CB01
c3_at 0xbae9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB06
c3_at 0xbaeb, 2, mov esi, dword [eax] ; VA=0068CB08
c3_at 0xbaed, 3, call dword [byte esi + 0x30] ; VA=0068CB0A
c3_at 0xbaf0, 5, mov ecx, strict dword 0x69a370 ; VA=0068CB0D
c3_at 0xbaf5, 5, mov edx, strict dword 0x693ae4 ; VA=0068CB12
c3_at 0xbafa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB17
c3_at 0xbafc, 2, mov esi, dword [eax] ; VA=0068CB19
c3_at 0xbafe, 3, call dword [byte esi + 0x30] ; VA=0068CB1B
c3_at 0xbb01, 5, mov ecx, strict dword 0x69a394 ; VA=0068CB1E
c3_at 0xbb06, 5, mov edx, strict dword 0x693b38 ; VA=0068CB23
c3_at 0xbb0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB28
c3_at 0xbb0d, 2, mov esi, dword [eax] ; VA=0068CB2A
c3_at 0xbb0f, 3, call dword [byte esi + 0x30] ; VA=0068CB2C
c3_at 0xbb12, 5, mov ecx, strict dword 0x69a3c4 ; VA=0068CB2F
c3_at 0xbb17, 5, mov edx, strict dword 0x693b88 ; VA=0068CB34
c3_at 0xbb1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB39
c3_at 0xbb1e, 2, mov esi, dword [eax] ; VA=0068CB3B
c3_at 0xbb20, 3, call dword [byte esi + 0x30] ; VA=0068CB3D
c3_at 0xbb23, 5, mov ecx, strict dword 0x69a3e4 ; VA=0068CB40
c3_at 0xbb28, 5, mov edx, strict dword 0x693bdc ; VA=0068CB45
c3_at 0xbb2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB4A
c3_at 0xbb2f, 2, mov esi, dword [eax] ; VA=0068CB4C
c3_at 0xbb31, 3, call dword [byte esi + 0x30] ; VA=0068CB4E
c3_at 0xbb34, 5, mov ecx, strict dword 0x69a408 ; VA=0068CB51
c3_at 0xbb39, 5, mov edx, strict dword 0x693c34 ; VA=0068CB56
c3_at 0xbb3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB5B
c3_at 0xbb40, 2, mov esi, dword [eax] ; VA=0068CB5D
c3_at 0xbb42, 3, call dword [byte esi + 0x30] ; VA=0068CB5F
c3_at 0xbb45, 5, mov ecx, strict dword 0x69a428 ; VA=0068CB62
c3_at 0xbb4a, 5, mov edx, strict dword 0x693c88 ; VA=0068CB67
c3_at 0xbb4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB6C
c3_at 0xbb51, 2, mov esi, dword [eax] ; VA=0068CB6E
c3_at 0xbb53, 3, call dword [byte esi + 0x30] ; VA=0068CB70
c3_at 0xbb56, 5, mov ecx, strict dword 0x69a44c ; VA=0068CB73
c3_at 0xbb5b, 5, mov edx, strict dword 0x693cd4 ; VA=0068CB78
c3_at 0xbb60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB7D
c3_at 0xbb62, 2, mov esi, dword [eax] ; VA=0068CB7F
c3_at 0xbb64, 3, call dword [byte esi + 0x30] ; VA=0068CB81
c3_at 0xbb67, 5, mov ecx, strict dword 0x69a48c ; VA=0068CB84
c3_at 0xbb6c, 5, mov edx, strict dword 0x693d30 ; VA=0068CB89
c3_at 0xbb71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB8E
c3_at 0xbb73, 2, mov esi, dword [eax] ; VA=0068CB90
c3_at 0xbb75, 3, call dword [byte esi + 0x30] ; VA=0068CB92
c3_at 0xbb78, 5, mov ecx, strict dword 0x69a4d0 ; VA=0068CB95
c3_at 0xbb7d, 5, mov edx, strict dword 0x693d8c ; VA=0068CB9A
c3_at 0xbb82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CB9F
c3_at 0xbb84, 2, mov esi, dword [eax] ; VA=0068CBA1
c3_at 0xbb86, 3, call dword [byte esi + 0x30] ; VA=0068CBA3
c3_at 0xbb89, 5, mov ecx, strict dword 0x69a4f8 ; VA=0068CBA6
c3_at 0xbb8e, 5, mov edx, strict dword 0x693dec ; VA=0068CBAB
c3_at 0xbb93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CBB0
c3_at 0xbb95, 2, mov esi, dword [eax] ; VA=0068CBB2
c3_at 0xbb97, 3, call dword [byte esi + 0x30] ; VA=0068CBB4
c3_at 0xbb9a, 5, mov ecx, strict dword 0x69a520 ; VA=0068CBB7
c3_at 0xbb9f, 5, mov edx, strict dword 0x693e4c ; VA=0068CBBC
c3_at 0xbba4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CBC1
c3_at 0xbba6, 2, mov esi, dword [eax] ; VA=0068CBC3
c3_at 0xbba8, 3, call dword [byte esi + 0x30] ; VA=0068CBC5
c3_at 0xbbab, 5, mov ecx, strict dword 0x69a594 ; VA=0068CBC8
c3_at 0xbbb0, 5, mov edx, strict dword 0x693eb4 ; VA=0068CBCD
c3_at 0xbbb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CBD2
c3_at 0xbbb7, 2, mov esi, dword [eax] ; VA=0068CBD4
c3_at 0xbbb9, 3, call dword [byte esi + 0x30] ; VA=0068CBD6
c3_at 0xbbbc, 5, mov ecx, strict dword 0x69a5e4 ; VA=0068CBD9
c3_at 0xbbc1, 5, mov edx, strict dword 0x693f14 ; VA=0068CBDE
c3_at 0xbbc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CBE3
c3_at 0xbbc8, 2, mov esi, dword [eax] ; VA=0068CBE5
c3_at 0xbbca, 3, call dword [byte esi + 0x30] ; VA=0068CBE7
c3_at 0xbbcd, 5, mov ecx, strict dword 0x69a62c ; VA=0068CBEA
c3_at 0xbbd2, 5, mov edx, strict dword 0x693f7c ; VA=0068CBEF
c3_at 0xbbd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CBF4
c3_at 0xbbd9, 2, mov esi, dword [eax] ; VA=0068CBF6
c3_at 0xbbdb, 3, call dword [byte esi + 0x30] ; VA=0068CBF8
c3_at 0xbbde, 5, mov ecx, strict dword 0x69a63c ; VA=0068CBFB
c3_at 0xbbe3, 5, mov edx, strict dword 0x693fb0 ; VA=0068CC00
c3_at 0xbbe8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CC05
c3_at 0xbbea, 2, mov esi, dword [eax] ; VA=0068CC07
c3_at 0xbbec, 3, call dword [byte esi + 0x30] ; VA=0068CC09
c3_at 0xbbef, 5, mov ecx, strict dword 0x69a658 ; VA=0068CC0C
c3_at 0xbbf4, 5, mov edx, strict dword 0x693ff0 ; VA=0068CC11
c3_at 0xbbf9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CC16
c3_at 0xbbfb, 2, mov esi, dword [eax] ; VA=0068CC18
c3_at 0xbbfd, 3, call dword [byte esi + 0x30] ; VA=0068CC1A
c3_at 0xbc00, 5, mov ecx, strict dword 0x69a66c ; VA=0068CC1D
c3_at 0xbc05, 5, mov edx, strict dword 0x694028 ; VA=0068CC22
c3_at 0xbc0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CC27
c3_at 0xbc0c, 2, mov esi, dword [eax] ; VA=0068CC29
c3_at 0xbc0e, 3, call dword [byte esi + 0x30] ; VA=0068CC2B
c3_at 0xbc11, 5, mov ecx, strict dword 0x69a688 ; VA=0068CC2E
c3_at 0xbc16, 5, mov edx, strict dword 0x694068 ; VA=0068CC33
c3_at 0xbc1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CC38
c3_at 0xbc1d, 2, mov esi, dword [eax] ; VA=0068CC3A
c3_at 0xbc1f, 3, call dword [byte esi + 0x30] ; VA=0068CC3C
c3_at 0xbc22, 5, mov ecx, strict dword 0x69a6a4 ; VA=0068CC3F
c3_at 0xbc27, 5, mov edx, strict dword 0x6940a0 ; VA=0068CC44
c3_at 0xbc2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CC49
c3_at 0xbc2e, 2, mov esi, dword [eax] ; VA=0068CC4B
c3_at 0xbc30, 3, call dword [byte esi + 0x30] ; VA=0068CC4D
c3_at 0xbc33, 5, mov ecx, strict dword 0x69a6c0 ; VA=0068CC50
c3_at 0xbc38, 5, mov edx, strict dword 0x6940dc ; VA=0068CC55
c3_at 0xbc3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0068CC5A
c3_at 0xbc3f, 2, mov ebx, dword [eax] ; VA=0068CC5C
c3_at 0xbc41, 3, call dword [byte ebx + 0x30] ; VA=0068CC5E
c3_at 0xbc44, 2, mov al, strict byte 1 ; VA=0068CC61
c3_at 0xbc46, 1, pop esi ; VA=0068CC63
c3_at 0xbc47, 1, pop ebx ; VA=0068CC64
c3_at 0xbc48, 1, ret ; VA=0068CC65
opaque 0xbc49, 0x28c066, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[0], VA 0068CC68..0068CCAE
    dd -1, 61
    db ` function GetPlayerEnabled(const playername: String): Boolean`
    db 0
opaque 0xbc91, 0x28c0ae, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[1], VA 0068CCB0..0068CCFF
    dd -1, 70
    db `procedure SetPlayerEnabled(const playername: String; enabled: Boolean)`
    db 0
opaque 0xbce2, 0x28c0ff, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[2], VA 0068CD00..0068CD45
    dd -1, 60
    db ` function GetPlayerStatic(const playername: String): Boolean`
    db 0
opaque 0xbd28, 0x28c145, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[3], VA 0068CD48..0068CD95
    dd -1, 68
    db `procedure SetPlayerStatic(const playername: String; Static: Boolean)`
    db 0
opaque 0xbd78, 0x28c195, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[4], VA 0068CD98..0068CDFC
    dd -1, 91
    db `procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[5], VA 0068CDFC..0068CE53
    dd -1, 78
    db ` function GetPlayerValueByHandle(plhandle: Integer; const key: String): String`
    db 0
opaque 0xbe36, 0x28c253, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[6], VA 0068CE54..0068CEB6
    dd -1, 89
    db `procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value: Integer)`
    db 0
opaque 0xbe99, 0x28c2b6, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[7], VA 0068CEB8..0068CF13
    dd -1, 82
    db ` function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer`
    db 0
opaque 0xbef6, 0x28c313, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[8], VA 0068CF14..0068CF76
    dd -1, 89
    db `procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value: Float)`
    db 0
opaque 0xbf59, 0x28c376, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[9], VA 0068CF78..0068CFD3
    dd -1, 82
    db ` function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float`
    db 0
opaque 0xbfb6, 0x28c3d3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[10], VA 0068CFD4..0068D030
    dd -1, 83
    db ` function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[11], VA 0068D030..0068D093
    dd -1, 90
    db `procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value: Boolean)`
    db 0
opaque 0xc076, 0x28c493, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[12], VA 0068D094..0068D0F8
    dd -1, 91
    db `procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[13], VA 0068D0F8..0068D14F
    dd -1, 78
    db ` function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String`
    db 0
opaque 0xc132, 0x28c54f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[14], VA 0068D150..0068D1AB
    dd -1, 82
    db ` function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xc18e, 0x28c5ab, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[15], VA 0068D1AC..0068D20E
    dd -1, 89
    db `procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer)`
    db 0
opaque 0xc1f1, 0x28c60e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[16], VA 0068D210..0068D26B
    dd -1, 82
    db ` function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float`
    db 0
opaque 0xc24e, 0x28c66b, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[17], VA 0068D26C..0068D2CE
    dd -1, 89
    db `procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Float)`
    db 0
opaque 0xc2b1, 0x28c6ce, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[18], VA 0068D2D0..0068D32C
    dd -1, 83
    db ` function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[19], VA 0068D32C..0068D38F
    dd -1, 90
    db `procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean)`
    db 0
opaque 0xc372, 0x28c78f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[20], VA 0068D390..0068D3E5
    dd -1, 76
    db `procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String)`
    db 0
opaque 0xc3c8, 0x28c7e5, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[21], VA 0068D3E8..0068D431
    dd -1, 64
    db ` function GetPlayerControlMode(const playername: String): String`
    db 0
opaque 0xc414, 0x28c831, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[22], VA 0068D434..0068D490
    dd -1, 83
    db `procedure SetPlayerControlMode(const playername: String; const controlmode: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[23], VA 0068D490..0068D4DA
    dd -1, 65
    db ` function GetPlayerControlModeByHandle(plhandle: Integer): String`
    db 0
opaque 0xc4bd, 0x28c8da, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[24], VA 0068D4DC..0068D539
    dd -1, 84
    db `procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)`
    db 0
opaque 0xc51c, 0x28c939, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[25], VA 0068D53C..0068D58A
    dd -1, 69
    db ` function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer`
    db 0
opaque 0xc56d, 0x28c98a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[26], VA 0068D58C..0068D5E7
    dd -1, 82
    db `procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer)`
    db 0
opaque 0xc5ca, 0x28c9e7, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[27], VA 0068D5E8..0068D64C
    dd -1, 91
    db `procedure PlayerGameObjectsSwitchToState(const playername: String; const statename: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[28], VA 0068D64C..0068D6D1
    dd -1, 124
    db `procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const basename: String; const statename: String)`
    db 0
opaque 0xc6b4, 0x28cad1, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[29], VA 0068D6D4..0068D725
    dd -1, 72
    db ` function GetPlayerCountOfGameObjects(const playername: String): Integer`
    db 0
opaque 0xc708, 0x28cb25, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[30], VA 0068D728..0068D7D9
    dd -1, 168
    db ` function CreatePlayerGameObject(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): String`
    db 0
opaque 0xc7bc, 0x28cbd9, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[31], VA 0068D7DC..0068D821
    dd -1, 60
    db ` function GetPlayerNameByIndex(playerindex: Integer): String`
    db 0
opaque 0xc804, 0x28cc21, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[32], VA 0068D824..0068D87E
    dd -1, 81
    db `procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String)`
    db 0
opaque 0xc861, 0x28cc7e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[33], VA 0068D880..0068D8C8
    dd -1, 63
    db ` function GetPlayerHandleByIndex(playerindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[34], VA 0068D8C8..0068D914
    dd -1, 67
    db ` function GetPlayerControlModeByIndex(playerindex: Integer): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[35], VA 0068D914..0068D943
    dd -1, 38
    db ` function GetCountOfPlayers(): Integer`
    db 0
opaque 0xc926, 0x28cd43, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[36], VA 0068D944..0068D994
    dd -1, 71
    db ` function GetPlayerNameByControlMode(const controlmode: String): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[37], VA 0068D994..0068D9C9
    dd -1, 44
    db ` function GetPlayerNameInterfaceIO(): String`
    db 0
opaque 0xc9ac, 0x28cdc9, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[38], VA 0068D9CC..0068DA04
    dd -1, 47
    db ` function GetPlayerHandleInterfaceIO(): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[39], VA 0068DA04..0068DA3B
    dd -1, 46
    db ` function GetPlayerIndexInterfaceIO(): Integer`
    db 0
opaque 0xca1e, 0x28ce3b, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[40], VA 0068DA3C..0068DA82
    dd -1, 61
    db `procedure SetPlayerHandleInterfaceIO(const plhandle: Integer)`
    db 0
opaque 0xca65, 0x28ce82, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[41], VA 0068DA84..0068DADD
    dd -1, 80
    db ` function CreatePlayer(const playername, racename, controlmode: String): Integer`
    db 0
opaque 0xcac0, 0x28cedd, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[42], VA 0068DAE0..0068DB3E
    dd -1, 85
    db ` function CreatePlayerFirst(const playername, racename, controlmode: String): Integer`
    db 0
opaque 0xcb21, 0x28cf3e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[43], VA 0068DB40..0068DBB5
    dd -1, 108
    db ` function CreatePlayerInsert(const playername, racename, controlmode: String; const index: Integer): Integer`
    db 0
opaque 0xcb98, 0x28cfb5, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[44], VA 0068DBB8..0068DBFD
    dd -1, 60
    db `procedure ExchangePlayerIndex(const index1, index2: Integer)`
    db 0
opaque 0xcbe0, 0x28cffd, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[45], VA 0068DC00..0068DCE6
    dd -1, 221
    db ` function CreatePlayerGameObject2(const playername: String; const racename: String; const basename: String; const meshname: String; const materialname: String; positionx: Float; positiony: Float; positionz: Float): String`
    db 0
opaque 0xccc9, 0x28d0e6, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[46], VA 0068DCE8..0068DD09
    dd -1, 24
    db `procedure ClearPlayers()`
    db 0
opaque 0xccec, 0x28d109, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[47], VA 0068DD0C..0068DD6F
    dd -1, 90
    db ` function GetIsEnemyPlayers(const playername1: String; const playername2: String): Boolean`
    db 0
opaque 0xcd52, 0x28d16f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[48], VA 0068DD70..0068DDD4
    dd -1, 91
    db ` function GetIsFriendPlayers(const playername1: String; const playername2: String): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[49], VA 0068DDD4..0068DE3A
    dd -1, 93
    db ` function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean`
    db 0
opaque 0xce1d, 0x28d23a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[50], VA 0068DE3C..0068DEA1
    dd -1, 92
    db ` function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean`
    db 0
opaque 0xce84, 0x28d2a1, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[51], VA 0068DEA4..0068DF5C
    dd -1, 175
    db ` function CreatePlayerGameObjectHandle(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[52], VA 0068DF5C..0068E01F
    dd -1, 186
    db ` function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer`
    db 0
opaque 0xd002, 0x28d41f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[53], VA 0068E020..0068E051
    dd -1, 40
    db ` function GetCurrentPlayerName(): String`
    db 0
opaque 0xd034, 0x28d451, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[54], VA 0068E054..0068E0A6
    dd -1, 73
    db ` function GetPlayerCountOfEnemyPlayers(const playername: String): Integer`
    db 0
opaque 0xd089, 0x28d4a6, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[55], VA 0068E0A8..0068E0FF
    dd -1, 78
    db ` function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer`
    db 0
opaque 0xd0e2, 0x28d4ff, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[56], VA 0068E100..0068E15E
    dd -1, 85
    db ` function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String`
    db 0
opaque 0xd141, 0x28d55e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[57], VA 0068E160..0068E1BE
    dd -1, 85
    db ` function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xd1a1, 0x28d5be, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[58], VA 0068E1C0..0068E218
    dd -1, 79
    db ` function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[59], VA 0068E218..0068E277
    dd -1, 86
    db ` function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xd25a, 0x28d677, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[60], VA 0068E278..0068E2C3
    dd -1, 66
    db ` function GetPlayerHandleByName(const playername: String): Integer`
    db 0
opaque 0xd2a6, 0x28d6c3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[61], VA 0068E2C4..0068E318
    dd -1, 75
    db `procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[62], VA 0068E318..0068E365
    dd -1, 68
    db ` function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer`
    db 0
opaque 0xd348, 0x28d765, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[63], VA 0068E368..0068E3CF
    dd -1, 94
    db `procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer)`
    db 0
opaque 0xd3b2, 0x28d7cf, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[64], VA 0068E3D0..0068E416
    dd -1, 61
    db `procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer)`
    db 0
opaque 0xd3f9, 0x28d816, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[65], VA 0068E418..0068E45E
    dd -1, 61
    db `procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer)`
    db 0
opaque 0xd441, 0x28d85e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[66], VA 0068E460..0068E4A3
    dd -1, 58
    db `procedure ClearPlayerStretchBrushGroups(plhandle: Integer)`
    db 0
opaque 0xd486, 0x28d8a3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[67], VA 0068E4A4..0068E4E1
    dd -1, 52
    db `procedure ApplyPlayerStretchBrush(plhandle: Integer)`
    db 0
opaque 0xd4c4, 0x28d8e1, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[68], VA 0068E4E4..0068E520
    dd -1, 51
    db `procedure ApplyGroupStretchBrush(grhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[69], VA 0068E520..0068E574
    dd -1, 75
    db `procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[70], VA 0068E574..0068E5B4
    dd -1, 55
    db `procedure PlayerStretchBrushRayTrace(plhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[71], VA 0068E5B4..0068E61A
    dd -1, 93
    db ` function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xd5fd, 0x28da1a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[72], VA 0068E61C..0068E669
    dd -1, 68
    db ` function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean`
    db 0
opaque 0xd64c, 0x28da69, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[73], VA 0068E66C..0068E6BB
    dd -1, 70
    db ` function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer`
    db 0
opaque 0xd69e, 0x28dabb, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[74], VA 0068E6BC..0068E709
    dd -1, 68
    db ` function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer`
    db 0
opaque 0xd6ec, 0x28db09, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[75], VA 0068E70C..0068E759
    dd -1, 68
    db ` function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer`
    db 0
opaque 0xd73c, 0x28db59, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[76], VA 0068E75C..0068E7AE
    dd -1, 73
    db ` function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float`
    db 0
opaque 0xd791, 0x28dbae, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[77], VA 0068E7B0..0068E806
    dd -1, 77
    db ` function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float`
    db 0
opaque 0xd7e9, 0x28dc06, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[78], VA 0068E808..0068E85E
    dd -1, 77
    db ` function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float`
    db 0
opaque 0xd841, 0x28dc5e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[79], VA 0068E860..0068E8B1
    dd -1, 72
    db ` function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean`
    db 0
opaque 0xd894, 0x28dcb1, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[80], VA 0068E8B4..0068E907
    dd -1, 74
    db `procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer)`
    db 0
opaque 0xd8ea, 0x28dd07, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[81], VA 0068E908..0068E961
    dd -1, 80
    db `procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float)`
    db 0
opaque 0xd944, 0x28dd61, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[82], VA 0068E964..0068E9C6
    dd -1, 89
    db `procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z: Float)`
    db 0
opaque 0xd9a9, 0x28ddc6, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[83], VA 0068E9C8..0068EA1F
    dd -1, 78
    db `procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean)`
    db 0
opaque 0xda02, 0x28de1f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[84], VA 0068EA20..0068EA76
    dd -1, 77
    db `procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean)`
    db 0
opaque 0xda59, 0x28de76, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[85], VA 0068EA78..0068EAC8
    dd -1, 71
    db ` function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[86], VA 0068EAC8..0068EB66
    dd -1, 149
    db ` function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xdb49, 0x28df66, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[87], VA 0068EB68..0068EC05
    dd -1, 148
    db ` function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xdbe8, 0x28e005, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[88], VA 0068EC08..0068ECA3
    dd -1, 146
    db ` function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xdc86, 0x28e0a3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[89], VA 0068ECA4..0068ED3E
    dd -1, 145
    db ` function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xdd21, 0x28e13e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[90], VA 0068ED40..0068EDE1
    dd -1, 152
    db ` function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xddc4, 0x28e1e1, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[91], VA 0068EDE4..0068EE84
    dd -1, 151
    db ` function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[92], VA 0068EE84..0068EF24
    dd -1, 151
    db ` function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[93], VA 0068EF24..0068EFC3
    dd -1, 150
    db ` function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xdfa6, 0x28e3c3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[94], VA 0068EFC4..0068F058
    dd -1, 139
    db ` function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[95], VA 0068F058..0068F0ED
    dd -1, 140
    db ` function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean`
    db 0
opaque 0xe0d0, 0x28e4ed, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[96], VA 0068F0F0..0068F157
    dd -1, 94
    db ` function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float): Boolean`
    db 0
opaque 0xe13a, 0x28e557, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[97], VA 0068F158..0068F1A6
    dd -1, 69
    db ` function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean`
    db 0
opaque 0xe189, 0x28e5a6, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[98], VA 0068F1A8..0068F22E
    dd -1, 125
    db ` function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy: Float; tox: Float; toy: Float): Boolean`
    db 0
opaque 0xe211, 0x28e62e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[99], VA 0068F230..0068F2BA
    dd -1, 129
    db `procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float; dirx: Float; diry: Float; changepos: Boolean)`
    db 0
opaque 0xe29d, 0x28e6ba, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[100], VA 0068F2BC..0068F306
    dd -1, 65
    db `procedure SetPlayersStretchBrushesMinDistance(mindistance: Float)`
    db 0
opaque 0xe2e9, 0x28e706, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[101], VA 0068F308..0068F34C
    dd -1, 59
    db `procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[102], VA 0068F34C..0068F399
    dd -1, 68
    db ` function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer`
    db 0
opaque 0xe37c, 0x28e799, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[103], VA 0068F39C..0068F3EA
    dd -1, 69
    db ` function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer`
    db 0
opaque 0xe3cd, 0x28e7ea, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[104], VA 0068F3EC..0068F435
    dd -1, 64
    db ` function GetPlayerCubeRandomValue(playerhandle: Integer): Float`
    db 0
opaque 0xe418, 0x28e835, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[105], VA 0068F438..0068F48C
    dd -1, 75
    db ` function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[106], VA 0068F48C..0068F4CF
    dd -1, 58
    db ` function GetPlayerNameByHandle(plhandle: Integer): String`
    db 0
opaque 0xe4b2, 0x28e8cf, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[107], VA 0068F4D0..0068F515
    dd -1, 60
    db ` function GetPlayerIndexByHandle(plhandle: Integer): Integer`
    db 0
opaque 0xe4f8, 0x28e915, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[108], VA 0068F518..0068F574
    dd -1, 83
    db `procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[109], VA 0068F574..0068F5D4
    dd -1, 87
    db `procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[110], VA 0068F5D4..0068F643
    dd -1, 102
    db `procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)`
    db 0
opaque 0xe626, 0x28ea43, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[111], VA 0068F644..0068F6BE
    dd -1, 113
    db `procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean)`
    db 0
opaque 0xe6a1, 0x28eabe, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[112], VA 0068F6C0..0068F749
    dd -1, 128
    db `procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean)`
    db 0
opaque 0xe72c, 0x28eb49, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[113], VA 0068F74C..0068F7D5
    dd -1, 128
    db ` function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float`
    db 0
opaque 0xe7b8, 0x28ebd5, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[114], VA 0068F7D8..0068F876
    dd -1, 149
    db ` function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer`
    db 0
opaque 0xe859, 0x28ec76, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[115], VA 0068F878..0068F91B
    dd -1, 154
    db ` function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer`
    db 0
opaque 0xe8fe, 0x28ed1b, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[116], VA 0068F91C..0068F993
    dd -1, 110
    db ` function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String; enemyarmy: Boolean): Integer`
    db 0
opaque 0xe976, 0x28ed93, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[117], VA 0068F994..0068F9F9
    dd -1, 92
    db ` function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): String`
    db 0
opaque 0xe9dc, 0x28edf9, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[118], VA 0068F9FC..0068FA5D
    dd -1, 88
    db ` function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer`
    db 0
opaque 0xea40, 0x28ee5d, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[119], VA 0068FA60..0068FAD9
    dd -1, 112
    db ` function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer`
    db 0
opaque 0xeabc, 0x28eed9, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[120], VA 0068FADC..0068FB67
    dd -1, 130
    db ` function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer`
    db 0
opaque 0xeb4a, 0x28ef67, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[121], VA 0068FB68..0068FBEC
    dd -1, 123
    db `procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[122], VA 0068FBEC..0068FCA9
    dd -1, 180
    db `procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)`
    db 0
opaque 0xec8c, 0x28f0a9, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[123], VA 0068FCAC..0068FD68
    dd -1, 179
    db `procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[124], VA 0068FD68..0068FDF5
    dd -1, 132
    db `procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posy: Float)`
    db 0
opaque 0xedd8, 0x28f1f5, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[125], VA 0068FDF8..0068FE67
    dd -1, 102
    db ` function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float`
    db 0
opaque 0xee4a, 0x28f267, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[126], VA 0068FE68..0068FED8
    dd -1, 103
    db ` function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[127], VA 0068FED8..0068FF66
    dd -1, 133
    db `procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float)`
    db 0
opaque 0xef49, 0x28f366, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[128], VA 0068FF68..0068FFEC
    dd -1, 123
    db ` function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): String`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[129], VA 0068FFEC..0069007D
    dd -1, 136
    db `procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; const value: String)`
    db 0
opaque 0xf060, 0x28f47d, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[130], VA 00690080..00690108
    dd -1, 127
    db ` function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[131], VA 00690108..00690197
    dd -1, 134
    db `procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Integer)`
    db 0
opaque 0xf17a, 0x28f597, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[132], VA 00690198..00690220
    dd -1, 127
    db ` function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Float`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[133], VA 00690220..006902AF
    dd -1, 134
    db `procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Float)`
    db 0
opaque 0xf292, 0x28f6af, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[134], VA 006902B0..00690340
    dd -1, 135
    db `procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: String)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[135], VA 00690340..006903C3
    dd -1, 122
    db ` function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): String`
    db 0
opaque 0xf3a6, 0x28f7c3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[136], VA 006903C4..0069044B
    dd -1, 126
    db ` function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer`
    db 0
opaque 0xf42e, 0x28f84b, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[137], VA 0069044C..006904DA
    dd -1, 133
    db `procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer)`
    db 0
opaque 0xf4bd, 0x28f8da, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[138], VA 006904DC..00690563
    dd -1, 126
    db ` function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Float`
    db 0
opaque 0xf546, 0x28f963, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[139], VA 00690564..006905F2
    dd -1, 133
    db `procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Float)`
    db 0
opaque 0xf5d5, 0x28f9f2, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[140], VA 006905F4..0069067F
    dd -1, 130
    db ` function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean`
    db 0
opaque 0xf662, 0x28fa7f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[141], VA 00690680..006906B6
    dd -1, 45
    db ` function GetPlayerCurrentPlHandle(): Integer`
    db 0
opaque 0xf699, 0x28fab6, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[142], VA 006906B8..006906ED
    dd -1, 44
    db ` function GetPlayersInitialArmyDist(): Float`
    db 0
opaque 0xf6d0, 0x28faed, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[143], VA 006906F0..0069072A
    dd -1, 49
    db `procedure SetPlayersInitialArmyDist(value: Float)`
    db 0
opaque 0xf70d, 0x28fb2a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[144], VA 0069072C..0069075A
    dd -1, 37
    db ` function GetPlayersDistKoef(): Float`
    db 0
opaque 0xf73d, 0x28fb5a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[145], VA 0069075C..0069078F
    dd -1, 42
    db `procedure SetPlayersDistKoef(value: Float)`
    db 0
opaque 0xf772, 0x28fb8f, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[146], VA 00690790..006907F0
    dd -1, 87
    db ` function GetPlayerGrHandle(const playername: String; const groupname: String): Integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[147], VA 006907F0..0069085B
    dd -1, 98
    db ` function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: String): Integer`
    db 0
opaque 0xf83e, 0x28fc5b, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[148], VA 0069085C..006908C1
    dd -1, 92
    db `procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean)`
    db 0
opaque 0xf8a4, 0x28fcc1, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[149], VA 006908C4..0069092A
    dd -1, 93
    db ` function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean`
    db 0
opaque 0xf90d, 0x28fd2a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[150], VA 0069092C..006909C2
    dd -1, 141
    db ` function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float`
    db 0
opaque 0xf9a5, 0x28fdc2, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[151], VA 006909C4..00690A54
    dd -1, 135
    db `procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[152], VA 00690A54..00690B16
    dd -1, 185
    db `procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)`
    db 0
opaque 0xfaf9, 0x28ff16, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[153], VA 00690B18..00690B7E
    dd -1, 93
    db `procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)`
    db 0
opaque 0xfb61, 0x28ff7e, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[154], VA 00690B80..00690BD8
    dd -1, 79
    db ` function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[155], VA 00690BD8..00690C61
    dd -1, 128
    db ` function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: integer): integer`
    db 0
opaque 0xfc44, 0x290061, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[156], VA 00690C64..00690CD9
    dd -1, 108
    db `procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: string)`
    db 0
opaque 0xfcbc, 0x2900d9, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[157], VA 00690CDC..00690D99
    dd -1, 180
    db `procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)`
    db 0
opaque 0xfd7c, 0x290199, 0x3
; Script API declaration C3ScriptWorld.RegisterPlayers[158], VA 00690D9C..00690E1A
    dd -1, 117
    db ` function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float`
    db 0
opaque 0xfdfd, 0x29021a, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[159], VA 00690E1C..00690EB3
    dd -1, 142
    db ` function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer`
    db 0
opaque 0xfe96, 0x2902b3, 0x1
; Script API declaration C3ScriptWorld.RegisterPlayers[160], VA 00690EB4..00690F64
    dd -1, 167
    db `procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)`
    db 0
; Script API declaration C3ScriptWorld.RegisterPlayers[161], VA 00690F64..00690FE2
    dd -1, 117
    db ` function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean`
    db 0
opaque 0xffc5, 0x2903e2, 0x2
; Script API declaration C3ScriptWorld.RegisterPlayers[162], VA 00690FE4..0069101D
    dd -1, 128
    db ` function GetPlayerArmyFrontCenterDistToEnemyArmy`
