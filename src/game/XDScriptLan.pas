unit XDScriptLan;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, OSWSerializer, XDMScript, XProject, XRecordManager, XRecordPackage, XLanCommands;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $67E420

function DScriptIsLanGame: Boolean; stdcall; // @addr $684010
function DScriptIsLanReady: Boolean; stdcall; // @addr $684024
procedure DScriptLanDoReady; stdcall; // @addr $684054
procedure DScriptLanDoReadyDone; stdcall; // @addr $684068
procedure DScriptLanDoReadyForce; stdcall; // @addr $68407C
procedure DScriptLanDoStart; stdcall; // @addr $684090
function DScriptGetLanMode: Integer; stdcall; // @addr $6840A4
function DScriptGetLanGameState: Integer; stdcall; // @addr $6840B4
procedure DScriptSetLanGameState(val: Integer); stdcall; // @addr $6840C8
procedure DScriptLanKillClient(aip: Integer); stdcall; // @addr $6840E4
function DScriptGetRecordManagerGameMode: Integer; stdcall; // @addr $684100
procedure DScriptLanSetMyNick(const anick: AnsiString); stdcall; // @addr $684114
procedure DScriptLanSetMyEmail(const aemail: AnsiString); stdcall; // @addr $684130
procedure DScriptLanSetMyCDKey(const akey: AnsiString); stdcall; // @addr $684150
procedure DScriptLanSetMyCountry(const acountry: AnsiString); stdcall; // @addr $684170
procedure DScriptLanSetMyPassword(const apassword: AnsiString); stdcall; // @addr $684190
procedure DScriptLanSetMyProfInfo(const ainfo: AnsiString); stdcall; // @addr $6841B0
procedure DScriptLanPublicServerLogin; stdcall; // @addr $6844EC
procedure DScriptLanPublicServerRegister; stdcall; // @addr $684500
procedure DScriptLanPublicServerEnter(const ahost: AnsiString; aport: Integer); stdcall; // @addr $684434
procedure DScriptLanPublicServerLeave; stdcall; // @addr $684464
procedure DScriptLanPublicServerCloseSession; stdcall; // @addr $684478
procedure DScriptLanPublicServerWrongCloseSession; stdcall; // @addr $68448C
procedure DScriptLanPublicServerUserExist(const semail: AnsiString); stdcall; // @addr $6844A0
procedure DScriptLanPublicServerForgotPassword(const semail: AnsiString); stdcall; // @addr $6844BC
function DScriptIsLanPublicServerMode: Boolean; stdcall; // @addr $6844D8
procedure DScriptLanPublicServerClientsToParser(iparser: Integer); stdcall; // @addr $684514
procedure DScriptLanPublicServerSessionsToParser(iparser: Integer); stdcall; // @addr $6845E8
procedure DScriptLanPublicServerSendMessage(idprivate: Integer; const smsg: AnsiString); stdcall; // @addr $6846BC
procedure DScriptLanPublicServerSendSessionMessage(idprivate: Integer; const smsg: AnsiString); stdcall; // @addr $6846DC
procedure DScriptLanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer); stdcall; // @addr $6846FC
procedure DScriptLanPublicServerUpdateClientInfo(idclient: Integer); stdcall; // @addr $684730
procedure DScriptLanPublicServerUpdateMySessionInfo; stdcall; // @addr $68474C
procedure DScriptLanPublicServerUpdateTopUsers(acount: Integer); stdcall; // @addr $684760
procedure DScriptLanPublicServerUpdateInfo; stdcall; // @addr $68477C
function DScriptLanPublicServerGetRegIDFrom: Integer; stdcall; // @addr $684790
function DScriptLanPublicServerGetRegIDTo: Integer; stdcall; // @addr $6847A4
function DScriptLanPublicServerGetRegMessage: AnsiString; stdcall; // @addr $6847B8 @ida "void __stdcall $name(char **a_Result);"
function DScriptLanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer; stdcall; // @addr $6847D8
function DScriptLanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer; stdcall; // @addr $684870
function DScriptLanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean; stdcall; // @addr $6848E8
function DScriptLanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean; stdcall; // @addr $684980
function DScriptLanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean; stdcall; // @addr $6849F8
function DScriptLanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall; // @addr $684A9C
function DScriptLanPublicServerGetClientNickByIndex(aclientindex: Integer): AnsiString; stdcall; // @addr $684AB8 @ida "void __stdcall $name(char **a_Result, int a_aclientindex);"
function DScriptLanPublicServerGetClientNickByClientID(aclientid: Integer): AnsiString; stdcall; // @addr $684B38 @ida "void __stdcall $name(char **a_Result, int a_aclientid);"
function DScriptLanPublicServerGetClientCountryByIndex(aclientindex: Integer): AnsiString; stdcall; // @addr $684B54 @ida "void __stdcall $name(char **a_Result, int a_aclientindex);"
function DScriptLanPublicServerGetClientCountryByClientID(aclientid: Integer): AnsiString; stdcall; // @addr $684BD4 @ida "void __stdcall $name(char **a_Result, int a_aclientid);"
function DScriptLanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer; stdcall; // @addr $684BF0
function DScriptLanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer; stdcall; // @addr $684C6C
function DScriptLanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer; stdcall; // @addr $684CE8
procedure DScriptLanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: Boolean); stdcall; // @addr $684D00
procedure DScriptLanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: Boolean); stdcall; // @addr $684DA8
function DScriptLanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer; stdcall; // @addr $684DD0
function DScriptLanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer; stdcall; // @addr $684E4C
function DScriptLanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer; stdcall; // @addr $684E64
function DScriptLanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer; stdcall; // @addr $684EE0
function DScriptLanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): AnsiString; stdcall; // @addr $684EF8 @ida "void __stdcall $name(char **a_Result, int a_aclientindex);"
function DScriptLanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): AnsiString; stdcall; // @addr $684F7C @ida "void __stdcall $name(char **a_Result, int a_aclientid);"
function DScriptLanPublicServerGetClientInfoByIndex(aclientindex: Integer): AnsiString; stdcall; // @addr $684F98 @ida "void __stdcall $name(char **a_Result, int a_aclientindex);"
function DScriptLanPublicServerGetClientInfoByClientID(aclientid: Integer): AnsiString; stdcall; // @addr $685018 @ida "void __stdcall $name(char **a_Result, int a_aclientid);"
function DScriptLanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer; stdcall; // @addr $685034
function DScriptLanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer; stdcall; // @addr $6850C4
function DScriptLanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean; stdcall; // @addr $6850DC
function DScriptLanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall; // @addr $685180
function DScriptLanPublicServerGetClientsCount: Integer; stdcall; // @addr $685240
function DScriptLanPublicServerGetSessionsCount: Integer; stdcall; // @addr $68526C
function DScriptLanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer; stdcall; // @addr $685298
function DScriptLanPublicServerGetClientIndexByClientNick(const anick: AnsiString): Integer; stdcall; // @addr $6852D0
function DScriptLanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer; stdcall; // @addr $685308
function DScriptLanPublicServerProfScore: Integer; stdcall; // @addr $68519C
function DScriptLanPublicServerProfCountry: AnsiString; stdcall; // @addr $6851B0 @ida "void __stdcall $name(char **a_Result);"
function DScriptLanPublicServerProfGamesPlayed: Integer; stdcall; // @addr $6851D0
function DScriptLanPublicServerProfGamesWin: Integer; stdcall; // @addr $6851E4
function DScriptLanPublicServerProfLastGameTime: AnsiString; stdcall; // @addr $6851F8 @ida "void __stdcall $name(char **a_Result);"
function DScriptLanPublicServerProfInfo: AnsiString; stdcall; // @addr $685220 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptLanTerminateGame; stdcall; // @addr $685354
procedure DScriptLanShutdown; stdcall; // @addr $685368
procedure DScriptLanSrvSetMapFile(const amap: AnsiString); stdcall; // @addr $68425C
procedure DScriptLanSrvSetMoney(const amoney: Integer); stdcall; // @addr $684278
procedure DScriptLanSrvSetFogOfWarMode(const amode: Boolean); stdcall; // @addr $684294
procedure DScriptLanSrvSetBattleFieldMode(const amode: Byte); stdcall; // @addr $6842B0
procedure DScriptLanSrvSetClientScore(aclientid: Integer; ascore: Integer); stdcall; // @addr $6842CC
procedure DScriptLanClSetMyTeam(const ateam: Integer); stdcall; // @addr $6842EC
procedure DScriptLanClSetMyScore(const ascore: Integer); stdcall; // @addr $684308
procedure DScriptLanRefreshServersList; stdcall; // @addr $6841D0
procedure DScriptLanGetServersListToParser(aparserhandle: Integer); stdcall; // @addr $6841E4
procedure DScriptLanCreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers: Integer); stdcall; // @addr $684324
procedure DScriptLanRecreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers, asessionid: Integer); stdcall; // @addr $684398
procedure DScriptLanJoinGame(const agamepsw: AnsiString; const ahost: AnsiString; bspec: Boolean); stdcall; // @addr $684410
procedure DScriptLanLockServer; stdcall; // @addr $685340
function DScriptLanMyInfoHost: AnsiString; stdcall; // @addr $68537C @ida "void __stdcall $name(char **a_Result);"
function DScriptLanMyInfoIP: Integer; stdcall; // @addr $68538C
function DScriptLanMyInfoID: Integer; stdcall; // @addr $6853A0
function DScriptLanMyInfoSpec: Boolean; stdcall; // @addr $6853B4
function DScriptLanMyInfoName: AnsiString; stdcall; // @addr $6853E4 @ida "void __stdcall $name(char **a_Result);"
function DScriptLanMyInfoPlayer: AnsiString; stdcall; // @addr $685404 @ida "void __stdcall $name(char **a_Result);"
function DScriptLanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean; stdcall; // @addr $685428
function DScriptLanIpToString(aip: Integer): AnsiString; stdcall; // @addr $6854B8 @ida "void __stdcall $name(char **a_Result, int a_aip);"
function DScriptLanIpToInt(const aip: AnsiString): Integer; stdcall; // @addr $6854CC
function DScriptLanGetClientsCount: Integer; stdcall; // @addr $6854DC
function DScriptLanGetClientIDByIndex(aindex: Integer): Integer; stdcall; // @addr $685504
function DScriptLanGetClientHostByIndex(aindex: Integer): AnsiString; stdcall; // @addr $685554 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptLanGetClientNameByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6855B4 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptLanGetClientSpecByIndex(aindex: Integer): Boolean; stdcall; // @addr $685614
function DScriptLanGetClientIndexByID(aid: Integer): Integer; stdcall; // @addr $685664
function DScriptLanGetClientPlayerNameByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6856AC @ida "void __stdcall $name(char **a_Result, int a_aindex);"
procedure DScriptLanSetClientPlayerNameByIndex(aindex: Integer; const aname: AnsiString); stdcall; // @addr $68570C
procedure DScriptLanSendParser(const aid: Integer; const aparserhandle: Integer); stdcall; // @addr $685760
function DScriptLanSelectParser: Integer; stdcall; // @addr $685794
function DScriptLanGetParserID: Integer; stdcall; // @addr $6857B8
function DScriptGetRecordEnabled: Boolean; stdcall; // @addr $6857C8
procedure DScriptSetRecordEnabled(const val: Boolean); stdcall; // @addr $6857DC
function DScriptGetRecordInitializeEnabled: Boolean; stdcall; // @addr $6857F8
procedure DScriptSetRecordInitializeEnabled(const val: Boolean); stdcall; // @addr $68580C
function DScriptGetRecordGroupEnabled: Boolean; stdcall; // @addr $685828
procedure DScriptSetRecordGroupEnabled(const val: Boolean); stdcall; // @addr $68583C
procedure DScriptRecordSynchBegin; stdcall; // @addr $685858
procedure DScriptRecordSynchBeginByHandle(handle: Integer); stdcall; // @addr $685874
procedure DScriptRecordSynchBeginGUI; stdcall; // @addr $6858FC
procedure DScriptRecordSynchBeginMAP; stdcall; // @addr $685924
procedure DScriptRecordSynchEnd; stdcall; // @addr $685948
procedure DScriptRecordSynchState(const name: AnsiString); stdcall; // @addr $68595C
procedure DScriptRecordSynchStackIntByIndex(index: Integer); stdcall; // @addr $68599C
procedure DScriptRecordSynchStackIntByIndexTestChanges(index: Integer); stdcall; // @addr $6859B8
procedure DScriptRecordSynchStackFloatByIndex(index: Integer); stdcall; // @addr $6859D4
procedure DScriptRecordSynchStackFloatByIndexTestChanges(index: Integer); stdcall; // @addr $6859F0
procedure DScriptRecordSynchStackStringByIndex(index: Integer); stdcall; // @addr $685A0C
procedure DScriptRecordSynchStackStringByIndexTestChanges(index: Integer); stdcall; // @addr $685A28
procedure DScriptRecordSynchStackIntByName(const name: AnsiString); stdcall; // @addr $685A44
procedure DScriptRecordSynchStackIntByNameTestChanges(const name: AnsiString); stdcall; // @addr $685A78
procedure DScriptRecordSynchStackFloatByName(const name: AnsiString); stdcall; // @addr $685AAC
procedure DScriptRecordSynchStackFloatByNameTestChanges(const name: AnsiString); stdcall; // @addr $685AE0
procedure DScriptRecordSynchStackStringByName(const name: AnsiString); stdcall; // @addr $685B14
procedure DScriptRecordSynchStackStringByNameTestChanges(const name: AnsiString); stdcall; // @addr $685B48
procedure DScriptRecordSynchIntRegister(const index: Integer); stdcall; // @addr $685B7C
procedure DScriptRecordSynchFloatRegister(const index: Integer); stdcall; // @addr $685B98
procedure DScriptRecordSynchStringRegister(const index: Integer); stdcall; // @addr $685BB4
function DScriptLanGetSendDataThreadCount: Integer; stdcall; // @addr $685BD0
procedure DScriptLanSetSendDataThreadDeltaPriority(const deltapriority: Integer); stdcall; // @addr $685BE8
function DScriptLanGetSendDataThreadEnabled: Boolean; stdcall; // @addr $685C08
procedure DScriptLanSetSendDataThreadEnabled(const threadsenabled: Boolean); stdcall; // @addr $685C1C
function DScriptRecordCustomBegin(const state: AnsiString): Boolean; stdcall; // @addr $685C38
function DScriptRecordCustomBeginTagObject(const taghnd: Integer; const state: AnsiString): Boolean; stdcall; // @addr $685C6C
function DScriptRecordCustomBeginStateMachine(const smhnd: Integer; const state: AnsiString): Boolean; stdcall; // @addr $685D34
function DScriptRecordCustomBeginGUI(const state: AnsiString): Boolean; stdcall; // @addr $685D74
function DScriptRecordCustomBeginMap(const state: AnsiString): Boolean; stdcall; // @addr $685DC0
procedure DScriptRecordCustomEnd; stdcall; // @addr $685E00
function DScriptRecordCustomWriteBeginBitFields: Boolean; stdcall; // @addr $685E14
function DScriptRecordCustomWriteBit(const value: Boolean): Boolean; stdcall; // @addr $685E44
function DScriptRecordCustomWriteEndBitFields: Boolean; stdcall; // @addr $685E7C
function DScriptRecordCustomWriteString(const value: AnsiString): Boolean; stdcall; // @addr $685EAC
function DScriptRecordCustomWriteShortString(const value: AnsiString): Boolean; stdcall; // @addr $685EE4
function DScriptRecordCustomWriteInteger(const value: Integer): Boolean; stdcall; // @addr $685F1C
function DScriptRecordCustomWriteInt24(const value: Integer): Boolean; stdcall; // @addr $685F54
function DScriptRecordCustomWriteSmallInt(const value: SmallInt): Boolean; stdcall; // @addr $685F8C
function DScriptRecordCustomWriteWord(const value: Word): Boolean; stdcall; // @addr $685FC8
function DScriptRecordCustomWriteByte(const value: Byte): Boolean; stdcall; // @addr $686004
function DScriptRecordCustomWriteBoolean(const value: Boolean): Boolean; stdcall; // @addr $68603C
function DScriptRecordCustomWriteFloat(const value: Single): Boolean; stdcall; // @addr $686074
function DScriptRecordCustomWritePackedFloat(const value, minfloat, maxfloat: Single): Boolean; stdcall; // @addr $6860AC
function DScriptRecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall; // @addr $6860EC
function DScriptRecordCustomBeginReadBitFields: Boolean; stdcall; // @addr $686128
function DScriptRecordCustomReadBit: Boolean; stdcall; // @addr $686158
function DScriptRecordCustomEndReadBitFields: Boolean; stdcall; // @addr $686188
function DScriptRecordCustomReadString: AnsiString; stdcall; // @addr $6861B8 @ida "void __stdcall $name(char **a_Result);"
function DScriptRecordCustomReadShortString: AnsiString; stdcall; // @addr $6861FC @ida "void __stdcall $name(char **a_Result);"
function DScriptRecordCustomReadInteger: Integer; stdcall; // @addr $686240
function DScriptRecordCustomReadInt24: Integer; stdcall; // @addr $686270
function DScriptRecordCustomReadSmallInt: SmallInt; stdcall; // @addr $6862A0
function DScriptRecordCustomReadWord: Word; stdcall; // @addr $6862D0
function DScriptRecordCustomReadByte: Byte; stdcall; // @addr $686300
function DScriptRecordCustomReadBoolean: Boolean; stdcall; // @addr $686330
function DScriptRecordCustomReadFloat: Single; stdcall; // @addr $686360
function DScriptRecordCustomReadPackedFloat(const minfloat, maxfloat: Single): Single; stdcall; // @addr $68639C
function DScriptRecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall; // @addr $6863E4
function DScriptRecordCustomGetReadPackageSize: Integer; stdcall; // @addr $686420
function DScriptRecordCustomGetWritePackageSize: Integer; stdcall; // @addr $686450
procedure DScriptLanSetNoDelayOption(opt: Boolean); stdcall; // @addr $686480
function DScriptLanGetNoDelayOption: Boolean; stdcall; // @addr $68649C
procedure DScriptLanSetCustErrHandler(val: Boolean); stdcall; // @addr $6864B0
function DScriptLanGetCustErrHandler: Boolean; stdcall; // @addr $6864CC
function DScriptLanGetCustErrEvent: Integer; stdcall; // @addr $6864E0
procedure DScriptLanSetCustErrCode(val: Integer); stdcall; // @addr $6864F4
function DScriptLanGetCustErrCode: Integer; stdcall; // @addr $686510
procedure DScriptLanSetOptimizedPackage(val: Integer); stdcall; // @addr $686524
function DScriptLanGetOptimizedPackage: Integer; stdcall; // @addr $686540
procedure DScriptLanSetOptimizedPackageDef(val: Integer); stdcall; // @addr $686554
function DScriptLanGetOptimizedPackageDef: Integer; stdcall; // @addr $686568
procedure DScriptLanSetOptimizedMinMaxFloat(min, max: Single); stdcall; // @addr $686570
procedure DScriptLanGetOptimizedMinMaxFloat(var min, max: Single); stdcall; // @addr $6865A0
procedure DScriptLanSetOptimizedMinMaxFloatDef(min, max: Single); stdcall; // @addr $6865D4
procedure DScriptLanGetOptimizedMinMaxFloatDef(var min, max: Single); stdcall; // @addr $6865F0
function DScriptRecordPackagesCount: Integer; stdcall; // @addr $686610
function DScriptRecordPackagesCursor: Integer; stdcall; // @addr $686628
function DScriptRecordPackagesSize(cursor: Integer): Integer; stdcall; // @addr $68663C
function DScriptRecordPackagesTotalSize: Integer; stdcall; // @addr $68667C
function DScriptHTTPGetData(const url: AnsiString; const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer): AnsiString; stdcall; // @addr $686690 @ida "void __stdcall $name(char **a_Result, char * a_url, int a_conntimeout, int a_recvtimeout, int a_sendtimeout, int a_maxfilesize);"
procedure DScriptHTTPGetPars(parser: Integer; const url: AnsiString; const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer); stdcall; // @addr $6866DC
procedure DScriptLanPublicServerSelectFriends(limit, offset: Integer); stdcall; // @addr $6867A4
procedure DScriptLanPublicServerUpdateFriends(AFriend, status: Integer); stdcall; // @addr $6867C4
procedure DScriptLanPublicServerDeleteFriends(AFriend: Integer); stdcall; // @addr $6867E4
procedure DScriptLanPublicServerSelectChats(AFriend, limit, offset, stat: Integer); stdcall; // @addr $686800
procedure DScriptLanPublicServerInsertChats(recid, stat: Integer; mess: AnsiString); stdcall; // @addr $686828
procedure DScriptLanPublicServerUpdateChats(id, stat: Integer); stdcall; // @addr $68687C
procedure DScriptLanPublicServerDeleteChats(id: Integer); stdcall; // @addr $68689C
procedure DScriptLanPublicServerSelectClans(id, limit, offset, order: Integer); stdcall; // @addr $6868B8
procedure DScriptLanPublicServerInsertClans(clname: AnsiString; status: Integer); stdcall; // @addr $6868E0
procedure DScriptLanPublicServerUpdateClans(id, status: Integer; clname: AnsiString); stdcall; // @addr $686930
procedure DScriptLanPublicServerDeleteClans(id: Integer); stdcall; // @addr $686984
procedure DScriptLanPublicServerSelectMembers(userid, clanid, limit, offset: Integer); stdcall; // @addr $6869A0
procedure DScriptLanPublicServerInsertMembers(clanid, userid: Integer); stdcall; // @addr $6869C8
procedure DScriptLanPublicServerDeleteMembers(clanid, userid: Integer); stdcall; // @addr $6869E8
procedure DScriptLanPublicServerSelectAdmins; stdcall; // @addr $686A08
procedure DScriptLanPublicServerUpdateAdmins(userid, status: Integer); stdcall; // @addr $686A1C
procedure DScriptLanPublicServerDeleteAdmins(userid: Integer); stdcall; // @addr $686A3C
procedure DScriptLanPublicServerBanningAdmins(userid, ban: Integer); stdcall; // @addr $686A58
procedure DScriptLanPublicServerSelectStats; stdcall; // @addr $686A78
procedure DScriptLanPublicServerUpdateStats; stdcall; // @addr $686A8C
procedure DScriptLanPublicServerDeleteStats; stdcall; // @addr $686B14
procedure DScriptLanPublicServerGetSessions; stdcall; // @addr $686B28
procedure DScriptLanPublicServerReconnection(masterid: Integer); stdcall; // @addr $686B3C
procedure DScriptLanPublicServerReconnectionBySID(sid: Integer); stdcall; // @addr $686B58
function DScriptLanPublicServerIsReconnection: Boolean; stdcall; // @addr $686B74
procedure DScriptLanPublicServerPingLock; stdcall; // @addr $686B88
procedure DScriptLanPublicServerPingUnlock; stdcall; // @addr $686B9C
function DScriptLanPublicServerGetClientSocketHost: AnsiString; stdcall; // @addr $686BB0 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptLanPublicServerSetClientSocketHost(const val: AnsiString); stdcall; // @addr $686BCC
function DScriptLanPublicServerGetClientSocketPort: Integer; stdcall; // @addr $686BE8
procedure DScriptLanPublicServerSetClientSocketPort(val: Integer); stdcall; // @addr $686BFC
function DScriptLanMyInfoSessionID: Integer; stdcall; // @addr $686C18

var
  gLanEvent: TLanEvent; // @addr $9048F0
  gLanUID: Integer; // @addr $9048F4

implementation

uses XLanManager, dsBase, Classes, SysUtils, XLan, XLanPublicServer, OSWGeometry, {$IFNDEF LINUX}XInternet, {$ENDIF}
  XGroup, XGameObject, XPlayer, XStateMachine, XGui, XMap{$IFDEF EDITOR}, OSWUtils{$ENDIF}{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{ @routine $67E420 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function IsLanGame(): Boolean', @DScriptIsLanGame);
  ScriptUnit.CreateFunction(' function IsLanReady(): Boolean', @DScriptIsLanReady);
  ScriptUnit.CreateFunction('procedure LanDoReady()', @DScriptLanDoReady);
  ScriptUnit.CreateFunction('procedure LanDoReadyDone()', @DScriptLanDoReadyDone);
  ScriptUnit.CreateFunction('procedure LanDoReadyForce()', @DScriptLanDoReadyForce);
  ScriptUnit.CreateFunction('procedure LanDoStart', @DScriptLanDoStart);
  ScriptUnit.CreateFunction(' function GetLanMode(): Integer', @DScriptGetLanMode);
  ScriptUnit.CreateFunction(' function GetLanGameState(): Integer', @DScriptGetLanGameState);
  ScriptUnit.CreateFunction('procedure SetLanGameState(val: Integer)', @DScriptSetLanGameState);
  ScriptUnit.CreateFunction('procedure LanKillClient(aip: Integer)', @DScriptLanKillClient);
  ScriptUnit.CreateFunction(' function GetRecordManagerGameMode: Integer', @DScriptGetRecordManagerGameMode);
  ScriptUnit.CreateFunction('procedure LanSetMyNick(const anick: String)', @DScriptLanSetMyNick);
  ScriptUnit.CreateFunction('procedure LanSetMyEmail(const aemail: String)', @DScriptLanSetMyEmail);
  ScriptUnit.CreateFunction('procedure LanSetMyCDKey(const akey: String)', @DScriptLanSetMyCDKey);
  ScriptUnit.CreateFunction('procedure LanSetMyCountry(const acountry: String)', @DScriptLanSetMyCountry);
  ScriptUnit.CreateFunction('procedure LanSetMyPassword(const apassword: String)', @DScriptLanSetMyPassword);
  ScriptUnit.CreateFunction('procedure LanSetMyProfInfo(const ainfo: String)', @DScriptLanSetMyProfInfo);
  ScriptUnit.CreateFunction('procedure LanPublicServerLogin', @DScriptLanPublicServerLogin);
  ScriptUnit.CreateFunction('procedure LanPublicServerRegister', @DScriptLanPublicServerRegister);
  ScriptUnit.CreateFunction('procedure LanPublicServerEnter(const ahost: String; aport: Integer)', @DScriptLanPublicServerEnter);
  ScriptUnit.CreateFunction('procedure LanPublicServerLeave', @DScriptLanPublicServerLeave);
  ScriptUnit.CreateFunction('procedure LanPublicServerCloseSession', @DScriptLanPublicServerCloseSession);
  ScriptUnit.CreateFunction('procedure LanPublicServerWrongCloseSession', @DScriptLanPublicServerWrongCloseSession);
  ScriptUnit.CreateFunction('procedure LanPublicServerUserExist(const semail: String)', @DScriptLanPublicServerUserExist);
  ScriptUnit.CreateFunction('procedure LanPublicServerForgotPassword(const semail: String)', @DScriptLanPublicServerForgotPassword);
  ScriptUnit.CreateFunction(' function IsLanPublicServerMode: Boolean', @DScriptIsLanPublicServerMode);
  ScriptUnit.CreateFunction('procedure LanPublicServerClientsToParser(iparser: Integer)', @DScriptLanPublicServerClientsToParser);
  ScriptUnit.CreateFunction('procedure LanPublicServerSessionsToParser(iparser: Integer)', @DScriptLanPublicServerSessionsToParser);
  ScriptUnit.CreateFunction('procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String)', @DScriptLanPublicServerSendMessage);
  ScriptUnit.CreateFunction('procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)', @DScriptLanPublicServerSendSessionMessage);
  ScriptUnit.CreateFunction('procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer)', @DScriptLanPublicServerSendSessionParser);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateClientInfo(idclient: Integer)', @DScriptLanPublicServerUpdateClientInfo);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateMySessionInfo', @DScriptLanPublicServerUpdateMySessionInfo);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateTopUsers(acount: Integer)', @DScriptLanPublicServerUpdateTopUsers);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateInfo', @DScriptLanPublicServerUpdateInfo);
  ScriptUnit.CreateFunction(' function LanPublicServerGetRegIDFrom: Integer', @DScriptLanPublicServerGetRegIDFrom);
  ScriptUnit.CreateFunction(' function LanPublicServerGetRegIDTo: Integer', @DScriptLanPublicServerGetRegIDTo);
  ScriptUnit.CreateFunction(' function LanPublicServerGetRegMessage: String', @DScriptLanPublicServerGetRegMessage);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer', @DScriptLanPublicServerGetClientTeamByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetClientTeamByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean', @DScriptLanPublicServerGetClientSpecByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean', @DScriptLanPublicServerGetClientSpecByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean', @DScriptLanPublicServerGetClientInfoToParserByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean', @DScriptLanPublicServerGetClientInfoToParserByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String', @DScriptLanPublicServerGetClientNickByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientNickByClientID(aclientid: Integer): String', @DScriptLanPublicServerGetClientNickByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String', @DScriptLanPublicServerGetClientCountryByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String', @DScriptLanPublicServerGetClientCountryByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer', @DScriptLanPublicServerGetClientIDByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer', @DScriptLanPublicServerGetClientScoreByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetClientScoreByClientID);
  ScriptUnit.CreateFunction('procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: boolean)', @DScriptLanPublicServerGetClientStatesByIndex);
  ScriptUnit.CreateFunction('procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: boolean)', @DScriptLanPublicServerGetClientStatesByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer', @DScriptLanPublicServerGetClientGamesPlayedByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetClientGamesPlayedByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer', @DScriptLanPublicServerGetClientGamesWinByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetClientGamesWinByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String', @DScriptLanPublicServerGetClientLastGamePlayedByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): String', @DScriptLanPublicServerGetClientLastGamePlayedByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String', @DScriptLanPublicServerGetClientInfoByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String', @DScriptLanPublicServerGetClientInfoByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer', @DScriptLanPublicServerGetClientPingtimeByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetClientPingtimeByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean', @DScriptLanPublicServerGetSessionInfoToParserByIndex);
  ScriptUnit.CreateFunction(' function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean', @DScriptLanPublicServerGetSessionInfoToParserByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientsCount: Integer', @DScriptLanPublicServerGetClientsCount);
  ScriptUnit.CreateFunction(' function LanPublicServerGetSessionsCount: Integer', @DScriptLanPublicServerGetSessionsCount);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetClientIndexByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer', @DScriptLanPublicServerGetClientIndexByClientNick);
  ScriptUnit.CreateFunction(' function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer', @DScriptLanPublicServerGetSessionIndexByClientID);
  ScriptUnit.CreateFunction(' function LanPublicServerProfScore: Integer', @DScriptLanPublicServerProfScore);
  ScriptUnit.CreateFunction(' function LanPublicServerProfCountry: String', @DScriptLanPublicServerProfCountry);
  ScriptUnit.CreateFunction(' function LanPublicServerProfGamesPlayed: Integer', @DScriptLanPublicServerProfGamesPlayed);
  ScriptUnit.CreateFunction(' function LanPublicServerProfGamesWin: Integer', @DScriptLanPublicServerProfGamesWin);
  ScriptUnit.CreateFunction(' function LanPublicServerProfLastGameTime: String', @DScriptLanPublicServerProfLastGameTime);
  ScriptUnit.CreateFunction(' function LanPublicServerProfInfo: String', @DScriptLanPublicServerProfInfo);
  ScriptUnit.CreateFunction('procedure LanTerminateGame', @DScriptLanTerminateGame);
  ScriptUnit.CreateFunction('procedure LanShutdown', @DScriptLanShutdown);
  ScriptUnit.CreateFunction('procedure LanSrvSetMapFile(const amap: String)', @DScriptLanSrvSetMapFile);
  ScriptUnit.CreateFunction('procedure LanSrvSetMoney(const amoney: Integer)', @DScriptLanSrvSetMoney);
  ScriptUnit.CreateFunction('procedure LanSrvSetFogOfWarMode(const amode: Boolean)', @DScriptLanSrvSetFogOfWarMode);
  ScriptUnit.CreateFunction('procedure LanSrvSetBattleFieldMode(const amode: Byte)', @DScriptLanSrvSetBattleFieldMode);
  ScriptUnit.CreateFunction('procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer)', @DScriptLanSrvSetClientScore);
  ScriptUnit.CreateFunction('procedure LanClSetMyTeam(const ateam: Integer)', @DScriptLanClSetMyTeam);
  ScriptUnit.CreateFunction('procedure LanClSetMyScore(const ascore: Integer)', @DScriptLanClSetMyScore);
  ScriptUnit.CreateFunction('procedure LanRefreshServersList', @DScriptLanRefreshServersList);
  ScriptUnit.CreateFunction('procedure LanGetServersListToParser(aparserhandle: Integer)', @DScriptLanGetServersListToParser);
  ScriptUnit.CreateFunction('procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers: Integer)', @DScriptLanCreateGame);
  ScriptUnit.CreateFunction('procedure LanRecreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers, asessionid: Integer)', @DScriptLanRecreateGame);
  ScriptUnit.CreateFunction('procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean)', @DScriptLanJoinGame);
  ScriptUnit.CreateFunction('procedure LanLockServer', @DScriptLanLockServer);
  ScriptUnit.CreateFunction(' function LanMyInfoHost: String', @DScriptLanMyInfoHost);
  ScriptUnit.CreateFunction(' function LanMyInfoIP: Integer', @DScriptLanMyInfoIP);
  ScriptUnit.CreateFunction(' function LanMyInfoID: Integer', @DScriptLanMyInfoID);
  ScriptUnit.CreateFunction(' function LanMyInfoSpec: Boolean', @DScriptLanMyInfoSpec);
  ScriptUnit.CreateFunction(' function LanMyInfoName: String', @DScriptLanMyInfoName);
  ScriptUnit.CreateFunction(' function LanMyInfoPlayer: String', @DScriptLanMyInfoPlayer);
  ScriptUnit.CreateFunction(' function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean', @DScriptLanGetServerInfoToParser);
  ScriptUnit.CreateFunction(' function LanIpToString(aip: Integer): String', @DScriptLanIpToString);
  ScriptUnit.CreateFunction(' function LanIpToInt(const aip: String): Integer', @DScriptLanIpToInt);
  ScriptUnit.CreateFunction(' function LanGetClientsCount: Integer', @DScriptLanGetClientsCount);
  ScriptUnit.CreateFunction(' function LanGetClientIDByIndex(aindex: Integer): Integer', @DScriptLanGetClientIDByIndex);
  ScriptUnit.CreateFunction(' function LanGetClientHostByIndex(aindex: Integer): String', @DScriptLanGetClientHostByIndex);
  ScriptUnit.CreateFunction(' function LanGetClientNameByIndex(aindex: Integer): String', @DScriptLanGetClientNameByIndex);
  ScriptUnit.CreateFunction(' function LanGetClientSpecByIndex(aindex: Integer): Boolean', @DScriptLanGetClientSpecByIndex);
  ScriptUnit.CreateFunction(' function LanGetClientIndexByID(aid: Integer): Integer', @DScriptLanGetClientIndexByID);
  ScriptUnit.CreateFunction(' function LanGetClientPlayerNameByIndex(aindex: Integer): String', @DScriptLanGetClientPlayerNameByIndex);
  ScriptUnit.CreateFunction('procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: String)', @DScriptLanSetClientPlayerNameByIndex);
  ScriptUnit.CreateFunction('procedure LanSendParser(const aid: Integer; const aparserhandle: Integer)', @DScriptLanSendParser);
  ScriptUnit.CreateFunction(' function LanSelectParser: Integer', @DScriptLanSelectParser);
  ScriptUnit.CreateFunction(' function LanGetParserID: Integer', @DScriptLanGetParserID);
  ScriptUnit.CreateFunction(' function GetRecordEnabled: Boolean', @DScriptGetRecordEnabled);
  ScriptUnit.CreateFunction('procedure SetRecordEnabled(const val: Boolean)', @DScriptSetRecordEnabled);
  ScriptUnit.CreateFunction(' function GetRecordInitializeEnabled: Boolean', @DScriptGetRecordInitializeEnabled);
  ScriptUnit.CreateFunction('procedure SetRecordInitializeEnabled(const val: Boolean)', @DScriptSetRecordInitializeEnabled);
  ScriptUnit.CreateFunction(' function GetRecordGroupEnabled: Boolean', @DScriptGetRecordGroupEnabled);
  ScriptUnit.CreateFunction('procedure SetRecordGroupEnabled(const val: Boolean)', @DScriptSetRecordGroupEnabled);
  ScriptUnit.CreateFunction('procedure RecordSynchBegin()', @DScriptRecordSynchBegin);
  ScriptUnit.CreateFunction('procedure RecordSynchBeginByHandle(handle: Integer)', @DScriptRecordSynchBeginByHandle);
  ScriptUnit.CreateFunction('procedure RecordSynchBeginGUI()', @DScriptRecordSynchBeginGUI);
  ScriptUnit.CreateFunction('procedure RecordSynchBeginMAP()', @DScriptRecordSynchBeginMAP);
  ScriptUnit.CreateFunction('procedure RecordSynchEnd()', @DScriptRecordSynchEnd);
  ScriptUnit.CreateFunction('procedure RecordSynchState(const name: String)', @DScriptRecordSynchState);
  ScriptUnit.CreateFunction('procedure RecordSynchStackIntByIndex(index: Integer)', @DScriptRecordSynchStackIntByIndex);
  ScriptUnit.CreateFunction('procedure RecordSynchStackIntByIndexTestChanges(index: Integer)', @DScriptRecordSynchStackIntByIndexTestChanges);
  ScriptUnit.CreateFunction('procedure RecordSynchStackFloatByIndex(index: Integer)', @DScriptRecordSynchStackFloatByIndex);
  ScriptUnit.CreateFunction('procedure RecordSynchStackFloatByIndexTestChanges(index: Integer)', @DScriptRecordSynchStackFloatByIndexTestChanges);
  ScriptUnit.CreateFunction('procedure RecordSynchStackStringByIndex(index: Integer)', @DScriptRecordSynchStackStringByIndex);
  ScriptUnit.CreateFunction('procedure RecordSynchStackStringByIndexTestChanges(index: Integer)', @DScriptRecordSynchStackStringByIndexTestChanges);
  ScriptUnit.CreateFunction('procedure RecordSynchStackIntByName(const name: String)', @DScriptRecordSynchStackIntByName);
  ScriptUnit.CreateFunction('procedure RecordSynchStackIntByNameTestChanges(const name: String)', @DScriptRecordSynchStackIntByNameTestChanges);
  ScriptUnit.CreateFunction('procedure RecordSynchStackFloatByName(const name: String)', @DScriptRecordSynchStackFloatByName);
  ScriptUnit.CreateFunction('procedure RecordSynchStackFloatByNameTestChanges(const name: String)', @DScriptRecordSynchStackFloatByNameTestChanges);
  ScriptUnit.CreateFunction('procedure RecordSynchStackStringByName(const name: String)', @DScriptRecordSynchStackStringByName);
  ScriptUnit.CreateFunction('procedure RecordSynchStackStringByNameTestChanges(const name: String)', @DScriptRecordSynchStackStringByNameTestChanges);
  ScriptUnit.CreateFunction('procedure RecordSynchIntRegister(const index: Integer)', @DScriptRecordSynchIntRegister);
  ScriptUnit.CreateFunction('procedure RecordSynchFloatRegister(const index: Integer)', @DScriptRecordSynchFloatRegister);
  ScriptUnit.CreateFunction('procedure RecordSynchStringRegister(const index: Integer)', @DScriptRecordSynchStringRegister);
  ScriptUnit.CreateFunction(' function LanGetSendDataThreadCount: Integer', @DScriptLanGetSendDataThreadCount);
  ScriptUnit.CreateFunction('procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer)', @DScriptLanSetSendDataThreadDeltaPriority);
  ScriptUnit.CreateFunction(' function LanGetSendDataThreadEnabled: Boolean', @DScriptLanGetSendDataThreadEnabled);
  ScriptUnit.CreateFunction('procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean)', @DScriptLanSetSendDataThreadEnabled);
  ScriptUnit.CreateFunction(' function RecordCustomBegin(const state: String): Boolean', @DScriptRecordCustomBegin);
  ScriptUnit.CreateFunction(' function RecordCustomBeginTagObject(const taghnd: Integer; const state: String): Boolean', @DScriptRecordCustomBeginTagObject);
  ScriptUnit.CreateFunction(' function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String): Boolean', @DScriptRecordCustomBeginStateMachine);
  ScriptUnit.CreateFunction(' function RecordCustomBeginGUI(const state: String): Boolean', @DScriptRecordCustomBeginGUI);
  ScriptUnit.CreateFunction(' function RecordCustomBeginMap(const state: String): Boolean', @DScriptRecordCustomBeginMap);
  ScriptUnit.CreateFunction('procedure RecordCustomEnd', @DScriptRecordCustomEnd);
  ScriptUnit.CreateFunction(' function RecordCustomWriteBeginBitFields: Boolean', @DScriptRecordCustomWriteBeginBitFields);
  ScriptUnit.CreateFunction(' function RecordCustomWriteBit(const value: Boolean): Boolean', @DScriptRecordCustomWriteBit);
  ScriptUnit.CreateFunction(' function RecordCustomWriteEndBitFields: Boolean', @DScriptRecordCustomWriteEndBitFields);
  ScriptUnit.CreateFunction(' function RecordCustomWriteString(const value: String): Boolean', @DScriptRecordCustomWriteString);
  ScriptUnit.CreateFunction(' function RecordCustomWriteShortString(const value: String): Boolean', @DScriptRecordCustomWriteShortString);
  ScriptUnit.CreateFunction(' function RecordCustomWriteInteger(const value: Integer): Boolean', @DScriptRecordCustomWriteInteger);
  ScriptUnit.CreateFunction(' function RecordCustomWriteInt24(const value: Integer): Boolean', @DScriptRecordCustomWriteInt24);
  ScriptUnit.CreateFunction(' function RecordCustomWriteSmallInt(const value: SmallInt): Boolean', @DScriptRecordCustomWriteSmallInt);
  ScriptUnit.CreateFunction(' function RecordCustomWriteWord(const value: Word): Boolean', @DScriptRecordCustomWriteWord);
  ScriptUnit.CreateFunction(' function RecordCustomWriteByte(const value: Byte): Boolean', @DScriptRecordCustomWriteByte);
  ScriptUnit.CreateFunction(' function RecordCustomWriteBoolean(const value: Boolean): Boolean', @DScriptRecordCustomWriteBoolean);
  ScriptUnit.CreateFunction(' function RecordCustomWriteFloat(const value: Float): Boolean', @DScriptRecordCustomWriteFloat);
  ScriptUnit.CreateFunction(' function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float): Boolean', @DScriptRecordCustomWritePackedFloat);
  ScriptUnit.CreateFunction(' function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean', @DScriptRecordCustomWriteBuffer);
  ScriptUnit.CreateFunction(' function RecordCustomBeginReadBitFields: Boolean', @DScriptRecordCustomBeginReadBitFields);
  ScriptUnit.CreateFunction(' function RecordCustomReadBit: Boolean', @DScriptRecordCustomReadBit);
  ScriptUnit.CreateFunction(' function RecordCustomEndReadBitFields: Boolean', @DScriptRecordCustomEndReadBitFields);
  ScriptUnit.CreateFunction(' function RecordCustomReadString: String', @DScriptRecordCustomReadString);
  ScriptUnit.CreateFunction(' function RecordCustomReadShortString: String', @DScriptRecordCustomReadShortString);
  ScriptUnit.CreateFunction(' function RecordCustomReadInteger: Integer', @DScriptRecordCustomReadInteger);
  ScriptUnit.CreateFunction(' function RecordCustomReadInt24: Integer', @DScriptRecordCustomReadInt24);
  ScriptUnit.CreateFunction(' function RecordCustomReadSmallInt: Smallint', @DScriptRecordCustomReadSmallInt);
  ScriptUnit.CreateFunction(' function RecordCustomReadWord: Word', @DScriptRecordCustomReadWord);
  ScriptUnit.CreateFunction(' function RecordCustomReadByte: Byte', @DScriptRecordCustomReadByte);
  ScriptUnit.CreateFunction(' function RecordCustomReadBoolean: Boolean', @DScriptRecordCustomReadBoolean);
  ScriptUnit.CreateFunction(' function RecordCustomReadFloat: Float', @DScriptRecordCustomReadFloat);
  ScriptUnit.CreateFunction(' function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float', @DScriptRecordCustomReadPackedFloat);
  ScriptUnit.CreateFunction(' function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean', @DScriptRecordCustomReadBuffer);
  ScriptUnit.CreateFunction(' function RecordCustomGetReadPackageSize: Integer', @DScriptRecordCustomGetReadPackageSize);
  ScriptUnit.CreateFunction(' function RecordCustomGetWritePackageSize: Integer', @DScriptRecordCustomGetWritePackageSize);
  ScriptUnit.CreateFunction('procedure LanSetNoDelayOption(opt: boolean)', @DScriptLanSetNoDelayOption);
  ScriptUnit.CreateFunction(' function LanGetNoDelayOption: boolean', @DScriptLanGetNoDelayOption);
  ScriptUnit.CreateFunction('procedure LanSetCustErrHandler(val: boolean)', @DScriptLanSetCustErrHandler);
  ScriptUnit.CreateFunction(' function LanGetCustErrHandler: boolean', @DScriptLanGetCustErrHandler);
  ScriptUnit.CreateFunction(' function LanGetCustErrEvent: integer', @DScriptLanGetCustErrEvent);
  ScriptUnit.CreateFunction('procedure LanSetCustErrCode(val: integer)', @DScriptLanSetCustErrCode);
  ScriptUnit.CreateFunction(' function LanGetCustErrCode: integer', @DScriptLanGetCustErrCode);
  ScriptUnit.CreateFunction('procedure LanSetOptimizedPackage(val: integer)', @DScriptLanSetOptimizedPackage);
  ScriptUnit.CreateFunction(' function LanGetOptimizedPackage: integer', @DScriptLanGetOptimizedPackage);
  ScriptUnit.CreateFunction('procedure LanSetOptimizedPackageDef(val: integer)', @DScriptLanSetOptimizedPackageDef);
  ScriptUnit.CreateFunction(' function LanGetOptimizedPackageDef: integer', @DScriptLanGetOptimizedPackageDef);
  ScriptUnit.CreateFunction('procedure LanSetOptimizedMinMaxFloat(min, max: float)', @DScriptLanSetOptimizedMinMaxFloat);
  ScriptUnit.CreateFunction('procedure LanGetOptimizedMinMaxFloat(var min, max: float)', @DScriptLanGetOptimizedMinMaxFloat);
  ScriptUnit.CreateFunction('procedure LanSetOptimizedMinMaxFloatDef(min, max: float)', @DScriptLanSetOptimizedMinMaxFloatDef);
  ScriptUnit.CreateFunction('procedure LanGetOptimizedMinMaxFloatDef(var min, max: float)', @DScriptLanGetOptimizedMinMaxFloatDef);
  ScriptUnit.CreateFunction(' function RecordPackagesCount: Integer', @DScriptRecordPackagesCount);
  ScriptUnit.CreateFunction(' function RecordPackagesCursor: Integer', @DScriptRecordPackagesCursor);
  ScriptUnit.CreateFunction(' function RecordPackagesSize(cursor: Integer): Integer', @DScriptRecordPackagesSize);
  ScriptUnit.CreateFunction(' function RecordPackagesTotalSize: Integer', @DScriptRecordPackagesTotalSize);
  ScriptUnit.CreateFunction(' function HTTPGetData(const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer): string', @DScriptHTTPGetData);
  ScriptUnit.CreateFunction('procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer)', @DScriptHTTPGetPars);
  ScriptUnit.CreateFunction('procedure LanPublicServerSelectFriends(limit, offset: integer)', @DScriptLanPublicServerSelectFriends);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateFriends(friend, status: integer)', @DScriptLanPublicServerUpdateFriends);
  ScriptUnit.CreateFunction('procedure LanPublicServerDeleteFriends(friend: integer)', @DScriptLanPublicServerDeleteFriends);
  ScriptUnit.CreateFunction('procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer)', @DScriptLanPublicServerSelectChats);
  ScriptUnit.CreateFunction('procedure LanPublicServerInsertChats(recid, stat: integer; mess: string)', @DScriptLanPublicServerInsertChats);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateChats(id, stat: integer)', @DScriptLanPublicServerUpdateChats);
  ScriptUnit.CreateFunction('procedure LanPublicServerDeleteChats(id: integer)', @DScriptLanPublicServerDeleteChats);
  ScriptUnit.CreateFunction('procedure LanPublicServerSelectClans(id, limit, offset, order: integer)', @DScriptLanPublicServerSelectClans);
  ScriptUnit.CreateFunction('procedure LanPublicServerInsertClans(clname: string; status: integer)', @DScriptLanPublicServerInsertClans);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateClans(id, status: integer; clname: string)', @DScriptLanPublicServerUpdateClans);
  ScriptUnit.CreateFunction('procedure LanPublicServerDeleteClans(id: integer)', @DScriptLanPublicServerDeleteClans);
  ScriptUnit.CreateFunction('procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer)', @DScriptLanPublicServerSelectMembers);
  ScriptUnit.CreateFunction('procedure LanPublicServerInsertMembers(clanid, userid: integer)', @DScriptLanPublicServerInsertMembers);
  ScriptUnit.CreateFunction('procedure LanPublicServerDeleteMembers(clanid, userid: integer)', @DScriptLanPublicServerDeleteMembers);
  ScriptUnit.CreateFunction('procedure LanPublicServerSelectAdmins()', @DScriptLanPublicServerSelectAdmins);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateAdmins(userid, status: integer)', @DScriptLanPublicServerUpdateAdmins);
  ScriptUnit.CreateFunction('procedure LanPublicServerDeleteAdmins(userid: integer)', @DScriptLanPublicServerDeleteAdmins);
  ScriptUnit.CreateFunction('procedure LanPublicServerBanningAdmins(userid, ban: integer)', @DScriptLanPublicServerBanningAdmins);
  ScriptUnit.CreateFunction('procedure LanPublicServerSelectStats()', @DScriptLanPublicServerSelectStats);
  ScriptUnit.CreateFunction('procedure LanPublicServerUpdateStats()', @DScriptLanPublicServerUpdateStats);
  ScriptUnit.CreateFunction('procedure LanPublicServerDeleteStats()', @DScriptLanPublicServerDeleteStats);
  ScriptUnit.CreateFunction('procedure LanPublicServerGetSessions()', @DScriptLanPublicServerGetSessions);
  ScriptUnit.CreateFunction('procedure LanPublicServerReconnection(masterid: integer)', @DScriptLanPublicServerReconnection);
  ScriptUnit.CreateFunction('procedure LanPublicServerReconnectionBySID(sid: integer)', @DScriptLanPublicServerReconnectionBySID);
  ScriptUnit.CreateFunction(' function LanPublicServerIsReconnection(): boolean', @DScriptLanPublicServerIsReconnection);
  ScriptUnit.CreateFunction('procedure LanPublicServerPingLock()', @DScriptLanPublicServerPingLock);
  ScriptUnit.CreateFunction('procedure LanPublicServerPingUnlock()', @DScriptLanPublicServerPingUnlock);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientSocketHost: string', @DScriptLanPublicServerGetClientSocketHost);
  ScriptUnit.CreateFunction('procedure LanPublicServerSetClientSocketHost(const val: string)', @DScriptLanPublicServerSetClientSocketHost);
  ScriptUnit.CreateFunction(' function LanPublicServerGetClientSocketPort: integer', @DScriptLanPublicServerGetClientSocketPort);
  ScriptUnit.CreateFunction('procedure LanPublicServerSetClientSocketPort(val: integer)', @DScriptLanPublicServerSetClientSocketPort);
  ScriptUnit.CreateFunction(' function LanMyInfoSessionID: integer', @DScriptLanMyInfoSessionID);
  ScriptUnit.CreateVariable('gLanEvent', BuiltInOrignTypeInteger, @gLanEvent);
  ScriptUnit.CreateVariable('gLanUID', BuiltInOrignTypeInteger, @gLanUID);
  ScriptUnit.CreateConstant('leNone = ' + IntToStr(Ord(leNone)));
  ScriptUnit.CreateConstant('leReady = ' + IntToStr(Ord(leReady)));
  ScriptUnit.CreateConstant('leTerminated = ' + IntToStr(Ord(leTerminated)));
  ScriptUnit.CreateConstant('leDisconnect = ' + IntToStr(Ord(leDisconnect)));
  ScriptUnit.CreateConstant('leConnect = ' + IntToStr(Ord(leConnect)));
  ScriptUnit.CreateConstant('leError = ' + IntToStr(Ord(leError)));
  ScriptUnit.CreateConstant('leParser = ' + IntToStr(Ord(leParser)));
  ScriptUnit.CreateConstant('leClientInfo = ' + IntToStr(Ord(leClientInfo)));
  ScriptUnit.CreateConstant('leServerInfo = ' + IntToStr(Ord(leServerInfo)));
  ScriptUnit.CreateConstant('leLocalSrvList = ' + IntToStr(Ord(leLocalSrvList)));
  ScriptUnit.CreateConstant('leShutdown = ' + IntToStr(Ord(leShutdown)));
  ScriptUnit.CreateConstant('leShellGetAuth = ' + IntToStr(Ord(leShellGetAuth)));
  ScriptUnit.CreateConstant('leShellValidEmail = ' + IntToStr(Ord(leShellValidEmail)));
  ScriptUnit.CreateConstant('leShellInvalidEmail = ' + IntToStr(Ord(leShellInvalidEmail)));
  ScriptUnit.CreateConstant('leShellLogged = ' + IntToStr(Ord(leShellLogged)));
  ScriptUnit.CreateConstant('leShellCoreVersionFailed = ' + IntToStr(Ord(leShellCoreVersionFailed)));
  ScriptUnit.CreateConstant('leShellDataVersionFailed = ' + IntToStr(Ord(leShellDataVersionFailed)));
  ScriptUnit.CreateConstant('leShellAuthClientFailed = ' + IntToStr(Ord(leShellAuthClientFailed)));
  ScriptUnit.CreateConstant('leShellAuthBannedFailed = ' + IntToStr(Ord(leShellAuthBannedFailed)));
  ScriptUnit.CreateConstant('leShellAuthCDKeyFailed = ' + IntToStr(Ord(leShellAuthCDKeyFailed)));
  ScriptUnit.CreateConstant('leShellRegClientFailed = ' + IntToStr(Ord(leShellRegClientFailed)));
  ScriptUnit.CreateConstant('leShellRegCDKeyFailed = ' + IntToStr(Ord(leShellRegCDKeyFailed)));
  ScriptUnit.CreateConstant('leShellRegDataFailed = ' + IntToStr(Ord(leShellRegDataFailed)));
  ScriptUnit.CreateConstant('leShellMessage = ' + IntToStr(Ord(leShellMessage)));
  ScriptUnit.CreateConstant('leShellSessionMessage = ' + IntToStr(Ord(leShellSessionMessage)));
  ScriptUnit.CreateConstant('leShellSessionCreate = ' + IntToStr(Ord(leShellSessionCreate)));
  ScriptUnit.CreateConstant('leShellSessionJoin = ' + IntToStr(Ord(leShellSessionJoin)));
  ScriptUnit.CreateConstant('leShellSessionLeave = ' + IntToStr(Ord(leShellSessionLeave)));
  ScriptUnit.CreateConstant('leShellSessionLock = ' + IntToStr(Ord(leShellSessionLock)));
  ScriptUnit.CreateConstant('leShellSessionClose = ' + IntToStr(Ord(leShellSessionClose)));
  ScriptUnit.CreateConstant('leShellSessionKick = ' + IntToStr(Ord(leShellSessionKick)));
  ScriptUnit.CreateConstant('leShellSessionInfo = ' + IntToStr(Ord(leShellSessionInfo)));
  ScriptUnit.CreateConstant('leShellClientInfo = ' + IntToStr(Ord(leShellClientInfo)));
  ScriptUnit.CreateConstant('leShellClientConnected = ' + IntToStr(Ord(leShellClientConnected)));
  ScriptUnit.CreateConstant('leShellClientDisconnected = ' + IntToStr(Ord(leShellClientDisconnected)));
  ScriptUnit.CreateConstant('leShellClientUpdateInfo = ' + IntToStr(Ord(leShellClientUpdateInfo)));
  ScriptUnit.CreateConstant('leShellUpdateTopList = ' + IntToStr(Ord(leShellUpdateTopList)));
  ScriptUnit.CreateConstant('leSessionParser = ' + IntToStr(Ord(leSessionParser)));
  ScriptUnit.CreateConstant('leShellServerInfo = ' + IntToStr(Ord(leShellServerInfo)));
  ScriptUnit.CreateConstant('leInvalidSynch = ' + IntToStr(Ord(leInvalidSynch)));
  ScriptUnit.CreateConstant('leGenerate = ' + IntToStr(Ord(leGenerate)));
  ScriptUnit.CreateConstant('leLoaded = ' + IntToStr(Ord(leLoaded)));
  ScriptUnit.CreateConstant('leSessionRecreate = ' + IntToStr(Ord(leSessionRecreate)));
  ScriptUnit.CreateConstant('leSessionRejoin = ' + IntToStr(Ord(leSessionRejoin)));
  ScriptUnit.CreateConstant('lePingInfo ' + IntToStr(Ord(lePingInfo)));
  ScriptUnit.CreateConstant('leSelectFriends ' + IntToStr(Ord(leSelectFriends)));
  ScriptUnit.CreateConstant('leSelectChats ' + IntToStr(Ord(leSelectChats)));
  ScriptUnit.CreateConstant('leSelectClans ' + IntToStr(Ord(leSelectClans)));
  ScriptUnit.CreateConstant('leSelectMembers ' + IntToStr(Ord(leSelectMembers)));
  ScriptUnit.CreateConstant('leSelectAdmins ' + IntToStr(Ord(leSelectAdmins)));
  ScriptUnit.CreateConstant('leSelectStats ' + IntToStr(Ord(leSelectStats)));
  ScriptUnit.CreateConstant('leGetSessions ' + IntToStr(Ord(leGetSessions)));
  ScriptUnit.CreateConstant('leChecksumFailed ' + IntToStr(Ord(leChecksumFailed)));
  Result := True;
end;
{ @end $67E420 }

{ @routine $684010 DScriptIsLanGame }
function DScriptIsLanGame: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FMode <> lmNone;
end;
{ @end $684010 }

{ @routine $684024 DScriptIsLanReady }
function DScriptIsLanReady: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FGameState <> lgsNone then
    Result := DMScript.FProject.FRecordManager.FGameState = lgsPlaying
  else
    Result := False;
end;
{ @end $684024 }

{ @routine $684054 DScriptLanDoReady }
procedure DScriptLanDoReady; stdcall;
begin
  DMScript.FProject.FRecordManager.DoReadyGame;
end;
{ @end $684054 }

{ @routine $684068 DScriptLanDoReadyDone }
procedure DScriptLanDoReadyDone; stdcall;
begin
  DMScript.FProject.FRecordManager.DoReadyGameDone;
end;
{ @end $684068 }

{ @routine $68407C DScriptLanDoReadyForce }
procedure DScriptLanDoReadyForce; stdcall;
begin
  DMScript.FProject.FRecordManager.DoReadyGameForce;
end;
{ @end $68407C }

{ @routine $684090 DScriptLanDoStart }
procedure DScriptLanDoStart; stdcall;
begin
  DMScript.FProject.FRecordManager.DoStartGame;
end;
{ @end $684090 }

{ @routine $6840A4 DScriptGetLanMode }
function DScriptGetLanMode: Integer; stdcall;
begin
  Result := Ord(DMScript.FProject.FRecordManager.FMode);
end;
{ @end $6840A4 }

{ @routine $6840B4 DScriptGetLanGameState }
function DScriptGetLanGameState: Integer; stdcall;
begin
  Result := Ord(DMScript.FProject.FRecordManager.FGameState);
end;
{ @end $6840B4 }

{ @routine $6840C8 DScriptSetLanGameState }
procedure DScriptSetLanGameState(val: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.FGameState := TXLanGameState(val);
end;
{ @end $6840C8 }

{ @routine $6840E4 DScriptLanKillClient }
procedure DScriptLanKillClient(aip: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.KillClient(aip);
end;
{ @end $6840E4 }

{ @routine $684100 DScriptGetRecordManagerGameMode }
function DScriptGetRecordManagerGameMode: Integer; stdcall;
begin
  Result := Ord(DMScript.FProject.FRecordManager.FGameMode);
end;
{ @end $684100 }

{ @routine $684114 DScriptLanSetMyNick }
procedure DScriptLanSetMyNick(const anick: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.SetMyNick(anick);
end;
{ @end $684114 }

{ @routine $684130 DScriptLanSetMyEmail }
procedure DScriptLanSetMyEmail(const aemail: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.FMyEmail := aemail;
end;
{ @end $684130 }

{ @routine $684150 DScriptLanSetMyCDKey }
procedure DScriptLanSetMyCDKey(const akey: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.FMyCDKey := akey;
end;
{ @end $684150 }

{ @routine $684170 DScriptLanSetMyCountry }
procedure DScriptLanSetMyCountry(const acountry: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.FMyCountry := acountry;
end;
{ @end $684170 }

{ @routine $684190 DScriptLanSetMyPassword }
procedure DScriptLanSetMyPassword(const apassword: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.FMyPassword := apassword;
end;
{ @end $684190 }

{ @routine $6841B0 DScriptLanSetMyProfInfo }
procedure DScriptLanSetMyProfInfo(const ainfo: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.FMyProfInfo := ainfo;
end;
{ @end $6841B0 }

{ @routine $6841D0 DScriptLanRefreshServersList }
procedure DScriptLanRefreshServersList; stdcall;
begin
  DMScript.FProject.FRecordManager.RefreshServersList;
end;
{ @end $6841D0 }

{ @routine $6841E4 DScriptLanGetServersListToParser }
procedure DScriptLanGetServersListToParser(aparserhandle: Integer); stdcall;
var
  I: Integer;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Node: TOSWParserStruct;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Node := DMScript.GetParserStructByHandle(aparserhandle);
  if Node <> nil then
  begin
    Node.Clear;
    for I := 0 to DMScript.FProject.FRecordManager.GetServersCount - 1 do
      DMScript.FProject.FRecordManager.GetServerInfo(I).WriteToParser(
        Node.AddChild('*'));
  end;
  {$ELSE}
  if DMScript.GetParserStructByHandle(aparserhandle) <> nil then
  begin
    TOSWParserStruct(PtrInt(aparserhandle)).Clear;
    for I := 0 to DMScript.FProject.FRecordManager.GetServersCount - 1 do
      DMScript.FProject.FRecordManager.GetServerInfo(I).WriteToParser(
        TOSWParserStruct(PtrInt(aparserhandle)).AddChild('*'));
  end;
  {$ENDIF}{$ELSE}
  if DMScript.GetParserStructByHandle(aparserhandle) <> nil then
  begin
    TOSWParserStruct(PtrInt(aparserhandle)).Clear;
    for I := 0 to DMScript.FProject.FRecordManager.GetServersCount - 1 do
      DMScript.FProject.FRecordManager.GetServerInfo(I).WriteToParser(
        TOSWParserStruct(PtrInt(aparserhandle)).AddChild('*'));
  end;
  {$ENDIF}
end;
{ @end $6841E4 }

{ @routine $68425C DScriptLanSrvSetMapFile }
procedure DScriptLanSrvSetMapFile(const amap: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.SrvSetMapFile(amap);
end;
{ @end $68425C }

{ @routine $684278 DScriptLanSrvSetMoney }
procedure DScriptLanSrvSetMoney(const amoney: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.SrvSetMoney(amoney);
end;
{ @end $684278 }

{ @routine $684294 DScriptLanSrvSetFogOfWarMode }
procedure DScriptLanSrvSetFogOfWarMode(const amode: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.SrvSetFogOfWarMode(amode);
end;
{ @end $684294 }

{ @routine $6842B0 DScriptLanSrvSetBattleFieldMode }
procedure DScriptLanSrvSetBattleFieldMode(const amode: Byte); stdcall;
begin
  DMScript.FProject.FRecordManager.SrvSetBattleFieldMode(amode);
end;
{ @end $6842B0 }

{ @routine $6842CC DScriptLanSrvSetClientScore }
procedure DScriptLanSrvSetClientScore(aclientid: Integer; ascore: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.SrvSetClientScore(aclientid, ascore);
end;
{ @end $6842CC }

{ @routine $6842EC DScriptLanClSetMyTeam }
procedure DScriptLanClSetMyTeam(const ateam: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.SetMyTeam(ateam);
end;
{ @end $6842EC }

{ @routine $684308 DScriptLanClSetMyScore }
procedure DScriptLanClSetMyScore(const ascore: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.SetMyScore(ascore);
end;
{ @end $684308 }

{ @routine $684324 DScriptLanCreateGame }
procedure DScriptLanCreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.FServerInfo.MaxPlayers := amaxplayers;
  DMScript.FProject.FRecordManager.FServerInfo.MapFile := amap;
  DMScript.FProject.FRecordManager.FServerInfo.GameName := agamename;
  DMScript.FProject.FRecordManager.FServerInfo.Money := 0;
  DMScript.FProject.FRecordManager.CreateGame(agamepsw);
end;
{ @end $684324 }

{ @routine $684398 DScriptLanRecreateGame }
procedure DScriptLanRecreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers: Integer; const asessionid: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.FServerInfo.MaxPlayers := amaxplayers;
  DMScript.FProject.FRecordManager.FServerInfo.MapFile := amap;
  DMScript.FProject.FRecordManager.FServerInfo.GameName := agamename;
  DMScript.FProject.FRecordManager.FServerInfo.Money := -asessionid;
  DMScript.FProject.FRecordManager.CreateGame(agamepsw);
end;
{ @end $684398 }

{ @routine $684410 DScriptLanJoinGame }
procedure DScriptLanJoinGame(const agamepsw: AnsiString; const ahost: AnsiString; bspec: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.ConnectGame(agamepsw, ahost, bspec);
end;
{ @end $684410 }

{ @routine $684434 DScriptLanPublicServerEnter }
procedure DScriptLanPublicServerEnter(const ahost: AnsiString; aport: Integer); stdcall;
begin
  {$IFDEF EDITOR}
  if GetAppParamDef('lanedit', False) then
  begin
  {$ENDIF}
    TXLan(DMScript.FProject.FRecordManager).PublicSrvReconDone;
    TXLan(DMScript.FProject.FRecordManager).PublicSrvEnter(ahost, aport);
  {$IFDEF EDITOR}
  end;
  {$ENDIF}
end;
{ @end $684434 }

{ @routine $684464 DScriptLanPublicServerLeave }
procedure DScriptLanPublicServerLeave; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvLeave;
end;
{ @end $684464 }

{ @routine $684478 DScriptLanPublicServerCloseSession }
procedure DScriptLanPublicServerCloseSession; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvCloseSession;
end;
{ @end $684478 }

{ @routine $68448C DScriptLanPublicServerWrongCloseSession }
procedure DScriptLanPublicServerWrongCloseSession; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvWrongCloseSession;
end;
{ @end $68448C }

{ @routine $6844A0 DScriptLanPublicServerUserExist }
procedure DScriptLanPublicServerUserExist(const semail: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvExistUser(semail);
end;
{ @end $6844A0 }

{ @routine $6844BC DScriptLanPublicServerForgotPassword }
procedure DScriptLanPublicServerForgotPassword(const semail: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvForgotPassword(semail);
end;
{ @end $6844BC }

{ @routine $6844D8 DScriptIsLanPublicServerMode }
function DScriptIsLanPublicServerMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.GetPublicSrvMode;
end;
{ @end $6844D8 }

{ @routine $6844EC DScriptLanPublicServerLogin }
procedure DScriptLanPublicServerLogin; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvLogin;
end;
{ @end $6844EC }

{ @routine $684500 DScriptLanPublicServerRegister }
procedure DScriptLanPublicServerRegister; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvRegister;
end;
{ @end $684500 }

{ @routine $684514 DScriptLanPublicServerClientsToParser }
procedure DScriptLanPublicServerClientsToParser(iparser: Integer); stdcall;
var
  I: Integer;
  Client: TXLanPublicServerClient;
  Node, Child: TOSWParserStruct;
begin
  Node := DMScript.GetParserStructByHandle(iparser);
  try
    if Node = nil then Exit;
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Node.Clear;
    for I := 0 to DMScript.FProject.FRecordManager.FPublicServer.GetClientsCount - 1 do
    begin
      Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(I);
      Child := Node.AddChild('*');
      Client.WriteToParser(Child);
    end;
  except
  end;
end;
{ @end $684514 }

{ @routine $6845E8 DScriptLanPublicServerSessionsToParser }
procedure DScriptLanPublicServerSessionsToParser(iparser: Integer); stdcall;
var
  Node: TOSWParserStruct;
  Session: TXLanPublicServerSession;
  I: Integer;
begin
  Node := DMScript.GetParserStructByHandle(iparser);
  try
    if Node = nil then Exit;
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Node.Clear;
    for I := 0 to DMScript.FProject.FRecordManager.FPublicServer.GetSessionsCount - 1 do
    begin
      Session := DMScript.FProject.FRecordManager.FPublicServer.GetSessionByIndex(I);
      Session.WriteToParser(Node.AddChild('*'));
    end;
  except
  end;
end;
{ @end $6845E8 }

{ @routine $6846BC DScriptLanPublicServerSendMessage }
procedure DScriptLanPublicServerSendMessage(idprivate: Integer; const smsg: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSendMessage(idprivate, smsg);
end;
{ @end $6846BC }

{ @routine $6846DC DScriptLanPublicServerSendSessionMessage }
procedure DScriptLanPublicServerSendSessionMessage(idprivate: Integer; const smsg: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSendSessionMessage(idprivate, smsg);
end;
{ @end $6846DC }

{ @routine $6846FC DScriptLanPublicServerSendSessionParser }
procedure DScriptLanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Node: TOSWParserStruct;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Node := DMScript.GetParserStructByHandle(parserhandle);
  if Node <> nil then
    DMScript.FProject.FRecordManager.PublicSrvSendSessionParser(idprivate, idparser, Node);
  {$ELSE}
  if DMScript.GetParserStructByHandle(parserhandle) <> nil then
    DMScript.FProject.FRecordManager.PublicSrvSendSessionParser(idprivate, idparser, TOSWParserStruct(PtrInt(parserhandle)));
  {$ENDIF}{$ELSE}
  if DMScript.GetParserStructByHandle(parserhandle) <> nil then
    DMScript.FProject.FRecordManager.PublicSrvSendSessionParser(idprivate, idparser, TOSWParserStruct(PtrInt(parserhandle)));
  {$ENDIF}
end;
{ @end $6846FC }

{ @routine $684730 DScriptLanPublicServerUpdateClientInfo }
procedure DScriptLanPublicServerUpdateClientInfo(idclient: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateClientInfo(idclient);
end;
{ @end $684730 }

{ @routine $68474C DScriptLanPublicServerUpdateMySessionInfo }
procedure DScriptLanPublicServerUpdateMySessionInfo; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateMySessionInfo;
end;
{ @end $68474C }

{ @routine $684760 DScriptLanPublicServerUpdateTopUsers }
procedure DScriptLanPublicServerUpdateTopUsers(acount: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateTopUsers(acount);
end;
{ @end $684760 }

{ @routine $68477C DScriptLanPublicServerUpdateInfo }
procedure DScriptLanPublicServerUpdateInfo; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateServerInfo;
end;
{ @end $68477C }

{ @routine $684790 DScriptLanPublicServerGetRegIDFrom }
function DScriptLanPublicServerGetRegIDFrom: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerGetRegIDFrom;
end;
{ @end $684790 }

{ @routine $6847A4 DScriptLanPublicServerGetRegIDTo }
function DScriptLanPublicServerGetRegIDTo: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerGetRegIDTo;
end;
{ @end $6847A4 }

{ @routine $6847B8 DScriptLanPublicServerGetRegMessage }
function DScriptLanPublicServerGetRegMessage: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerGetRegMessage;
end;
{ @end $6847B8 }

{ @routine $6847D8 DScriptLanPublicServerGetClientTeamByIndex }
function DScriptLanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer; stdcall;
var
  Client: TXLanClientInfoBase;
  PublicClient: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    PublicClient := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if PublicClient <> nil then Client := DMScript.FProject.FRecordManager.GetClientInfoByID(PublicClient.ID)
    else Client := nil;
    if Client <> nil then Result := Client.Team else Result := 0;
  except
  end;
end;
{ @end $6847D8 }

{ @routine $684870 DScriptLanPublicServerGetClientTeamByClientID }
function DScriptLanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer; stdcall;
var
  Client: TXLanClientInfoBase;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.GetClientInfoByID(aclientid);
    if Client <> nil then Result := Client.Team else Result := 0;
  except
  end;
end;
{ @end $684870 }

{ @routine $6848E8 DScriptLanPublicServerGetClientSpecByIndex }
function DScriptLanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean; stdcall;
var
  Client: TXLanClientInfoBase;
  PublicClient: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    PublicClient := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if PublicClient <> nil then Client := DMScript.FProject.FRecordManager.GetClientInfoByID(PublicClient.ID)
    else Client := nil;
    if Client <> nil then Result := Client.Spectator else Result := False;
  except
  end;
end;
{ @end $6848E8 }

{ @routine $684980 DScriptLanPublicServerGetClientSpecByClientID }
function DScriptLanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean; stdcall;
var
  Client: TXLanClientInfoBase;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.GetClientInfoByID(aclientid);
    if Client <> nil then Result := Client.Spectator else Result := False;
  except
  end;
end;
{ @end $684980 }

{ @routine $6849F8 DScriptLanPublicServerGetClientInfoToParserByIndex }
function DScriptLanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean; stdcall;
var
  Node: TOSWParserStruct;
  Client: TXLanPublicServerClient;
begin
  Result := False;
  Node := DMScript.GetParserStructByHandle(aphandle);
  try
    if Node = nil then Exit;
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then
    begin
      Result := True;
      Node.Clear;
      Client.WriteToParser(Node);
    end;
  except
  end;
end;
{ @end $6849F8 }

{ @routine $684A9C DScriptLanPublicServerGetClientInfoToParserByClientID }
function DScriptLanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall;
begin
  Result := DScriptLanPublicServerGetClientInfoToParserByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid), aphandle);
end;
{ @end $684A9C }

{ @routine $684AB8 DScriptLanPublicServerGetClientNickByIndex }
function DScriptLanPublicServerGetClientNickByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.Nick else Result := '';
  except
  end;
end;
{ @end $684AB8 }

{ @routine $684B38 DScriptLanPublicServerGetClientNickByClientID }
function DScriptLanPublicServerGetClientNickByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  Result := DScriptLanPublicServerGetClientNickByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $684B38 }

{ @routine $684B54 DScriptLanPublicServerGetClientCountryByIndex }
function DScriptLanPublicServerGetClientCountryByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.Country else Result := '';
  except
  end;
end;
{ @end $684B54 }

{ @routine $684BD4 DScriptLanPublicServerGetClientCountryByClientID }
function DScriptLanPublicServerGetClientCountryByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  Result := DScriptLanPublicServerGetClientCountryByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $684BD4 }

{ @routine $684BF0 DScriptLanPublicServerGetClientIDByIndex }
function DScriptLanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.ID else Result := 0;
  except
  end;
end;
{ @end $684BF0 }

{ @routine $684C6C DScriptLanPublicServerGetClientScoreByIndex }
function DScriptLanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.Score else Result := 0;
  except
  end;
end;
{ @end $684C6C }

{ @routine $684CE8 DScriptLanPublicServerGetClientScoreByClientID }
function DScriptLanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer; stdcall;
begin
  Result := DScriptLanPublicServerGetClientScoreByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $684CE8 }

{ @routine $684D00 DScriptLanPublicServerGetClientStatesByIndex }
procedure DScriptLanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: Boolean); stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then
    begin
      online := scsOnline in Client.States;
      session := scsSession in Client.States;
      master := scsMaster in Client.States;
      played := scsPlayed in Client.States;
    end else
    begin
      online := False;
      session := False;
      master := False;
      played := False;
    end;
  except
  end;
end;
{ @end $684D00 }

{ @routine $684DA8 DScriptLanPublicServerGetClientStatesByClientID }
procedure DScriptLanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: Boolean); stdcall;
begin
  DScriptLanPublicServerGetClientStatesByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid), online, session, master, played);
end;
{ @end $684DA8 }

{ @routine $684DD0 DScriptLanPublicServerGetClientGamesPlayedByIndex }
function DScriptLanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.GamesPlayed else Result := 0;
  except
  end;
end;
{ @end $684DD0 }

{ @routine $684E4C DScriptLanPublicServerGetClientGamesPlayedByClientID }
function DScriptLanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer; stdcall;
begin
  Result := DScriptLanPublicServerGetClientGamesPlayedByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $684E4C }

{ @routine $684E64 DScriptLanPublicServerGetClientGamesWinByIndex }
function DScriptLanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.GamesWin else Result := 0;
  except
  end;
end;
{ @end $684E64 }

{ @routine $684EE0 DScriptLanPublicServerGetClientGamesWinByClientID }
function DScriptLanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer; stdcall;
begin
  Result := DScriptLanPublicServerGetClientGamesWinByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $684EE0 }

{ @routine $684EF8 DScriptLanPublicServerGetClientLastGamePlayedByIndex }
function DScriptLanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := TimeToStr(Client.LastGame) else Result := '';
  except
  end;
end;
{ @end $684EF8 }

{ @routine $684F7C DScriptLanPublicServerGetClientLastGamePlayedByClientID }
function DScriptLanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  Result := DScriptLanPublicServerGetClientLastGamePlayedByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $684F7C }

{ @routine $684F98 DScriptLanPublicServerGetClientInfoByIndex }
function DScriptLanPublicServerGetClientInfoByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Client.Info else Result := '';
  except
  end;
end;
{ @end $684F98 }

{ @routine $685018 DScriptLanPublicServerGetClientInfoByClientID }
function DScriptLanPublicServerGetClientInfoByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  Result := DScriptLanPublicServerGetClientInfoByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $685018 }

{ @routine $685034 DScriptLanPublicServerGetClientPingtimeByIndex }
function DScriptLanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer; stdcall;
var
  Client: TXLanPublicServerClient;
begin
  try
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Client := DMScript.FProject.FRecordManager.FPublicServer.GetClientByIndex(aclientindex);
    if Client <> nil then Result := Round(Client.PingTime * 86400000) else Result := 0;
  except
  end;
end;
{ @end $685034 }

{ @routine $6850C4 DScriptLanPublicServerGetClientPingtimeByClientID }
function DScriptLanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer; stdcall;
begin
  Result := DScriptLanPublicServerGetClientPingtimeByIndex(DScriptLanPublicServerGetClientIndexByClientID(aclientid));
end;
{ @end $6850C4 }

{ @routine $6850DC DScriptLanPublicServerGetSessionInfoToParserByIndex }
function DScriptLanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean; stdcall;
var
  Node: TOSWParserStruct;
  Session: TXLanPublicServerSession;
begin
  Result := False;
  Node := DMScript.GetParserStructByHandle(aphandle);
  try
    if Node = nil then Exit;
    if not DMScript.FProject.FRecordManager.GetPublicSrvMode then Exit;
    Session := DMScript.FProject.FRecordManager.FPublicServer.GetSessionByIndex(asessionindex);
    if Session <> nil then
    begin
      Result := True;
      Node.Clear;
      Session.WriteToParser(Node);
    end;
  except
  end;
end;
{ @end $6850DC }

{ @routine $685180 DScriptLanPublicServerGetSessionInfoToParserByClientID }
function DScriptLanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall;
begin
  Result := DScriptLanPublicServerGetSessionInfoToParserByIndex(DScriptLanPublicServerGetSessionIndexByClientID(aclientid), aphandle);
end;
{ @end $685180 }

{ @routine $68519C DScriptLanPublicServerProfScore }
function DScriptLanPublicServerProfScore: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerProfScore;
end;
{ @end $68519C }

{ @routine $6851B0 DScriptLanPublicServerProfCountry }
function DScriptLanPublicServerProfCountry: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FMyCountry;
end;
{ @end $6851B0 }

{ @routine $6851D0 DScriptLanPublicServerProfGamesPlayed }
function DScriptLanPublicServerProfGamesPlayed: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerProfGamesPlayed;
end;
{ @end $6851D0 }

{ @routine $6851E4 DScriptLanPublicServerProfGamesWin }
function DScriptLanPublicServerProfGamesWin: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerProfGamesWin;
end;
{ @end $6851E4 }

{ @routine $6851F8 DScriptLanPublicServerProfLastGameTime }
function DScriptLanPublicServerProfLastGameTime: AnsiString; stdcall;
begin
  Result := TimeToStr(DMScript.FProject.FRecordManager.FPublicServerProfLastGame);
end;
{ @end $6851F8 }

{ @routine $685220 DScriptLanPublicServerProfInfo }
function DScriptLanPublicServerProfInfo: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FMyProfInfo;
end;
{ @end $685220 }

{ @routine $685240 DScriptLanPublicServerGetClientsCount }
function DScriptLanPublicServerGetClientsCount: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.GetPublicSrvMode then
    Result := DMScript.FProject.FRecordManager.FPublicServer.GetClientsCount
  else Result := 0;
end;
{ @end $685240 }

{ @routine $68526C DScriptLanPublicServerGetSessionsCount }
function DScriptLanPublicServerGetSessionsCount: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.GetPublicSrvMode then
    Result := DMScript.FProject.FRecordManager.FPublicServer.GetSessionsCount
  else Result := 0;
end;
{ @end $68526C }

{ @routine $685298 DScriptLanPublicServerGetClientIndexByClientID }
function DScriptLanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.GetPublicSrvMode then
    Result := DMScript.FProject.FRecordManager.FPublicServer.ClientIndexByClientID(aclientid)
  else Result := -1;
end;
{ @end $685298 }

{ @routine $6852D0 DScriptLanPublicServerGetClientIndexByClientNick }
function DScriptLanPublicServerGetClientIndexByClientNick(const anick: AnsiString): Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.GetPublicSrvMode then
    Result := DMScript.FProject.FRecordManager.FPublicServer.ClientIndexByClientNick(anick)
  else Result := -1;
end;
{ @end $6852D0 }

{ @routine $685308 DScriptLanPublicServerGetSessionIndexByClientID }
function DScriptLanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.GetPublicSrvMode then
    Result := DMScript.FProject.FRecordManager.FPublicServer.SessionIndexByClientID(aclientid)
  else Result := -1;
end;
{ @end $685308 }

{ @routine $685340 DScriptLanLockServer }
procedure DScriptLanLockServer; stdcall;
begin
  DMScript.FProject.FRecordManager.LockServer;
end;
{ @end $685340 }

{ @routine $685354 DScriptLanTerminateGame }
procedure DScriptLanTerminateGame; stdcall;
begin
  TXLan(DMScript.FProject.FRecordManager).TerminateGame(0);
end;
{ @end $685354 }

{ @routine $685368 DScriptLanShutdown }
procedure DScriptLanShutdown; stdcall;
begin
  TXLan(DMScript.FProject.FRecordManager).ShutDown(0);
end;
{ @end $685368 }

{ @routine $68537C DScriptLanMyInfoHost }
function DScriptLanMyInfoHost: AnsiString; stdcall;
begin
  Result := LocalHost;
end;
{ @end $68537C }

{ @routine $68538C DScriptLanMyInfoIP }
function DScriptLanMyInfoIP: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.GetMyIPAddress;
end;
{ @end $68538C }

{ @routine $6853A0 DScriptLanMyInfoID }
function DScriptLanMyInfoID: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FMyInfoID;
end;
{ @end $6853A0 }

{ @routine $6853B4 DScriptLanMyInfoSpec }
function DScriptLanMyInfoSpec: Boolean; stdcall;
begin
  Result := (DMScript.FProject.FRecordManager.FMode <> lmNone) and
    DMScript.FProject.FRecordManager.GetLanMyClientInfo.Spectator;
end;
{ @end $6853B4 }

{ @routine $6853E4 DScriptLanMyInfoName }
function DScriptLanMyInfoName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FMyInfoName;
end;
{ @end $6853E4 }

{ @routine $685404 DScriptLanMyInfoPlayer }
function DScriptLanMyInfoPlayer: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.GetLanMyClientInfo.Name;
end;
{ @end $685404 }

{ @routine $685428 DScriptLanGetServerInfoToParser }
function DScriptLanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean; stdcall;
var
  Written: Boolean;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Node: TOSWParserStruct;
  {$ENDIF}{$ENDIF}
begin
  Written := False;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Node := DMScript.GetParserStructByHandle(aparserhandle);
  if Node <> nil then
  begin
    Node.Clear;
    if aip = DMScript.FProject.FRecordManager.FServerInfo.ID then
    begin
      DMScript.FProject.FRecordManager.FServerInfo.WriteToParser(Node);
      Written := True;
    end
    else if DMScript.FProject.FRecordManager.GetServerInfoByID(aip) <> nil then
    begin
      DMScript.FProject.FRecordManager.GetServerInfoByID(aip).WriteToParser(Node);
      Written := True;
    end;
  end;
  {$ELSE}
  if DMScript.GetParserStructByHandle(aparserhandle) <> nil then
  begin
    with TOSWParserStruct(PtrInt(aparserhandle)) do
    begin
      Clear;
      if aip = DMScript.FProject.FRecordManager.FServerInfo.ID then
      begin
        DMScript.FProject.FRecordManager.FServerInfo.WriteToParser(TOSWParserStruct(PtrInt(aparserhandle)));
        Written := True;
      end
      else if DMScript.FProject.FRecordManager.GetServerInfoByID(aip) <> nil then
      begin
        DMScript.FProject.FRecordManager.GetServerInfoByID(aip).WriteToParser(TOSWParserStruct(PtrInt(aparserhandle)));
        Written := True;
      end;
    end;
  end;
  {$ENDIF}{$ELSE}
  if DMScript.GetParserStructByHandle(aparserhandle) <> nil then
  begin
    with TOSWParserStruct(PtrInt(aparserhandle)) do
    begin
      Clear;
      if aip = DMScript.FProject.FRecordManager.FServerInfo.ID then
      begin
        DMScript.FProject.FRecordManager.FServerInfo.WriteToParser(TOSWParserStruct(PtrInt(aparserhandle)));
        Written := True;
      end
      else if DMScript.FProject.FRecordManager.GetServerInfoByID(aip) <> nil then
      begin
        DMScript.FProject.FRecordManager.GetServerInfoByID(aip).WriteToParser(TOSWParserStruct(PtrInt(aparserhandle)));
        Written := True;
      end;
    end;
  end;
  {$ENDIF}
  Result := Written;
end;
{ @end $685428 }

{ @routine $6854B8 DScriptLanIpToString }
function DScriptLanIpToString(aip: Integer): AnsiString; stdcall;
begin
  Result := IPIntToStr(aip);
end;
{ @end $6854B8 }

{ @routine $6854CC DScriptLanIpToInt }
function DScriptLanIpToInt(const aip: AnsiString): Integer; stdcall;
begin
  Result := IPStrToInt(aip);
end;
{ @end $6854CC }

{ @routine $6854DC DScriptLanGetClientsCount }
function DScriptLanGetClientsCount: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.FMode <> lmNone then
    Result := DMScript.FProject.FRecordManager.GetClientsCount
  else
    Result := 0;
end;
{ @end $6854DC }

{ @routine $685504 DScriptLanGetClientIDByIndex }
function DScriptLanGetClientIDByIndex(aindex: Integer): Integer; stdcall;
begin
  if Cardinal(aindex) < DMScript.FProject.FRecordManager.GetClientsCount then
    Result := DMScript.FProject.FRecordManager.GetClientInfo(aindex).ID
  else Result := 0;
end;
{ @end $685504 }

{ @routine $685554 DScriptLanGetClientHostByIndex }
function DScriptLanGetClientHostByIndex(aindex: Integer): AnsiString; stdcall;
begin
  if Cardinal(aindex) < DMScript.FProject.FRecordManager.GetClientsCount then
    Result := DMScript.FProject.FRecordManager.GetClientInfo(aindex).Nick
  else Result := '';
end;
{ @end $685554 }

{ @routine $6855B4 DScriptLanGetClientNameByIndex }
function DScriptLanGetClientNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  if Cardinal(aindex) < DMScript.FProject.FRecordManager.GetClientsCount then
    Result := DMScript.FProject.FRecordManager.GetClientInfo(aindex).Nick
  else Result := '';
end;
{ @end $6855B4 }

{ @routine $685614 DScriptLanGetClientSpecByIndex }
function DScriptLanGetClientSpecByIndex(aindex: Integer): Boolean; stdcall;
begin
  if Cardinal(aindex) < DMScript.FProject.FRecordManager.GetClientsCount then
    Result := DMScript.FProject.FRecordManager.GetClientInfo(aindex).Spectator
  else Result := False;
end;
{ @end $685614 }

{ @routine $685664 DScriptLanGetClientIndexByID }
function DScriptLanGetClientIndexByID(aid: Integer): Integer; stdcall;
begin
  for Result := DMScript.FProject.FRecordManager.GetClientsCount - 1 downto 0 do
    if DMScript.FProject.FRecordManager.GetClientInfo(Result).ID = aid then Exit;
  Result := -1;
end;
{ @end $685664 }

{ @routine $6856AC DScriptLanGetClientPlayerNameByIndex }
function DScriptLanGetClientPlayerNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  if Cardinal(aindex) < DMScript.FProject.FRecordManager.GetClientsCount then
    Result := DMScript.FProject.FRecordManager.GetClientInfo(aindex).Name
  else Result := '';
end;
{ @end $6856AC }

{ @routine $68570C DScriptLanSetClientPlayerNameByIndex }
procedure DScriptLanSetClientPlayerNameByIndex(aindex: Integer; const aname: AnsiString); stdcall;
begin
  if Cardinal(aindex) < DMScript.FProject.FRecordManager.GetClientsCount then
    DMScript.FProject.FRecordManager.GetClientInfo(aindex).Name := aname;
end;
{ @end $68570C }

{ @routine $685760 DScriptLanSendParser }
procedure DScriptLanSendParser(const aid: Integer; const aparserhandle: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Node: TOSWParserStruct;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Node := DMScript.GetParserStructByHandle(aparserhandle);
  if Node <> nil then
    DMScript.FProject.FRecordManager.SendParser(aid, Node);
  {$ELSE}
  if DMScript.GetParserStructByHandle(aparserhandle) <> nil then
    DMScript.FProject.FRecordManager.SendParser(aid, TOSWParserStruct(PtrInt(aparserhandle)));
  {$ENDIF}{$ELSE}
  if DMScript.GetParserStructByHandle(aparserhandle) <> nil then
    DMScript.FProject.FRecordManager.SendParser(aid, TOSWParserStruct(PtrInt(aparserhandle)));
  {$ENDIF}
end;
{ @end $685760 }

{ @routine $685794 DScriptLanSelectParser }
function DScriptLanSelectParser: Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FProject.FRecordManager.FSelectParser;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(DMScript.FActiveParser);
  {$ELSE}
  Result := PtrInt(DMScript.FActiveParser);
  {$ENDIF}{$ELSE}
  Result := PtrInt(DMScript.FActiveParser);
  {$ENDIF}
end;
{ @end $685794 }

{ @routine $6857B8 DScriptLanGetParserID }
function DScriptLanGetParserID: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FParserID;
end;
{ @end $6857B8 }

{ @routine $6857C8 DScriptGetRecordEnabled }
function DScriptGetRecordEnabled: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FRecordEnabled;
end;
{ @end $6857C8 }

{ @routine $6857DC DScriptSetRecordEnabled }
procedure DScriptSetRecordEnabled(const val: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.FRecordEnabled := val;
end;
{ @end $6857DC }

{ @routine $6857F8 DScriptGetRecordInitializeEnabled }
function DScriptGetRecordInitializeEnabled: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FRecordInitializeEnabled;
end;
{ @end $6857F8 }

{ @routine $68580C DScriptSetRecordInitializeEnabled }
procedure DScriptSetRecordInitializeEnabled(const val: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.FRecordInitializeEnabled := val;
end;
{ @end $68580C }

{ @routine $685828 DScriptGetRecordGroupEnabled }
function DScriptGetRecordGroupEnabled: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FRecordGroupEnabled;
end;
{ @end $685828 }

{ @routine $68583C DScriptSetRecordGroupEnabled }
procedure DScriptSetRecordGroupEnabled(const val: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.FRecordGroupEnabled := val;
end;
{ @end $68583C }

{ @routine $685858 DScriptRecordSynchBegin }
procedure DScriptRecordSynchBegin; stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordBeginSynch(DMScript.FCurrentStateMachine);
end;
{ @end $685858 }

{ @routine $685874 DScriptRecordSynchBeginByHandle }
procedure DScriptRecordSynchBeginByHandle(handle: Integer); stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
  Player: TXPlayer;
begin
  Group := DMScript.GetGroupByHandle(handle);
  if Group <> nil then
    DMScript.FProject.FRecordManager.ActionRecordBeginSynch(Group.FStateMachine)
  else
  begin
    Obj := DMScript.GetGameObjectByHandle(handle);
    if Obj <> nil then
      DMScript.FProject.FRecordManager.ActionRecordBeginSynch(Obj.GetStateMachine)
    else
    begin
      Player := DMScript.GetPlayerByHandle(handle);
      if Player <> nil then DMScript.FProject.FRecordManager.ActionRecordBeginSynch(Player.FStateMachine);
    end;
  end;
end;
{ @end $685874 }

{ @routine $6858FC DScriptRecordSynchBeginGUI }
procedure DScriptRecordSynchBeginGUI; stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordBeginSynch(DMScript.FProject.GetGuiBaseControl.FStateMachine);
end;
{ @end $6858FC }

{ @routine $685924 DScriptRecordSynchBeginMAP }
procedure DScriptRecordSynchBeginMAP; stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordBeginSynch(DMScript.FProject.FMap.StateMachine);
end;
{ @end $685924 }

{ @routine $685948 DScriptRecordSynchEnd }
procedure DScriptRecordSynchEnd; stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordEndSynch;
end;
{ @end $685948 }

{ @routine $68595C DScriptRecordSynchState }
procedure DScriptRecordSynchState(const name: AnsiString); stdcall;
var
  Index: Integer;
begin
  if name = '' then Index := DMScript.FCurrentStateMachine.FCurrentStateIndex
  else Index := DMScript.FCurrentStateMachine.IndexOfState(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchState(Index);
end;
{ @end $68595C }

{ @routine $68599C DScriptRecordSynchStackIntByIndex }
procedure DScriptRecordSynchStackIntByIndex(index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchStackInt(index, False);
end;
{ @end $68599C }

{ @routine $6859B8 DScriptRecordSynchStackIntByIndexTestChanges }
procedure DScriptRecordSynchStackIntByIndexTestChanges(index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchStackInt(index, True);
end;
{ @end $6859B8 }

{ @routine $6859D4 DScriptRecordSynchStackFloatByIndex }
procedure DScriptRecordSynchStackFloatByIndex(index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchStackFloat(index, False);
end;
{ @end $6859D4 }

{ @routine $6859F0 DScriptRecordSynchStackFloatByIndexTestChanges }
procedure DScriptRecordSynchStackFloatByIndexTestChanges(index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchStackFloat(index, True);
end;
{ @end $6859F0 }

{ @routine $685A0C DScriptRecordSynchStackStringByIndex }
procedure DScriptRecordSynchStackStringByIndex(index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchStackString(index, False);
end;
{ @end $685A0C }

{ @routine $685A28 DScriptRecordSynchStackStringByIndexTestChanges }
procedure DScriptRecordSynchStackStringByIndexTestChanges(index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchStackString(index, True);
end;
{ @end $685A28 }

{ @routine $685A44 DScriptRecordSynchStackIntByName }
procedure DScriptRecordSynchStackIntByName(const name: AnsiString); stdcall;
var
  StackIndex: Integer;
begin
  StackIndex := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchStackInt(StackIndex, False);
end;
{ @end $685A44 }

{ @routine $685A78 DScriptRecordSynchStackIntByNameTestChanges }
procedure DScriptRecordSynchStackIntByNameTestChanges(const name: AnsiString); stdcall;
var
  StackIndex: Integer;
begin
  StackIndex := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchStackInt(StackIndex, True);
end;
{ @end $685A78 }

{ @routine $685AAC DScriptRecordSynchStackFloatByName }
procedure DScriptRecordSynchStackFloatByName(const name: AnsiString); stdcall;
var
  StackIndex: Integer;
begin
  StackIndex := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchStackFloat(StackIndex, False);
end;
{ @end $685AAC }

{ @routine $685AE0 DScriptRecordSynchStackFloatByNameTestChanges }
procedure DScriptRecordSynchStackFloatByNameTestChanges(const name: AnsiString); stdcall;
var
  StackIndex: Integer;
begin
  StackIndex := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchStackFloat(StackIndex, True);
end;
{ @end $685AE0 }

{ @routine $685B14 DScriptRecordSynchStackStringByName }
procedure DScriptRecordSynchStackStringByName(const name: AnsiString); stdcall;
var
  StackIndex: Integer;
begin
  StackIndex := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchStackString(StackIndex, False);
end;
{ @end $685B14 }

{ @routine $685B48 DScriptRecordSynchStackStringByNameTestChanges }
procedure DScriptRecordSynchStackStringByNameTestChanges(const name: AnsiString); stdcall;
var
  StackIndex: Integer;
begin
  StackIndex := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
  DMScript.FProject.FRecordManager.ActionRecordSynchStackString(StackIndex, True);
end;
{ @end $685B48 }

{ @routine $685B7C DScriptRecordSynchIntRegister }
procedure DScriptRecordSynchIntRegister(const index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchRegisterInt(index);
end;
{ @end $685B7C }

{ @routine $685B98 DScriptRecordSynchFloatRegister }
procedure DScriptRecordSynchFloatRegister(const index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchRegisterFloat(index);
end;
{ @end $685B98 }

{ @routine $685BB4 DScriptRecordSynchStringRegister }
procedure DScriptRecordSynchStringRegister(const index: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordSynchRegisterString(index);
end;
{ @end $685BB4 }

{ @routine $685BD0 DScriptLanGetSendDataThreadCount }
function DScriptLanGetSendDataThreadCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FUpdateThread.GetDataListCount;
end;
{ @end $685BD0 }

{ @routine $685BE8 DScriptLanSetSendDataThreadDeltaPriority }
procedure DScriptLanSetSendDataThreadDeltaPriority(const deltapriority: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.FUpdateThread.PriorityQueueScale := deltapriority;
end;
{ @end $685BE8 }

{ @routine $685C08 DScriptLanGetSendDataThreadEnabled }
function DScriptLanGetSendDataThreadEnabled: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FSendDataThreadEnabled;
end;
{ @end $685C08 }

{ @routine $685C1C DScriptLanSetSendDataThreadEnabled }
procedure DScriptLanSetSendDataThreadEnabled(const threadsenabled: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.FSendDataThreadEnabled := {$IFDEF LINUX}False{$ELSE}threadsenabled{$ENDIF};
end;
{ @end $685C1C }

{ @routine $685C38 DScriptRecordCustomBegin }
function DScriptRecordCustomBegin(const state: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(DMScript.FCurrentStateMachine,
    DMScript.FCurrentStateMachine.IndexOfState(state));
end;
{ @end $685C38 }

{ @routine $685C6C DScriptRecordCustomBeginTagObject }
function DScriptRecordCustomBeginTagObject(const taghnd: Integer; const state: AnsiString): Boolean; stdcall;
var
  Target: TObject;
  // The game-object and player branches discard the recording result.
begin
  Target := DMScript.GetGroupByHandle(taghnd);
  if Target <> nil then
  begin
    with TXGroup(Target) do
      Result := DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(FStateMachine, FStateMachine.IndexOfState(state));
    Exit;
  end;
  Target := DMScript.GetGameObjectByHandle(taghnd);
  if Target <> nil then
  begin
    with TXGameObject(Target) do
      DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(GetStateMachine, GetStateMachine.IndexOfState(state));
    Exit;
  end;
  Target := DMScript.GetPlayerByHandle(taghnd);
  if Target <> nil then
  begin
    with TXPlayer(Target) do
      DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(FStateMachine, FStateMachine.IndexOfState(state));
  end
  else Result := False;
end;
{ @end $685C6C }

{ @routine $685D34 DScriptRecordCustomBeginStateMachine }
function DScriptRecordCustomBeginStateMachine(const smhnd: Integer; const state: AnsiString): Boolean; stdcall;
var
  Machine: TXStateMachine;
begin
  Machine := DMScript.GetStateMachineByHandle(smhnd);
  if Machine <> nil then
    Result := DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(Machine, Machine.IndexOfState(state))
  else Result := False;
end;
{ @end $685D34 }

{ @routine $685D74 DScriptRecordCustomBeginGUI }
function DScriptRecordCustomBeginGUI(const state: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(DMScript.FProject.GetGuiBaseControl.FStateMachine,
    DMScript.FProject.GetGuiBaseControl.FStateMachine.IndexOfState(state));
end;
{ @end $685D74 }

{ @routine $685DC0 DScriptRecordCustomBeginMap }
function DScriptRecordCustomBeginMap(const state: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.ActionRecordBeginCustomPackage(DMScript.FProject.FMap.StateMachine,
    DMScript.FProject.FMap.StateMachine.IndexOfState(state));
end;
{ @end $685DC0 }

{ @routine $685E00 DScriptRecordCustomEnd }
procedure DScriptRecordCustomEnd; stdcall;
begin
  DMScript.FProject.FRecordManager.ActionRecordEndCustomPackage;
end;
{ @end $685E00 }

{ @routine $685E14 DScriptRecordCustomWriteBeginBitFields }
function DScriptRecordCustomWriteBeginBitFields: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.BeginWriteBitFields
  else
    Result := False;
end;
{ @end $685E14 }

{ @routine $685E44 DScriptRecordCustomWriteBit }
function DScriptRecordCustomWriteBit(const value: Boolean): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteBit(value)
  else
    Result := False;
end;
{ @end $685E44 }

{ @routine $685E7C DScriptRecordCustomWriteEndBitFields }
function DScriptRecordCustomWriteEndBitFields: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.EndWriteBitFields
  else
    Result := False;
end;
{ @end $685E7C }

{ @routine $685EAC DScriptRecordCustomWriteString }
function DScriptRecordCustomWriteString(const value: AnsiString): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteString(value)
  else
    Result := False;
end;
{ @end $685EAC }

{ @routine $685EE4 DScriptRecordCustomWriteShortString }
function DScriptRecordCustomWriteShortString(const value: AnsiString): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteShortString(value)
  else
    Result := False;
end;
{ @end $685EE4 }

{ @routine $685F1C DScriptRecordCustomWriteInteger }
function DScriptRecordCustomWriteInteger(const value: Integer): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteInteger(value)
  else
    Result := False;
end;
{ @end $685F1C }

{ @routine $685F54 DScriptRecordCustomWriteInt24 }
function DScriptRecordCustomWriteInt24(const value: Integer): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteInt24(value)
  else
    Result := False;
end;
{ @end $685F54 }

{ @routine $685F8C DScriptRecordCustomWriteSmallInt }
function DScriptRecordCustomWriteSmallInt(const value: SmallInt): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteSmallInt(value)
  else
    Result := False;
end;
{ @end $685F8C }

{ @routine $685FC8 DScriptRecordCustomWriteWord }
function DScriptRecordCustomWriteWord(const value: Word): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteWord(value)
  else
    Result := False;
end;
{ @end $685FC8 }

{ @routine $686004 DScriptRecordCustomWriteByte }
function DScriptRecordCustomWriteByte(const value: Byte): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteByte(value)
  else
    Result := False;
end;
{ @end $686004 }

{ @routine $68603C DScriptRecordCustomWriteBoolean }
function DScriptRecordCustomWriteBoolean(const value: Boolean): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteBoolean(value)
  else
    Result := False;
end;
{ @end $68603C }

{ @routine $686074 DScriptRecordCustomWriteFloat }
function DScriptRecordCustomWriteFloat(const value: Single): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteFloat(value)
  else
    Result := False;
end;
{ @end $686074 }

{ @routine $6860AC DScriptRecordCustomWritePackedFloat }
function DScriptRecordCustomWritePackedFloat(const value, minfloat, maxfloat: Single): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WritePackedFloat(value, minfloat, maxfloat)
  else
    Result := False;
end;
{ @end $6860AC }

{ @routine $6860EC DScriptRecordCustomWriteBuffer }
function DScriptRecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.WriteBuffer(buff, buffsize)
  else
    Result := False;
end;
{ @end $6860EC }

{ @routine $686128 DScriptRecordCustomBeginReadBitFields }
function DScriptRecordCustomBeginReadBitFields: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.BeginReadBitFields
  else
    Result := False;
end;
{ @end $686128 }

{ @routine $686158 DScriptRecordCustomReadBit }
function DScriptRecordCustomReadBit: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadBit
  else
    Result := False;
end;
{ @end $686158 }

{ @routine $686188 DScriptRecordCustomEndReadBitFields }
function DScriptRecordCustomEndReadBitFields: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.EndReadBitFields
  else
    Result := False;
end;
{ @end $686188 }

{ @routine $6861B8 DScriptRecordCustomReadString }
function DScriptRecordCustomReadString: AnsiString; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadString
  else
    Result := '';
end;
{ @end $6861B8 }

{ @routine $6861FC DScriptRecordCustomReadShortString }
function DScriptRecordCustomReadShortString: AnsiString; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadShortString
  else
    Result := '';
end;
{ @end $6861FC }

{ @routine $686240 DScriptRecordCustomReadInteger }
function DScriptRecordCustomReadInteger: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadInteger
  else
    Result := 0;
end;
{ @end $686240 }

{ @routine $686270 DScriptRecordCustomReadInt24 }
function DScriptRecordCustomReadInt24: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadInt24
  else
    Result := 0;
end;
{ @end $686270 }

{ @routine $6862A0 DScriptRecordCustomReadSmallInt }
function DScriptRecordCustomReadSmallInt: SmallInt; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadSmallInt
  else
    Result := 0;
end;
{ @end $6862A0 }

{ @routine $6862D0 DScriptRecordCustomReadWord }
function DScriptRecordCustomReadWord: Word; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadWord
  else
    Result := 0;
end;
{ @end $6862D0 }

{ @routine $686300 DScriptRecordCustomReadByte }
function DScriptRecordCustomReadByte: Byte; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadByte
  else
    Result := 0;
end;
{ @end $686300 }

{ @routine $686330 DScriptRecordCustomReadBoolean }
function DScriptRecordCustomReadBoolean: Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadBoolean
  else
    Result := False;
end;
{ @end $686330 }

{ @routine $686360 DScriptRecordCustomReadFloat }
function DScriptRecordCustomReadFloat: Single; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadFloat
  else
    Result := 0.0;
end;
{ @end $686360 }

{ @routine $68639C DScriptRecordCustomReadPackedFloat }
function DScriptRecordCustomReadPackedFloat(const minfloat, maxfloat: Single): Single; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadPackedSingle(minfloat, maxfloat)
  else
    Result := 0.0;
end;
{ @end $68639C }

{ @routine $6863E4 DScriptRecordCustomReadBuffer }
function DScriptRecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.ReadBuffer(buff, buffsize)
  else
    Result := False;
end;
{ @end $6863E4 }

{ @routine $686420 DScriptRecordCustomGetReadPackageSize }
function DScriptRecordCustomGetReadPackageSize: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomReader <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomReader.GetSize
  else
    Result := 0;
end;
{ @end $686420 }

{ @routine $686450 DScriptRecordCustomGetWritePackageSize }
function DScriptRecordCustomGetWritePackageSize: Integer; stdcall;
begin
  if DMScript.FProject.FRecordManager.FCustomWriter <> nil then
    Result := DMScript.FProject.FRecordManager.FCustomWriter.GetSize
  else
    Result := 0;
end;
{ @end $686450 }

{ @routine $686480 DScriptLanSetNoDelayOption }
procedure DScriptLanSetNoDelayOption(opt: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.SetNoDelayOption(opt);
end;
{ @end $686480 }

{ @routine $68649C DScriptLanGetNoDelayOption }
function DScriptLanGetNoDelayOption: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FNoDelayOption;
end;
{ @end $68649C }

{ @routine $6864B0 DScriptLanSetCustErrHandler }
procedure DScriptLanSetCustErrHandler(val: Boolean); stdcall;
begin
  DMScript.FProject.FRecordManager.FCustErrHandler := val;
end;
{ @end $6864B0 }

{ @routine $6864CC DScriptLanGetCustErrHandler }
function DScriptLanGetCustErrHandler: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FCustErrHandler;
end;
{ @end $6864CC }

{ @routine $6864E0 DScriptLanGetCustErrEvent }
function DScriptLanGetCustErrEvent: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FCustErrEvent;
end;
{ @end $6864E0 }

{ @routine $6864F4 DScriptLanSetCustErrCode }
procedure DScriptLanSetCustErrCode(val: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.FCustErrCode := val;
end;
{ @end $6864F4 }

{ @routine $686510 DScriptLanGetCustErrCode }
function DScriptLanGetCustErrCode: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FCustErrCode;
end;
{ @end $686510 }

{ @routine $686524 DScriptLanSetOptimizedPackage }
procedure DScriptLanSetOptimizedPackage(val: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.FOptimizedPackage := val;
end;
{ @end $686524 }

{ @routine $686540 DScriptLanGetOptimizedPackage }
function DScriptLanGetOptimizedPackage: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FOptimizedPackage;
end;
{ @end $686540 }

{ @routine $686554 DScriptLanSetOptimizedPackageDef }
procedure DScriptLanSetOptimizedPackageDef(val: Integer); stdcall;
begin
  cDefOptimizedPackage := val;
end;
{ @end $686554 }

{ @routine $686568 DScriptLanGetOptimizedPackageDef }
function DScriptLanGetOptimizedPackageDef: Integer; stdcall;
begin
  Result := cDefOptimizedPackage;
end;
{ @end $686568 }

{ @routine $686570 DScriptLanSetOptimizedMinMaxFloat }
procedure DScriptLanSetOptimizedMinMaxFloat(min: Single; max: Single); stdcall;
begin
  DMScript.FProject.FRecordManager.FPackedMinimum := min;
  DMScript.FProject.FRecordManager.FPackedMaximum := max;
end;
{ @end $686570 }

{ @routine $6865A0 DScriptLanGetOptimizedMinMaxFloat }
procedure DScriptLanGetOptimizedMinMaxFloat(var min: Single; var max: Single); stdcall;
begin
  min := DMScript.FProject.FRecordManager.FPackedMinimum;
  max := DMScript.FProject.FRecordManager.FPackedMaximum;
end;
{ @end $6865A0 }

{ @routine $6865D4 DScriptLanSetOptimizedMinMaxFloatDef }
procedure DScriptLanSetOptimizedMinMaxFloatDef(min, max: Single); stdcall;
begin
  cDefOptimizedMinFloat := min;
  cDefOptimizedMaxFloat := max;
end;
{ @end $6865D4 }

{ @routine $6865F0 DScriptLanGetOptimizedMinMaxFloatDef }
procedure DScriptLanGetOptimizedMinMaxFloatDef(var min, max: Single); stdcall;
begin
  min := cDefOptimizedMinFloat;
  max := cDefOptimizedMaxFloat;
end;
{ @end $6865F0 }

{ @routine $686610 DScriptRecordPackagesCount }
function DScriptRecordPackagesCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FRecordPackages.Count;
end;
{ @end $686610 }

{ @routine $686628 DScriptRecordPackagesCursor }
function DScriptRecordPackagesCursor: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FRecordPackagesCursor;
end;
{ @end $686628 }

{ @routine $68663C DScriptRecordPackagesSize }
function DScriptRecordPackagesSize(cursor: Integer): Integer; stdcall;
begin
  if (DMScript.FProject.FRecordManager.GetRecordPackage(cursor) <> nil) then
  begin
    Result := DMScript.FProject.FRecordManager.GetRecordPackage(cursor).GetSize;
    Exit;
  end
  else
  begin
    Result := 0;
    Exit;
  end;
end;
{ @end $68663C }

{ @routine $68667C DScriptRecordPackagesTotalSize }
function DScriptRecordPackagesTotalSize: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.GetRecordPackagesTotalSize;
end;
{ @end $68667C }

{ @routine $686690 DScriptHTTPGetData }
function DScriptHTTPGetData(const url: AnsiString;
  const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer): AnsiString; stdcall;
begin
  {$IFNDEF LINUX}
  try
    Result := WinHTTPGet(url, conntimeout, recvtimeout, sendtimeout, maxfilesize);
  except
  end;
  {$ENDIF}
end;
{ @end $686690 }

{ @routine $6866DC DScriptHTTPGetPars }
procedure DScriptHTTPGetPars(parser: Integer; const url: AnsiString;
  const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer); stdcall;
var
  Response: AnsiString;
  Target: TOSWParserStruct;
  Data: TStringStream;
begin
  {$IFNDEF LINUX}
  try
    Response := WinHTTPGet(url, conntimeout, recvtimeout, sendtimeout, maxfilesize);
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Target := DMScript.GetParserStructByHandle(parser);
    if Target = nil then Exit;
    Data := TStringStream.Create(Response);
    try
      Target.LoadFromBinStream(Data);
    finally
      Data.Free;
    end;
    {$ELSE}
    try
      Target := TOSWParserStruct(PtrInt(parser));
      Data := TStringStream.Create(Response);
      Target.LoadFromBinStream(Data);
    finally
      Data.Free;
    end;
    {$ENDIF}{$ELSE}
    try
      Target := TOSWParserStruct(PtrInt(parser));
      Data := TStringStream.Create(Response);
      Target.LoadFromBinStream(Data);
    finally
      Data.Free;
    end;
    {$ENDIF}
  except
  end;
  {$ENDIF}
end;
{ @end $6866DC }

{ @routine $6867A4 DScriptLanPublicServerSelectFriends }
procedure DScriptLanPublicServerSelectFriends(limit, offset: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSelectFriends(limit, offset);
end;
{ @end $6867A4 }

{ @routine $6867C4 DScriptLanPublicServerUpdateFriends }
procedure DScriptLanPublicServerUpdateFriends(AFriend, status: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateFriends(AFriend, status);
end;
{ @end $6867C4 }

{ @routine $6867E4 DScriptLanPublicServerDeleteFriends }
procedure DScriptLanPublicServerDeleteFriends(AFriend: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvDeleteFriends(AFriend);
end;
{ @end $6867E4 }

{ @routine $686800 DScriptLanPublicServerSelectChats }
procedure DScriptLanPublicServerSelectChats(AFriend, limit, offset, stat: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSelectChats(AFriend, limit, offset, stat);
end;
{ @end $686800 }

{ @routine $686828 DScriptLanPublicServerInsertChats }
procedure DScriptLanPublicServerInsertChats(recid, stat: Integer; mess: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvInsertChats(recid, stat, mess);
end;
{ @end $686828 }

{ @routine $68687C DScriptLanPublicServerUpdateChats }
procedure DScriptLanPublicServerUpdateChats(id, stat: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateChats(id, stat);
end;
{ @end $68687C }

{ @routine $68689C DScriptLanPublicServerDeleteChats }
procedure DScriptLanPublicServerDeleteChats(id: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvDeleteChats(id);
end;
{ @end $68689C }

{ @routine $6868B8 DScriptLanPublicServerSelectClans }
procedure DScriptLanPublicServerSelectClans(id, limit, offset, order: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSelectClans(id, limit, offset, order);
end;
{ @end $6868B8 }

{ @routine $6868E0 DScriptLanPublicServerInsertClans }
procedure DScriptLanPublicServerInsertClans(clname: AnsiString; status: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvInsertClans(clname, status);
end;
{ @end $6868E0 }

{ @routine $686930 DScriptLanPublicServerUpdateClans }
procedure DScriptLanPublicServerUpdateClans(id, status: Integer; clname: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateClans(id, status, clname);
end;
{ @end $686930 }

{ @routine $686984 DScriptLanPublicServerDeleteClans }
procedure DScriptLanPublicServerDeleteClans(id: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvDeleteClans(id);
end;
{ @end $686984 }

{ @routine $6869A0 DScriptLanPublicServerSelectMembers }
procedure DScriptLanPublicServerSelectMembers(userid, clanid, limit, offset: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSelectMembers(userid, clanid, limit, offset);
end;
{ @end $6869A0 }

{ @routine $6869C8 DScriptLanPublicServerInsertMembers }
procedure DScriptLanPublicServerInsertMembers(clanid, userid: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvInsertMembers(clanid, userid);
end;
{ @end $6869C8 }

{ @routine $6869E8 DScriptLanPublicServerDeleteMembers }
procedure DScriptLanPublicServerDeleteMembers(clanid, userid: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvDeleteMembers(clanid, userid);
end;
{ @end $6869E8 }

{ @routine $686A08 DScriptLanPublicServerSelectAdmins }
procedure DScriptLanPublicServerSelectAdmins; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSelectAdmins;
end;
{ @end $686A08 }

{ @routine $686A1C DScriptLanPublicServerUpdateAdmins }
procedure DScriptLanPublicServerUpdateAdmins(userid, status: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvUpdateAdmins(userid, status);
end;
{ @end $686A1C }

{ @routine $686A3C DScriptLanPublicServerDeleteAdmins }
procedure DScriptLanPublicServerDeleteAdmins(userid: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvDeleteAdmins(userid);
end;
{ @end $686A3C }

{ @routine $686A58 DScriptLanPublicServerBanningAdmins }
procedure DScriptLanPublicServerBanningAdmins(userid, ban: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvBanningAdmins(userid, ban);
end;
{ @end $686A58 }

{ @routine $686A78 DScriptLanPublicServerSelectStats }
procedure DScriptLanPublicServerSelectStats; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvSelectStats;
end;
{ @end $686A78 }

{ @routine $686A8C DScriptLanPublicServerUpdateStats }
procedure DScriptLanPublicServerUpdateStats; stdcall;
var
  Stats: array[0..129] of Integer;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Node := DMScript.FProject.FRecordManager.FSelectParser.GetChild('stats');
  for I := 0 to Node.GetCount - 1 do
    if I < Length(Stats) then Stats[I] := Node.GetChildByIndex(I).GetAsInteger;
  DMScript.FProject.FRecordManager.PublicSrvUpdateStats(Stats);
end;
{ @end $686A8C }

{ @routine $686B14 DScriptLanPublicServerDeleteStats }
procedure DScriptLanPublicServerDeleteStats; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvDeleteStats;
end;
{ @end $686B14 }

{ @routine $686B28 DScriptLanPublicServerGetSessions }
procedure DScriptLanPublicServerGetSessions; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvGetSessions;
end;
{ @end $686B28 }

{ @routine $686B3C DScriptLanPublicServerReconnection }
procedure DScriptLanPublicServerReconnection(masterid: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvReconnect(masterid);
end;
{ @end $686B3C }

{ @routine $686B58 DScriptLanPublicServerReconnectionBySID }
procedure DScriptLanPublicServerReconnectionBySID(sid: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvReconnectBySID(sid);
end;
{ @end $686B58 }

{ @routine $686B74 DScriptLanPublicServerIsReconnection }
function DScriptLanPublicServerIsReconnection: Boolean; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.FPublicServerIsReconnection;
end;
{ @end $686B74 }

{ @routine $686B88 DScriptLanPublicServerPingLock }
procedure DScriptLanPublicServerPingLock; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvPingLock;
end;
{ @end $686B88 }

{ @routine $686B9C DScriptLanPublicServerPingUnlock }
procedure DScriptLanPublicServerPingUnlock; stdcall;
begin
  DMScript.FProject.FRecordManager.PublicSrvPingUnlock;
end;
{ @end $686B9C }

{ @routine $686BB0 DScriptLanPublicServerGetClientSocketHost }
function DScriptLanPublicServerGetClientSocketHost: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.GetClientSocketHost;
end;
{ @end $686BB0 }

{ @routine $686BCC DScriptLanPublicServerSetClientSocketHost }
procedure DScriptLanPublicServerSetClientSocketHost(const val: AnsiString); stdcall;
begin
  DMScript.FProject.FRecordManager.SetClientSocketHost(val);
end;
{ @end $686BCC }

{ @routine $686BE8 DScriptLanPublicServerGetClientSocketPort }
function DScriptLanPublicServerGetClientSocketPort: Integer; stdcall;
begin
  Result := DMScript.FProject.FRecordManager.GetClientSocketPort;
end;
{ @end $686BE8 }

{ @routine $686BFC DScriptLanPublicServerSetClientSocketPort }
procedure DScriptLanPublicServerSetClientSocketPort(val: Integer); stdcall;
begin
  DMScript.FProject.FRecordManager.SetClientSocketPort(val);
end;
{ @end $686BFC }

{ @routine $686C18 DScriptLanMyInfoSessionID }
function DScriptLanMyInfoSessionID: Integer; stdcall;
var
  Index: Integer;
  Session: TXLanPublicServerSession;
begin
  if DMScript.FProject.FRecordManager.GetPublicSrvMode then
  begin
    Index := DMScript.FProject.FRecordManager.FPublicServer.SessionIndexByClientID(
      DMScript.FProject.FRecordManager.FMyInfoID);
    if Index >= 0 then Session := DMScript.FProject.FRecordManager.FPublicServer.GetSessionByIndex(Index)
    else Session := nil;
    if Session <> nil then Result := Session.SessionID
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $686C18 }

// @unit-initialization $686CB4
// @unit-finalization $686C84
initialization
finalization
end.
