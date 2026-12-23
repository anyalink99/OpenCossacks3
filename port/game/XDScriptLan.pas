unit XDScriptLan;
{$I oc3.inc}

{ Script API of the network / LAN, public server and record (replay, synch) functions (native unit XDScriptLan):
  the stdcall handlers the script engine calls and the registration routine 0x67E420, which registers 231
  functions, the variables gLanEvent / gLanUID and the le* constants with a script unit.
  Written from the game binary: the registration list (declaration strings, handler addresses, constants) was
  extracted from the disassembly of 0x67E420; the regular handlers (straight field / method access through the
  project's record manager) were generated from their disassembly by a script, the others were translated by hand.
  Script handles are object references cast to Integer (as in the original 32-bit game). }

interface

uses
  dsUnit;

var
  { 0x9048F0 / 0x9048F4: the last LAN event and its id (script variables gLanEvent / gLanUID; set by XGui) }
  Var_009048F0: Integer;
  Var_009048F4: Integer;

function Sub_0067E420(AUnit: TDSUnit): Boolean;   { register the unit's script functions }

implementation

uses
  SysUtils, Classes, dsBase, OSWGeometry, OSWSerializer, XDMScript, XProject, XRecordManager, XRecordPackage, XLan, OC3SyncGuard,
  XLanManager, XLanPublicServer, XGroup, XGameObject, XPlayer, XStateMachine, XGui, XMap, GameUnit205, GameUnit296;

function DMS: TXDMScript; inline;
begin
  Result := Sub_00705944;
end;

{ the project's record manager (Sub_00705944.Project +$6C), read anew by every native access }
function Lan: TXRecordManager; inline;
begin
  Result := Sub_00705944.F4C.FRecordManager;
end;

{ 0x5B6A34: TXLan method missing from the XLan port (InsertClans request, package 461); kept here until XLan
  declares it (see XDScriptLan.needs.json) }
procedure Sub_005B6A34(L: TXLan; S: AnsiString; Status: Integer);
var
  M: TXPackageWriter;
begin
  M := nil;
  try
    M := XRecordPackage.Sub_005B3D08;
    M.Sub_005B4544($1CD);
    M.Sub_005B47F4(S);
    M.Sub_005B4774(Status);
    M.Sub_005B41B8(L.FField0520, 0, L.FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(M);
  end;
end;

function Ext(V: Extended): Extended; inline;
begin
  Result := V;
end;

function IsLanGame: Boolean; stdcall; forward;
function IsLanReady: Boolean; stdcall; forward;
procedure LanDoReady; stdcall; forward;
procedure LanDoReadyDone; stdcall; forward;
procedure LanDoReadyForce; stdcall; forward;
procedure LanDoStart; stdcall; forward;
function GetLanMode: Integer; stdcall; forward;
function GetLanGameState: Integer; stdcall; forward;
procedure SetLanGameState(val: Integer); stdcall; forward;
procedure LanKillClient(aip: Integer); stdcall; forward;
function GetRecordManagerGameMode: Integer; stdcall; forward;
procedure LanSetMyNick(const anick: AnsiString); stdcall; forward;
procedure LanSetMyEmail(const aemail: AnsiString); stdcall; forward;
procedure LanSetMyCDKey(const akey: AnsiString); stdcall; forward;
procedure LanSetMyCountry(const acountry: AnsiString); stdcall; forward;
procedure LanSetMyPassword(const apassword: AnsiString); stdcall; forward;
procedure LanSetMyProfInfo(const ainfo: AnsiString); stdcall; forward;
procedure LanRefreshServersList; stdcall; forward;
procedure LanGetServersListToParser(aparserhandle: Integer); stdcall; forward;
procedure LanSrvSetMapFile(const amap: AnsiString); stdcall; forward;
procedure LanSrvSetMoney(const amoney: Integer); stdcall; forward;
procedure LanSrvSetFogOfWarMode(const amode: Boolean); stdcall; forward;
procedure LanSrvSetBattleFieldMode(const amode: Byte); stdcall; forward;
procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer); stdcall; forward;
procedure LanClSetMyTeam(const ateam: Integer); stdcall; forward;
procedure LanClSetMyScore(const ascore: Integer); stdcall; forward;
procedure LanCreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers: Integer); stdcall; forward;
procedure LanRecreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers, asessionid: Integer); stdcall; forward;
procedure LanJoinGame(const agamepsw: AnsiString; const ahost: AnsiString; bspec: Boolean); stdcall; forward;
procedure LanPublicServerEnter(const ahost: AnsiString; aport: Integer); stdcall; forward;
procedure LanPublicServerLeave; stdcall; forward;
procedure LanPublicServerCloseSession; stdcall; forward;
procedure LanPublicServerWrongCloseSession; stdcall; forward;
procedure LanPublicServerUserExist(const semail: AnsiString); stdcall; forward;
procedure LanPublicServerForgotPassword(const semail: AnsiString); stdcall; forward;
function IsLanPublicServerMode: Boolean; stdcall; forward;
procedure LanPublicServerLogin; stdcall; forward;
procedure LanPublicServerRegister; stdcall; forward;
procedure LanPublicServerClientsToParser(iparser: Integer); stdcall; forward;
procedure LanPublicServerSessionsToParser(iparser: Integer); stdcall; forward;
procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: AnsiString); stdcall; forward;
procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: AnsiString); stdcall; forward;
procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer); stdcall; forward;
procedure LanPublicServerUpdateClientInfo(idclient: Integer); stdcall; forward;
procedure LanPublicServerUpdateMySessionInfo; stdcall; forward;
procedure LanPublicServerUpdateTopUsers(acount: Integer); stdcall; forward;
procedure LanPublicServerUpdateInfo; stdcall; forward;
function LanPublicServerGetRegIDFrom: Integer; stdcall; forward;
function LanPublicServerGetRegIDTo: Integer; stdcall; forward;
function LanPublicServerGetRegMessage: AnsiString; stdcall; forward;
function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean; stdcall; forward;
function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean; stdcall; forward;
function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean; stdcall; forward;
function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall; forward;
function LanPublicServerGetClientNickByIndex(aclientindex: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientNickByClientID(aclientid: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientCountryByClientID(aclientid: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer; stdcall; forward;
procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: Boolean); stdcall; forward;
procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: Boolean); stdcall; forward;
function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientInfoByClientID(aclientid: Integer): AnsiString; stdcall; forward;
function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer; stdcall; forward;
function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean; stdcall; forward;
function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall; forward;
function LanPublicServerProfScore: Integer; stdcall; forward;
function LanPublicServerProfCountry: AnsiString; stdcall; forward;
function LanPublicServerProfGamesPlayed: Integer; stdcall; forward;
function LanPublicServerProfGamesWin: Integer; stdcall; forward;
function LanPublicServerProfLastGameTime: AnsiString; stdcall; forward;
function LanPublicServerProfInfo: AnsiString; stdcall; forward;
function LanPublicServerGetClientsCount: Integer; stdcall; forward;
function LanPublicServerGetSessionsCount: Integer; stdcall; forward;
function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer; stdcall; forward;
function LanPublicServerGetClientIndexByClientNick(const anick: AnsiString): Integer; stdcall; forward;
function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer; stdcall; forward;
procedure LanLockServer; stdcall; forward;
procedure LanTerminateGame; stdcall; forward;
procedure LanShutdown; stdcall; forward;
function LanMyInfoHost: AnsiString; stdcall; forward;
function LanMyInfoIP: Integer; stdcall; forward;
function LanMyInfoID: Integer; stdcall; forward;
function LanMyInfoSpec: Boolean; stdcall; forward;
function LanMyInfoName: AnsiString; stdcall; forward;
function LanMyInfoPlayer: AnsiString; stdcall; forward;
function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean; stdcall; forward;
function LanIpToString(aip: Integer): AnsiString; stdcall; forward;
function LanIpToInt(const aip: AnsiString): Integer; stdcall; forward;
function LanGetClientsCount: Integer; stdcall; forward;
function LanGetClientIDByIndex(aindex: Integer): Integer; stdcall; forward;
function LanGetClientHostByIndex(aindex: Integer): AnsiString; stdcall; forward;
function LanGetClientNameByIndex(aindex: Integer): AnsiString; stdcall; forward;
function LanGetClientSpecByIndex(aindex: Integer): Boolean; stdcall; forward;
function LanGetClientIndexByID(aid: Integer): Integer; stdcall; forward;
function LanGetClientPlayerNameByIndex(aindex: Integer): AnsiString; stdcall; forward;
procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: AnsiString); stdcall; forward;
procedure LanSendParser(const aid: Integer; const aparserhandle: Integer); stdcall; forward;
function LanSelectParser: Integer; stdcall; forward;
function LanGetParserID: Integer; stdcall; forward;
function GetRecordEnabled: Boolean; stdcall; forward;
procedure SetRecordEnabled(const val: Boolean); stdcall; forward;
function GetRecordInitializeEnabled: Boolean; stdcall; forward;
procedure SetRecordInitializeEnabled(const val: Boolean); stdcall; forward;
function GetRecordGroupEnabled: Boolean; stdcall; forward;
procedure SetRecordGroupEnabled(const val: Boolean); stdcall; forward;
procedure RecordSynchBegin; stdcall; forward;
procedure RecordSynchBeginByHandle(handle: Integer); stdcall; forward;
procedure RecordSynchBeginGUI; stdcall; forward;
procedure RecordSynchBeginMAP; stdcall; forward;
procedure RecordSynchEnd; stdcall; forward;
procedure RecordSynchState(const name: AnsiString); stdcall; forward;
procedure RecordSynchStackIntByIndex(index: Integer); stdcall; forward;
procedure RecordSynchStackIntByIndexTestChanges(index: Integer); stdcall; forward;
procedure RecordSynchStackFloatByIndex(index: Integer); stdcall; forward;
procedure RecordSynchStackFloatByIndexTestChanges(index: Integer); stdcall; forward;
procedure RecordSynchStackStringByIndex(index: Integer); stdcall; forward;
procedure RecordSynchStackStringByIndexTestChanges(index: Integer); stdcall; forward;
procedure RecordSynchStackIntByName(const name: AnsiString); stdcall; forward;
procedure RecordSynchStackIntByNameTestChanges(const name: AnsiString); stdcall; forward;
procedure RecordSynchStackFloatByName(const name: AnsiString); stdcall; forward;
procedure RecordSynchStackFloatByNameTestChanges(const name: AnsiString); stdcall; forward;
procedure RecordSynchStackStringByName(const name: AnsiString); stdcall; forward;
procedure RecordSynchStackStringByNameTestChanges(const name: AnsiString); stdcall; forward;
procedure RecordSynchIntRegister(const index: Integer); stdcall; forward;
procedure RecordSynchFloatRegister(const index: Integer); stdcall; forward;
procedure RecordSynchStringRegister(const index: Integer); stdcall; forward;
function LanGetSendDataThreadCount: Integer; stdcall; forward;
procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer); stdcall; forward;
function LanGetSendDataThreadEnabled: Boolean; stdcall; forward;
procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean); stdcall; forward;
function RecordCustomBegin(const state: AnsiString): Boolean; stdcall; forward;
function RecordCustomBeginTagObject(const taghnd: Integer; const state: AnsiString): Boolean; stdcall; forward;
function RecordCustomBeginStateMachine(const smhnd: Integer; const state: AnsiString): Boolean; stdcall; forward;
function RecordCustomBeginGUI(const state: AnsiString): Boolean; stdcall; forward;
function RecordCustomBeginMap(const state: AnsiString): Boolean; stdcall; forward;
procedure RecordCustomEnd; stdcall; forward;
function RecordCustomWriteBeginBitFields: Boolean; stdcall; forward;
function RecordCustomWriteBit(const value: Boolean): Boolean; stdcall; forward;
function RecordCustomWriteEndBitFields: Boolean; stdcall; forward;
function RecordCustomWriteString(const value: AnsiString): Boolean; stdcall; forward;
function RecordCustomWriteShortString(const value: AnsiString): Boolean; stdcall; forward;
function RecordCustomWriteInteger(const value: Integer): Boolean; stdcall; forward;
function RecordCustomWriteInt24(const value: Integer): Boolean; stdcall; forward;
function RecordCustomWriteSmallInt(const value: SmallInt): Boolean; stdcall; forward;
function RecordCustomWriteWord(const value: Word): Boolean; stdcall; forward;
function RecordCustomWriteByte(const value: Byte): Boolean; stdcall; forward;
function RecordCustomWriteBoolean(const value: Boolean): Boolean; stdcall; forward;
function RecordCustomWriteFloat(const value: Single): Boolean; stdcall; forward;
function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Single): Boolean; stdcall; forward;
function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall; forward;
function RecordCustomBeginReadBitFields: Boolean; stdcall; forward;
function RecordCustomReadBit: Boolean; stdcall; forward;
function RecordCustomEndReadBitFields: Boolean; stdcall; forward;
function RecordCustomReadString: AnsiString; stdcall; forward;
function RecordCustomReadShortString: AnsiString; stdcall; forward;
function RecordCustomReadInteger: Integer; stdcall; forward;
function RecordCustomReadInt24: Integer; stdcall; forward;
function RecordCustomReadSmallInt: SmallInt; stdcall; forward;
function RecordCustomReadWord: Word; stdcall; forward;
function RecordCustomReadByte: Byte; stdcall; forward;
function RecordCustomReadBoolean: Boolean; stdcall; forward;
function RecordCustomReadFloat: Single; stdcall; forward;
function RecordCustomReadPackedFloat(const minfloat, maxfloat: Single): Single; stdcall; forward;
function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall; forward;
function RecordCustomGetReadPackageSize: Integer; stdcall; forward;
function RecordCustomGetWritePackageSize: Integer; stdcall; forward;
procedure LanSetNoDelayOption(opt: Boolean); stdcall; forward;
function LanGetNoDelayOption: Boolean; stdcall; forward;
procedure LanSetCustErrHandler(val: Boolean); stdcall; forward;
function LanGetCustErrHandler: Boolean; stdcall; forward;
function LanGetCustErrEvent: Integer; stdcall; forward;
procedure LanSetCustErrCode(val: Integer); stdcall; forward;
function LanGetCustErrCode: Integer; stdcall; forward;
procedure LanSetOptimizedPackage(val: Integer); stdcall; forward;
function LanGetOptimizedPackage: Integer; stdcall; forward;
procedure LanSetOptimizedPackageDef(val: Integer); stdcall; forward;
function LanGetOptimizedPackageDef: Integer; stdcall; forward;
procedure LanSetOptimizedMinMaxFloat(min: Single; max: Single); stdcall; forward;
procedure LanGetOptimizedMinMaxFloat(var min, max: Single); stdcall; forward;
procedure LanSetOptimizedMinMaxFloatDef(min, max: Single); stdcall; forward;
procedure LanGetOptimizedMinMaxFloatDef(var min, max: Single); stdcall; forward;
function RecordPackagesCount: Integer; stdcall; forward;
function RecordPackagesCursor: Integer; stdcall; forward;
function RecordPackagesSize(cursor: Integer): Integer; stdcall; forward;
function RecordPackagesTotalSize: Integer; stdcall; forward;
function HTTPGetData(const url: AnsiString; const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer): AnsiString; stdcall; forward;
procedure HTTPGetPars(parser: Integer; const url: AnsiString; const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer); stdcall; forward;
procedure LanPublicServerSelectFriends(limit: Integer; offset: Integer); stdcall; forward;
procedure LanPublicServerUpdateFriends(friend: Integer; status: Integer); stdcall; forward;
procedure LanPublicServerDeleteFriends(friend: Integer); stdcall; forward;
procedure LanPublicServerSelectChats(friend, limit, offset, stat: Integer); stdcall; forward;
procedure LanPublicServerInsertChats(recid, stat: Integer; mess: AnsiString); stdcall; forward;
procedure LanPublicServerUpdateChats(id: Integer; stat: Integer); stdcall; forward;
procedure LanPublicServerDeleteChats(id: Integer); stdcall; forward;
procedure LanPublicServerSelectClans(id, limit, offset, order: Integer); stdcall; forward;
procedure LanPublicServerInsertClans(clname: AnsiString; status: Integer); stdcall; forward;
procedure LanPublicServerUpdateClans(id, status: Integer; clname: AnsiString); stdcall; forward;
procedure LanPublicServerDeleteClans(id: Integer); stdcall; forward;
procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: Integer); stdcall; forward;
procedure LanPublicServerInsertMembers(clanid: Integer; userid: Integer); stdcall; forward;
procedure LanPublicServerDeleteMembers(clanid: Integer; userid: Integer); stdcall; forward;
procedure LanPublicServerSelectAdmins; stdcall; forward;
procedure LanPublicServerUpdateAdmins(userid: Integer; status: Integer); stdcall; forward;
procedure LanPublicServerDeleteAdmins(userid: Integer); stdcall; forward;
procedure LanPublicServerBanningAdmins(userid: Integer; ban: Integer); stdcall; forward;
procedure LanPublicServerSelectStats; stdcall; forward;
procedure LanPublicServerUpdateStats; stdcall; forward;
procedure LanPublicServerDeleteStats; stdcall; forward;
procedure LanPublicServerGetSessions; stdcall; forward;
procedure LanPublicServerReconnection(masterid: Integer); stdcall; forward;
procedure LanPublicServerReconnectionBySID(sid: Integer); stdcall; forward;
function LanPublicServerIsReconnection: Boolean; stdcall; forward;
procedure LanPublicServerPingLock; stdcall; forward;
procedure LanPublicServerPingUnlock; stdcall; forward;
function LanPublicServerGetClientSocketHost: AnsiString; stdcall; forward;
procedure LanPublicServerSetClientSocketHost(const val: AnsiString); stdcall; forward;
function LanPublicServerGetClientSocketPort: Integer; stdcall; forward;
procedure LanPublicServerSetClientSocketPort(val: Integer); stdcall; forward;
function LanMyInfoSessionID: Integer; stdcall; forward;

{ 0x684010 }
function IsLanGame: Boolean; stdcall;
begin
  Result := Lan.FMode <> 0;
end;

{ 0x684024 }
function IsLanReady: Boolean; stdcall;
begin
  if Lan.FField0329 <> 0 then
    Result := Lan.FField0329 = 3
  else
    Result := False;
end;

{ 0x684054 }
procedure LanDoReady; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00736F54;
end;

{ 0x684068 }
procedure LanDoReadyDone; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00736FC4;
end;

{ 0x68407C }
procedure LanDoReadyForce; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00737034;
end;

{ 0x684090 }
procedure LanDoStart; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00736EE4;
end;

{ 0x6840A4 }
function GetLanMode: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FMode;
end;

{ 0x6840B4 }
function GetLanGameState: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0329;
end;

{ 0x6840C8 }
procedure SetLanGameState(val: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0329 := val;
end;

{ 0x6840E4 }
procedure LanKillClient(aip: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5BA0(aip);
end;

{ 0x684100 }
function GetRecordManagerGameMode: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0328;
end;

{ 0x684114 }
procedure LanSetMyNick(const anick: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B72C8(anick);
end;

{ 0x684130 }
procedure LanSetMyEmail(const aemail: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0519 := aemail;
end;

{ 0x684150 }
procedure LanSetMyCDKey(const akey: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0516 := akey;
end;

{ 0x684170 }
procedure LanSetMyCountry(const acountry: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0518 := acountry;
end;

{ 0x684190 }
procedure LanSetMyPassword(const apassword: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0522 := apassword;
end;

{ 0x6841B0 }
procedure LanSetMyProfInfo(const ainfo: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0523 := ainfo;
end;

{ 0x6841D0 }
procedure LanRefreshServersList; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005BA9D0;
end;

{ 0x6841E4 }
procedure LanGetServersListToParser(aparserhandle: Integer); stdcall;
var
  P: TOSWParserStruct;
  I, N: Integer;
begin
  if DMS.Sub_0070643C(TObject(PtrInt(aparserhandle))) = nil then Exit;
  P := TOSWParserStruct(PtrInt(aparserhandle));
  P.Sub_00895878;
  N := Lan.Sub_005BAAA8;
  for I := 0 to N - 1 do
    Lan.Sub_005BAA84(I).Sub_005B4EF0(P.Sub_00895430('*'));   { VMT slot $10 }
end;

{ 0x68425C }
procedure LanSrvSetMapFile(const amap: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5664(amap);
end;

{ 0x684278 }
procedure LanSrvSetMoney(const amoney: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B569C(amoney);
end;

{ 0x684294 }
procedure LanSrvSetFogOfWarMode(const amode: Boolean); stdcall;
begin
  { 0x5B5690 inline: ServerInfo.FogOfWar := amode; UpdateServerInfo }
  Lan.FServerInfo.FField25 := amode;
  Lan.Sub_005BAC08;
end;

{ 0x6842B0 }
procedure LanSrvSetBattleFieldMode(const amode: Byte); stdcall;
begin
  { 0x5B5684 inline }
  Lan.FServerInfo.FField24 := amode;
  Lan.Sub_005BAC08;
end;

{ 0x6842CC }
procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B56A8(aclientid, ascore);
end;

{ 0x6842EC }
procedure LanClSetMyTeam(const ateam: Integer); stdcall;
begin
  { 0x5B575C inline: own client info team := Byte(ateam); send client info }
  Lan.FField0517.FField14 := AnsiChar(Byte(ateam));
  Lan.Sub_005BAB54;
end;

{ 0x684308 }
procedure LanClSetMyScore(const ascore: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5754(ascore);
end;

{ 0x684324 }
procedure LanCreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers: Integer); stdcall;
begin
  Lan.FServerInfo.FMaxPlayers := amaxplayers;
  Lan.FServerInfo.FMapFile := amap;
  Lan.FServerInfo.FName := agamename;
  Lan.FServerInfo.FField28 := 0;
  Lan.Sub_005B53A8(agamepsw);
end;

{ 0x684398 }
procedure LanRecreateGame(const agamepsw: AnsiString; const agamename: AnsiString; const amap: AnsiString; const amaxplayers, asessionid: Integer); stdcall;
begin
  Lan.FServerInfo.FMaxPlayers := amaxplayers;
  Lan.FServerInfo.FMapFile := amap;
  Lan.FServerInfo.FName := agamename;
  Lan.FServerInfo.FField28 := -asessionid;
  Lan.Sub_005B53A8(agamepsw);
end;

{ 0x684410 }
procedure LanJoinGame(const agamepsw: AnsiString; const ahost: AnsiString; bspec: Boolean); stdcall;
begin
  Lan.Sub_005B5254(agamepsw, ahost, Byte(bspec));
end;

{ 0x684434 }
procedure LanPublicServerEnter(const ahost: AnsiString; aport: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5CC8;
  Sub_00705944.F4C.FRecordManager.Sub_005B5DB8(ahost, aport);
end;

{ 0x684464 }
procedure LanPublicServerLeave; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5E20;
end;

{ 0x684478 }
procedure LanPublicServerCloseSession; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5E88;
end;

{ 0x68448C }
procedure LanPublicServerWrongCloseSession; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5F08;
end;

{ 0x6844A0 }
procedure LanPublicServerUserExist(const semail: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5F80(semail);
end;

{ 0x6844BC }
procedure LanPublicServerForgotPassword(const semail: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5FF8(semail);
end;

{ 0x6844D8 }
function IsLanPublicServerMode: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.Sub_005B72C0;
end;

{ 0x6844EC }
procedure LanPublicServerLogin; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005BAF0C;
end;

{ 0x684500 }
procedure LanPublicServerRegister; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005BAFC8;
end;

{ 0x684514 }
procedure LanPublicServerClientsToParser(iparser: Integer); stdcall;
var
  P: TOSWParserStruct;
  I, N: Integer;
  C: TXLanPublicServerClient;
begin
  P := TOSWParserStruct(DMS.Sub_0070643C(TObject(PtrInt(iparser))));
  try
    if P = nil then Exit;
    if not Lan.Sub_005B72C0 then Exit;
    P.Sub_00895878;
    N := Lan.FPublicServer.Sub_005B362C;
    for I := 0 to N - 1 do
    begin
      C := Lan.FPublicServer.Sub_005B35F4(I);
      C.Sub_005B3704(P.Sub_00895430('*'));
    end;
  except
  end;
end;

{ 0x6845E8 }
procedure LanPublicServerSessionsToParser(iparser: Integer); stdcall;
var
  P: TOSWParserStruct;
  I, N: Integer;
  S: TXLanPublicServerSession;
begin
  P := TOSWParserStruct(DMS.Sub_0070643C(TObject(PtrInt(iparser))));
  try
    if P = nil then Exit;
    if not Lan.Sub_005B72C0 then Exit;
    P.Sub_00895878;
    N := Lan.FPublicServer.Sub_005B36B4;
    for I := 0 to N - 1 do
    begin
      S := Lan.FPublicServer.Sub_005B3634(I);
      S.Sub_005B39C4(P.Sub_00895430('*'));
    end;
  except
  end;
end;

{ 0x6846BC }
procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6070(idprivate, smsg);
end;

{ 0x6846DC }
procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6114(idprivate, smsg);
end;

{ 0x6846FC }
procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer); stdcall;
begin
  if DMS.Sub_0070643C(TObject(PtrInt(parserhandle))) = nil then Exit;
  Lan.Sub_005B61B8(idprivate, idparser, TOSWParserStruct(PtrInt(parserhandle)));
end;

{ 0x684730 }
procedure LanPublicServerUpdateClientInfo(idclient: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6448(idclient);
end;

{ 0x68474C }
procedure LanPublicServerUpdateMySessionInfo; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B64C0;
end;

{ 0x684760 }
procedure LanPublicServerUpdateTopUsers(acount: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B652C(acount);
end;

{ 0x68477C }
procedure LanPublicServerUpdateInfo; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B63D4;
end;

{ 0x684790 }
function LanPublicServerGetRegIDFrom: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0658;
end;

{ 0x6847A4 }
function LanPublicServerGetRegIDTo: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0659;
end;

{ 0x6847B8 }
function LanPublicServerGetRegMessage: AnsiString; stdcall;
begin
  Result := Lan.FField0660;
end;

{ 0x6847D8 }
function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer; stdcall;
var
  C: TXLanPublicServerClient;
  I: TXLanClientInfoBase;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;   { PORT: Result stays undefined, as in the original }
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then I := Lan.Sub_005BAB04(C.FID) else I := nil;
    if I <> nil then Result := ShortInt(Byte(I.FField14)) else Result := 0;
  except
  end;
end;

{ 0x684870 }
function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer; stdcall;
var
  I: TXLanClientInfoBase;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    I := Lan.Sub_005BAB04(aclientid);
    if I <> nil then Result := ShortInt(Byte(I.FField14)) else Result := 0;
  except
  end;
end;

{ 0x6848E8 }
function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean; stdcall;
var
  C: TXLanPublicServerClient;
  I: TXLanClientInfoBase;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then I := Lan.Sub_005BAB04(C.FID) else I := nil;
    if I <> nil then Result := I.FField0C else Result := False;
  except
  end;
end;

{ 0x684980 }
function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean; stdcall;
var
  I: TXLanClientInfoBase;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    I := Lan.Sub_005BAB04(aclientid);
    if I <> nil then Result := I.FField0C else Result := False;
  except
  end;
end;

{ 0x6849F8 }
function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean; stdcall;
var
  P: TOSWParserStruct;
  C: TXLanPublicServerClient;
begin
  Result := False;
  P := TOSWParserStruct(DMS.Sub_0070643C(TObject(PtrInt(aphandle))));
  try
    if P = nil then Exit;
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then
    begin
      Result := True;
      P.Sub_00895878;
      C.Sub_005B3704(P);
    end;
  except
  end;
end;

{ 0x684A9C }
function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall;
begin
  Result := LanPublicServerGetClientInfoToParserByIndex(LanPublicServerGetClientIndexByClientID(aclientid), aphandle);
end;

{ 0x684AB8 }
function LanPublicServerGetClientNickByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FNick else Result := '';
  except
  end;
end;

{ 0x684B38 }
function LanPublicServerGetClientNickByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  Result := LanPublicServerGetClientNickByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x684B54 }
function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FCountry else Result := '';
  except
  end;
end;

{ 0x684BD4 }
function LanPublicServerGetClientCountryByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  { PORT: the original calls the Nick-by-index handler here (0x684AB8), not the country one }
  Result := LanPublicServerGetClientNickByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x684BF0 }
function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FID else Result := 0;
  except
  end;
end;

{ 0x684C6C }
function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FScore else Result := 0;
  except
  end;
end;

{ 0x684CE8 }
function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer; stdcall;
begin
  Result := LanPublicServerGetClientScoreByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x684D00 }
procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: Boolean); stdcall;
var
  C: TXLanPublicServerClient;
  B: Byte;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then
    begin
      B := PByte(@C.FStates)^;
      online := (B and 1) <> 0;
      session := (B and 2) <> 0;
      master := (B and 4) <> 0;
      played := (B and 8) <> 0;
    end
    else
    begin
      online := False;
      session := False;
      master := False;
      played := False;
    end;
  except
  end;
end;

{ 0x684DA8 }
procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: Boolean); stdcall;
begin
  LanPublicServerGetClientStatesByIndex(LanPublicServerGetClientIndexByClientID(aclientid), online, session, master, played);
end;

{ 0x684DD0 }
function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FGamesPlayed else Result := 0;
  except
  end;
end;

{ 0x684E4C }
function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer; stdcall;
begin
  { PORT: the original calls the Score-by-index handler here (0x684C6C) }
  Result := LanPublicServerGetClientScoreByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x684E64 }
function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FGamesWin else Result := 0;
  except
  end;
end;

{ 0x684EE0 }
function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer; stdcall;
begin
  { PORT: the original calls the Score-by-index handler here (0x684C6C) }
  Result := LanPublicServerGetClientScoreByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x684EF8 }
function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := DateToStr(C.FLastGame) else Result := '';
  except
  end;
end;

{ 0x684F7C }
function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  Result := LanPublicServerGetClientLastGamePlayedByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x684F98 }
function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): AnsiString; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then Result := C.FInfo else Result := '';
  except
  end;
end;

{ 0x685018 }
function LanPublicServerGetClientInfoByClientID(aclientid: Integer): AnsiString; stdcall;
begin
  { PORT: the original calls the Nick-by-index handler here (0x684AB8) }
  Result := LanPublicServerGetClientNickByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x685034 }
function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer; stdcall;
var
  C: TXLanPublicServerClient;
begin
  try
    if not Lan.Sub_005B72C0 then Exit;
    C := Lan.FPublicServer.Sub_005B35F4(aclientindex);
    if C <> nil then
      Result := OSWGeometry.Sub_004A6A5C(C.FPingTime * Ext(86400000.0))   { ms }
    else
      Result := 0;
  except
  end;
end;

{ 0x6850C4 }
function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer; stdcall;
begin
  Result := LanPublicServerGetClientPingtimeByIndex(LanPublicServerGetClientIndexByClientID(aclientid));
end;

{ 0x6850DC }
function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean; stdcall;
var
  P: TOSWParserStruct;
  S: TXLanPublicServerSession;
begin
  Result := False;
  P := TOSWParserStruct(DMS.Sub_0070643C(TObject(PtrInt(aphandle))));
  try
    if P = nil then Exit;
    if not Lan.Sub_005B72C0 then Exit;
    S := Lan.FPublicServer.Sub_005B3634(asessionindex);
    if S <> nil then
    begin
      Result := True;
      P.Sub_00895878;
      S.Sub_005B39C4(P);
    end;
  except
  end;
end;

{ 0x685180 }
function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean; stdcall;
begin
  Result := LanPublicServerGetSessionInfoToParserByIndex(LanPublicServerGetSessionIndexByClientID(aclientid), aphandle);
end;

{ 0x68519C }
function LanPublicServerProfScore: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0665;
end;

{ 0x6851B0 }
function LanPublicServerProfCountry: AnsiString; stdcall;
begin
  Result := Lan.FField0518;
end;

{ 0x6851D0 }
function LanPublicServerProfGamesPlayed: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0662;
end;

{ 0x6851E4 }
function LanPublicServerProfGamesWin: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0663;
end;

{ 0x6851F8 }
function LanPublicServerProfLastGameTime: AnsiString; stdcall;
begin
  Result := DateToStr(Lan.FField0664.Value);
end;

{ 0x685220 }
function LanPublicServerProfInfo: AnsiString; stdcall;
begin
  Result := Lan.FField0523;
end;

{ 0x685240 }
function LanPublicServerGetClientsCount: Integer; stdcall;
begin
  if Lan.Sub_005B72C0 then
    Result := Lan.FPublicServer.Sub_005B362C
  else
    Result := 0;
end;

{ 0x68526C }
function LanPublicServerGetSessionsCount: Integer; stdcall;
begin
  if Lan.Sub_005B72C0 then
    Result := Lan.FPublicServer.Sub_005B36B4
  else
    Result := 0;
end;

{ 0x685298 }
function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer; stdcall;
begin
  if Lan.Sub_005B72C0 then
    Result := Lan.FPublicServer.Sub_005B354C(aclientid)
  else
    Result := -1;
end;

{ 0x6852D0 }
function LanPublicServerGetClientIndexByClientNick(const anick: AnsiString): Integer; stdcall;
begin
  if Lan.Sub_005B72C0 then
    Result := Lan.FPublicServer.Sub_005B357C(anick)
  else
    Result := -1;
end;

{ 0x685308 }
function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer; stdcall;
begin
  if Lan.Sub_005B72C0 then
    Result := Lan.FPublicServer.Sub_005B35B8(aclientid)
  else
    Result := -1;
end;

{ 0x685340 }
procedure LanLockServer; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5768;
end;

{ 0x685354 }
procedure LanTerminateGame; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B58A4(nil);
end;

{ 0x685368 }
procedure LanShutdown; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5CA8(nil);
end;

{ 0x68537C }
function LanMyInfoHost: AnsiString; stdcall;
begin
  Result := GameUnit205.Sub_005A3DA0;
end;

{ 0x68538C }
function LanMyInfoIP: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.Sub_005BAF04;
end;

{ 0x6853A0 }
function LanMyInfoID: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0520;
end;

{ 0x6853B4 }
function LanMyInfoSpec: Boolean; stdcall;
begin
  if (Lan.FMode <> 0) and Lan.Sub_00736B08.FField0C then
    Result := True
  else
    Result := False;
end;

{ 0x6853E4 }
function LanMyInfoName: AnsiString; stdcall;
begin
  Result := Lan.FField0521;
end;

{ 0x685404 }
function LanMyInfoPlayer: AnsiString; stdcall;
begin
  Result := Lan.Sub_00736B08.FName;
end;

{ 0x685428 }
function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean; stdcall;
var
  P: TOSWParserStruct;
begin
  Result := False;
  if DMS.Sub_0070643C(TObject(PtrInt(aparserhandle))) = nil then Exit;
  P := TOSWParserStruct(PtrInt(aparserhandle));
  P.Sub_00895878;
  if Lan.FServerInfo.FID = aip then
  begin
    Lan.FServerInfo.Sub_005B4EF0(P);   { VMT slot $10 }
    Result := True;
  end
  else if Lan.Sub_005BAAB0(aip) <> nil then
  begin
    Lan.Sub_005BAAB0(aip).Sub_005B4EF0(P);
    Result := True;
  end;
end;

{ 0x6854B8 }
function LanIpToString(aip: Integer): AnsiString; stdcall;
begin
  XLan.Sub_005B4CC4(aip, Result);
end;

{ 0x6854CC }
function LanIpToInt(const aip: AnsiString): Integer; stdcall;
begin
  Result := XLan.Sub_005B4CB0(aip);
end;

{ 0x6854DC }
function LanGetClientsCount: Integer; stdcall;
begin
  if Lan.FMode <> 0 then
    Result := Lan.Sub_005BAB34
  else
    Result := 0;
end;

{ 0x685504 }
function LanGetClientIDByIndex(aindex: Integer): Integer; stdcall;
begin
  { the index is compared unsigned (as a 64-bit value) with the count }
  if Int64(Cardinal(aindex)) < Int64(Lan.Sub_005BAB34) then
    Result := Lan.Sub_005BAAE0(aindex).FID
  else
    Result := 0;
end;

{ 0x685554 }
function LanGetClientHostByIndex(aindex: Integer): AnsiString; stdcall;
begin
  if Int64(Cardinal(aindex)) < Int64(Lan.Sub_005BAB34) then
    Result := Lan.Sub_005BAAE0(aindex).FField08
  else
    Result := '';
end;

{ 0x6855B4 }
function LanGetClientNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  { same code as LanGetClientHostByIndex }
  if Int64(Cardinal(aindex)) < Int64(Lan.Sub_005BAB34) then
    Result := Lan.Sub_005BAAE0(aindex).FField08
  else
    Result := '';
end;

{ 0x685614 }
function LanGetClientSpecByIndex(aindex: Integer): Boolean; stdcall;
begin
  if Int64(Cardinal(aindex)) < Int64(Lan.Sub_005BAB34) then
    Result := Lan.Sub_005BAAE0(aindex).FField0C
  else
    Result := False;
end;

{ 0x685664 }
function LanGetClientIndexByID(aid: Integer): Integer; stdcall;
var
  I: Integer;
begin
  I := Lan.Sub_005BAB34 - 1;
  while I >= 0 do
  begin
    if aid = Lan.Sub_005BAAE0(I).FID then
    begin
      Result := I;
      Exit;
    end;
    Dec(I);
  end;
  Result := -1;
end;

{ 0x6856AC }
function LanGetClientPlayerNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  if Int64(Cardinal(aindex)) < Int64(Lan.Sub_005BAB34) then
    Result := Lan.Sub_005BAAE0(aindex).FName
  else
    Result := '';
end;

{ 0x68570C }
procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: AnsiString); stdcall;
begin
  if Int64(Cardinal(aindex)) < Int64(Lan.Sub_005BAB34) then
    Lan.Sub_005BAAE0(aindex).FName := aname;
end;

{ 0x685760 }
procedure LanSendParser(const aid: Integer; const aparserhandle: Integer); stdcall;
begin
  if DMS.Sub_0070643C(TObject(PtrInt(aparserhandle))) = nil then Exit;
  Lan.Sub_005BAE28(aid, TOSWParserStruct(PtrInt(aparserhandle)));
end;

{ 0x685794 }
function LanSelectParser: Integer; stdcall;
begin
  DMS.F74 := Lan.FField0765;
  Result := Integer(PtrInt(DMS.F74));
end;

{ 0x6857B8 }
function LanGetParserID: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0579;
end;

{ 0x6857C8 }
function GetRecordEnabled: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0681;
end;

{ 0x6857DC }
procedure SetRecordEnabled(const val: Boolean); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0681 := val;
end;

{ 0x6857F8 }
function GetRecordInitializeEnabled: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0683;
end;

{ 0x68580C }
procedure SetRecordInitializeEnabled(const val: Boolean); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0683 := val;
end;

{ 0x685828 }
function GetRecordGroupEnabled: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0682;
end;

{ 0x68583C }
procedure SetRecordGroupEnabled(const val: Boolean); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0682 := val;
end;

{ 0x685858 }
procedure RecordSynchBegin; stdcall;
begin
  Lan.Sub_00733828(DMS.F50);
end;

{ 0x685874 }
procedure RecordSynchBeginByHandle(handle: Integer); stdcall;
var
  O: TObject;
begin
  O := DMS.Sub_007060D8(handle);
  if O <> nil then
    Lan.Sub_00733828(TXGroup(O).FStateMachine)
  else
  begin
    O := DMS.Sub_00706090(TObject(PtrInt(handle)));
    if O <> nil then
      Lan.Sub_00733828(TXGameObject(O).Sub_007C32EC)
    else
    begin
      O := DMS.Sub_00706180(TObject(PtrInt(handle)));
      if O <> nil then
        Lan.Sub_00733828(TXPlayer(O).FStateMachine);
    end;
  end;
end;

{ 0x6858FC }
procedure RecordSynchBeginGUI; stdcall;
begin
  Lan.Sub_00733828(DMS.F4C.GetGuiBaseControl.FStateMachine);
end;

{ 0x685924 }
procedure RecordSynchBeginMAP; stdcall;
begin
  Lan.Sub_00733828(DMS.F4C.FMap.FStateMachine);
end;

{ 0x685948 }
procedure RecordSynchEnd; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733B68;
end;

{ 0x68595C }
procedure RecordSynchState(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  if Pointer(name) = nil then
    I := DMS.F50.FField0198
  else
    I := DMS.F50.Sub_00863C3C(name);
  Lan.Sub_007340E4(I);
end;

{ 0x68599C }
procedure RecordSynchStackIntByIndex(index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733BB4(index, False);
end;

{ 0x6859B8 }
procedure RecordSynchStackIntByIndexTestChanges(index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733BB4(index, True);
end;

{ 0x6859D4 }
procedure RecordSynchStackFloatByIndex(index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733C28(index, False);
end;

{ 0x6859F0 }
procedure RecordSynchStackFloatByIndexTestChanges(index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733C28(index, True);
end;

{ 0x685A0C }
procedure RecordSynchStackStringByIndex(index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733CA0(index, False);
end;

{ 0x685A28 }
procedure RecordSynchStackStringByIndexTestChanges(index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733CA0(index, True);
end;

{ 0x685A44 }
procedure RecordSynchStackIntByName(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  I := DMS.F50.FStack.Sub_00865338(name);
  Lan.Sub_00733BB4(I, False);
end;

{ 0x685A78 }
procedure RecordSynchStackIntByNameTestChanges(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  I := DMS.F50.FStack.Sub_00865338(name);
  Lan.Sub_00733BB4(I, True);
end;

{ 0x685AAC }
procedure RecordSynchStackFloatByName(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  I := DMS.F50.FStack.Sub_00865338(name);
  Lan.Sub_00733C28(I, False);
end;

{ 0x685AE0 }
procedure RecordSynchStackFloatByNameTestChanges(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  I := DMS.F50.FStack.Sub_00865338(name);
  Lan.Sub_00733C28(I, True);
end;

{ 0x685B14 }
procedure RecordSynchStackStringByName(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  I := DMS.F50.FStack.Sub_00865338(name);
  Lan.Sub_00733CA0(I, False);
end;

{ 0x685B48 }
procedure RecordSynchStackStringByNameTestChanges(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  I := DMS.F50.FStack.Sub_00865338(name);
  Lan.Sub_00733CA0(I, True);
end;

{ 0x685B7C }
procedure RecordSynchIntRegister(const index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733E7C(index);
end;

{ 0x685B98 }
procedure RecordSynchFloatRegister(const index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733D50(index);
end;

{ 0x685BB4 }
procedure RecordSynchStringRegister(const index: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_00733FB0(index);
end;

{ 0x685BD0 }
function LanGetSendDataThreadCount: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0977.Sub_005BB308;
end;

{ 0x685BE8 }
procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0977.FDivider := deltapriority;
end;

{ 0x685C08 }
function LanGetSendDataThreadEnabled: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0766;
end;

{ 0x685C1C }
procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0766 := threadsenabled;
end;

{ 0x685C38 }
function RecordCustomBegin(const state: AnsiString): Boolean; stdcall;
begin
  Result := Lan.Sub_00733590(DMS.F50, DMS.F50.Sub_00863C3C(state));
end;

{ 0x685C6C }
function RecordCustomBeginTagObject(const taghnd: Integer; const state: AnsiString): Boolean; stdcall;
var
  O: TObject;
  M: TXStateMachine;
begin
  O := DMS.Sub_007060D8(taghnd);
  if O <> nil then
  begin
    M := TXGroup(O).FStateMachine;
    Result := Lan.Sub_00733590(M, M.Sub_00863C3C(state));
  end
  else
  begin
    O := DMS.Sub_00706090(TObject(PtrInt(taghnd)));
    if O <> nil then
      { PORT: the original drops this result (the returned byte is never set on this path) }
      Lan.Sub_00733590(TXGameObject(O).Sub_007C32EC, TXGameObject(O).Sub_007C32EC.Sub_00863C3C(state))
    else
    begin
      O := DMS.Sub_00706180(TObject(PtrInt(taghnd)));
      if O <> nil then
      begin
        { PORT: the original drops this result too }
        M := TXPlayer(O).FStateMachine;
        Lan.Sub_00733590(M, M.Sub_00863C3C(state));
      end
      else
        Result := False;
    end;
  end;
end;

{ 0x685D34 }
function RecordCustomBeginStateMachine(const smhnd: Integer; const state: AnsiString): Boolean; stdcall;
var
  M: TXStateMachine;
begin
  M := TXStateMachine(DMS.Sub_00706000(TObject(PtrInt(smhnd))));
  if M <> nil then
    Result := Lan.Sub_00733590(M, M.Sub_00863C3C(state))
  else
    Result := False;
end;

{ 0x685D74 }
function RecordCustomBeginGUI(const state: AnsiString): Boolean; stdcall;
var
  I: Integer;
begin
  I := DMS.F4C.GetGuiBaseControl.FStateMachine.Sub_00863C3C(state);
  Result := Lan.Sub_00733590(DMS.F4C.GetGuiBaseControl.FStateMachine, I);
end;

{ 0x685DC0 }
function RecordCustomBeginMap(const state: AnsiString): Boolean; stdcall;
var
  I: Integer;
begin
  I := DMS.F4C.FMap.FStateMachine.Sub_00863C3C(state);
  Result := Lan.Sub_00733590(DMS.F4C.FMap.FStateMachine, I);
end;

{ 0x685E00 }
procedure RecordCustomEnd; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_007337DC;
end;

{ 0x685E14 }
function RecordCustomWriteBeginBitFields: Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4568 else Result := False;
end;

{ 0x685E44 }
function RecordCustomWriteBit(const value: Boolean): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4874(value) else Result := False;
end;

{ 0x685E7C }
function RecordCustomWriteEndBitFields: Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4574 else Result := False;
end;

{ 0x685EAC }
function RecordCustomWriteString(const value: AnsiString): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B47B0(value) else Result := False;
end;

{ 0x685EE4 }
function RecordCustomWriteShortString(const value: AnsiString): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B47F4(value) else Result := False;
end;

{ 0x685F1C }
function RecordCustomWriteInteger(const value: Integer): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4774(value) else Result := False;
end;

{ 0x685F54 }
function RecordCustomWriteInt24(const value: Integer): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4788(value) else Result := False;
end;

{ 0x685F8C }
function RecordCustomWriteSmallInt(const value: SmallInt): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B479C(value) else Result := False;
end;

{ 0x685FC8 }
function RecordCustomWriteWord(const value: Word): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4860(value) else Result := False;
end;

{ 0x686004 }
function RecordCustomWriteByte(const value: Byte): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4838(value) else Result := False;
end;

{ 0x68603C }
function RecordCustomWriteBoolean(const value: Boolean): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4760(value) else Result := False;
end;

{ 0x686074 }
function RecordCustomWriteFloat(const value: Single): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B468C(value) else Result := False;
end;

{ 0x6860AC }
function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Single): Boolean; stdcall;
begin
  if Lan.FField0206 <> nil then
    Result := Lan.FField0206.Sub_005B46E0(value, minfloat, maxfloat)
  else
    Result := False;
end;

{ 0x6860EC }
function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall;
begin
  { the native passes the address of buff (the var parameter) as the data }
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B4620(buff, buffsize) else Result := False;
end;

{ 0x686128 }
function RecordCustomBeginReadBitFields: Boolean; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B3E6C else Result := False;
end;

{ 0x686158 }
function RecordCustomReadBit: Boolean; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B40E4 else Result := False;
end;

{ 0x686188 }
function RecordCustomEndReadBitFields: Boolean; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B3E78 else Result := False;
end;

{ 0x6861B8 }
function RecordCustomReadString: AnsiString; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B4194 else Result := '';
end;

{ 0x6861FC }
function RecordCustomReadShortString: AnsiString; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B419C else Result := '';
end;

{ 0x686240 }
function RecordCustomReadInteger: Integer; stdcall;
begin
  if Lan.FField0205 <> nil then Result := SyncSquads.ReadInteger(TXPackage(Lan.FField0205))   { PORT }
  else Result := 0;
end;

{ 0x686270 }
function RecordCustomReadInt24: Integer; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B4170 else Result := 0;
end;

{ 0x6862A0 }
function RecordCustomReadSmallInt: SmallInt; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B4180 else Result := 0;
end;

{ 0x6862D0 }
function RecordCustomReadWord: Word; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B41A4 else Result := 0;
end;

{ 0x686300 }
function RecordCustomReadByte: Byte; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B40BC else Result := 0;
end;

{ 0x686330 }
function RecordCustomReadBoolean: Boolean; stdcall;
begin
  if Lan.FField0205 <> nil then Result := SyncSquads.ReadBoolean(TXPackage(Lan.FField0205))   { PORT }
  else Result := False;
end;

{ 0x686360 }
function RecordCustomReadFloat: Single; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B4148 else Result := 0;
end;

{ 0x68639C }
function RecordCustomReadPackedFloat(const minfloat, maxfloat: Single): Single; stdcall;
begin
  if Lan.FField0205 <> nil then
    Result := TXPackage(Lan.FField0205).Sub_005B40F4(minfloat, maxfloat)
  else
    Result := 0;
end;

{ 0x6863E4 }
function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B3E84(buff, buffsize) else Result := False;
end;

{ 0x686420 }
function RecordCustomGetReadPackageSize: Integer; stdcall;
begin
  if Lan.FField0205 <> nil then Result := TXPackage(Lan.FField0205).Sub_005B3E30 else Result := 0;
end;

{ 0x686450 }
function RecordCustomGetWritePackageSize: Integer; stdcall;
begin
  if Lan.FField0206 <> nil then Result := Lan.FField0206.Sub_005B3E30 else Result := 0;
end;

{ 0x686480 }
procedure LanSetNoDelayOption(opt: Boolean); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005BA098(opt);
end;

{ 0x68649C }
function LanGetNoDelayOption: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0530;
end;

{ 0x6864B0 }
procedure LanSetCustErrHandler(val: Boolean); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0202 := val;
end;

{ 0x6864CC }
function LanGetCustErrHandler: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0202;
end;

{ 0x6864E0 }
function LanGetCustErrEvent: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0201;
end;

{ 0x6864F4 }
procedure LanSetCustErrCode(val: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0200 := val;
end;

{ 0x686510 }
function LanGetCustErrCode: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0200;
end;

{ 0x686524 }
procedure LanSetOptimizedPackage(val: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0563 := val;
end;

{ 0x686540 }
function LanGetOptimizedPackage: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0563;
end;

{ 0x686554 }
procedure LanSetOptimizedPackageDef(val: Integer); stdcall;
begin
  XRecordManager.G008FA514 := val;
end;

{ 0x686568 }
function LanGetOptimizedPackageDef: Integer; stdcall;
begin
  Result := XRecordManager.G008FA514;
end;

{ 0x686570 }
procedure LanSetOptimizedMinMaxFloat(min: Single; max: Single); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.FField0577 := min;
  Sub_00705944.F4C.FRecordManager.FField0576 := max;
end;

{ 0x6865A0 }
procedure LanGetOptimizedMinMaxFloat(var min, max: Single); stdcall;
begin
  min := Lan.FField0577;
  max := Lan.FField0576;
end;

{ 0x6865D4 }
procedure LanSetOptimizedMinMaxFloatDef(min, max: Single); stdcall;
begin
  XRecordManager.G008FA518 := min;
  XRecordManager.G008FA51C := max;
end;

{ 0x6865F0 }
procedure LanGetOptimizedMinMaxFloatDef(var min, max: Single); stdcall;
begin
  min := XRecordManager.G008FA518;
  max := XRecordManager.G008FA51C;
end;

{ 0x686610 }
function RecordPackagesCount: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0684.FCount;
end;

{ 0x686628 }
function RecordPackagesCursor: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FRecordPackagesCursor;
end;

{ 0x68663C }
function RecordPackagesSize(cursor: Integer): Integer; stdcall;
begin
  if Lan.Sub_00736774(cursor) <> nil then
    Result := TXPackage(Lan.Sub_00736774(cursor)).Sub_005B3E30
  else
    Result := 0;
end;

{ 0x68667C }
function RecordPackagesTotalSize: Integer; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.Sub_007367A0;
end;

{ 0x686690 }
function HTTPGetData(const url: AnsiString; const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer): AnsiString; stdcall;
begin
  try
    Result := GameUnit296.Sub_0067E180(url, conntimeout, recvtimeout, sendtimeout, maxfilesize);
  except
  end;
end;

{ 0x6866DC }
procedure HTTPGetPars(parser: Integer; const url: AnsiString; const conntimeout, recvtimeout, sendtimeout, maxfilesize: Integer); stdcall;
var
  S: AnsiString;
  St: TStringStream;
begin
  S := '';
  try
    try
      S := GameUnit296.Sub_0067E180(url, conntimeout, recvtimeout, sendtimeout, maxfilesize);
      St := TStringStream.Create(S);
      try
        TOSWParserStruct(PtrInt(parser)).Sub_008983A4(St);
      finally
        St.Free;
      end;
    except
    end;
  finally
    S := '';
  end;
end;

{ 0x6867A4 }
procedure LanPublicServerSelectFriends(limit: Integer; offset: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B65A4(limit, offset);
end;

{ 0x6867C4 }
procedure LanPublicServerUpdateFriends(friend: Integer; status: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B662C(friend, status);
end;

{ 0x6867E4 }
procedure LanPublicServerDeleteFriends(friend: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B66B4(friend);
end;

{ 0x686800 }
procedure LanPublicServerSelectChats(friend, limit, offset, stat: Integer); stdcall;
begin
  Lan.Sub_005B672C(friend, limit, offset, stat);
end;

{ 0x686828 }
procedure LanPublicServerInsertChats(recid, stat: Integer; mess: AnsiString); stdcall;
begin
  Lan.Sub_005B67CC(recid, stat, mess);
end;

{ 0x68687C }
procedure LanPublicServerUpdateChats(id: Integer; stat: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6894(id, stat);
end;

{ 0x68689C }
procedure LanPublicServerDeleteChats(id: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B691C(id);
end;

{ 0x6868B8 }
procedure LanPublicServerSelectClans(id, limit, offset, order: Integer); stdcall;
begin
  Lan.Sub_005B6994(id, limit, offset, order);
end;

{ 0x6868E0 }
procedure LanPublicServerInsertClans(clname: AnsiString; status: Integer); stdcall;
begin
  Sub_005B6A34(Lan, clname, status);
end;

{ 0x686930 }
procedure LanPublicServerUpdateClans(id, status: Integer; clname: AnsiString); stdcall;
begin
  Lan.Sub_005B6AF0(id, status, clname);
end;

{ 0x686984 }
procedure LanPublicServerDeleteClans(id: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6BB8(id);
end;

{ 0x6869A0 }
procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: Integer); stdcall;
begin
  Lan.Sub_005B6C30(userid, clanid, limit, offset);
end;

{ 0x6869C8 }
procedure LanPublicServerInsertMembers(clanid: Integer; userid: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6CD0(clanid, userid);
end;

{ 0x6869E8 }
procedure LanPublicServerDeleteMembers(clanid: Integer; userid: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6D58(clanid, userid);
end;

{ 0x686A08 }
procedure LanPublicServerSelectAdmins; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6DE0;
end;

{ 0x686A1C }
procedure LanPublicServerUpdateAdmins(userid: Integer; status: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6E4C(userid, status);
end;

{ 0x686A3C }
procedure LanPublicServerDeleteAdmins(userid: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6ED4(userid);
end;

{ 0x686A58 }
procedure LanPublicServerBanningAdmins(userid: Integer; ban: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6F4C(userid, ban);
end;

{ 0x686A78 }
procedure LanPublicServerSelectStats; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B6FD4;
end;

{ 0x686A8C }
procedure LanPublicServerUpdateStats; stdcall;
var
  A: array[0..129] of Integer;
  P: TOSWParserStruct;
  I, N: Integer;
begin
  P := Lan.FField0765.Sub_008959F8('stats');
  N := P.Sub_008959B0;
  for I := 0 to N - 1 do
    if I < $82 then
      A[I] := P.Sub_00895D5C(I).Sub_00895594;
  Lan.Sub_005B7040(A);
end;

{ 0x686B14 }
procedure LanPublicServerDeleteStats; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B70C8;
end;

{ 0x686B28 }
procedure LanPublicServerGetSessions; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B7134;
end;

{ 0x686B3C }
procedure LanPublicServerReconnection(masterid: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5CE0(masterid);
end;

{ 0x686B58 }
procedure LanPublicServerReconnectionBySID(sid: Integer); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B5D4C(sid);
end;

{ 0x686B74 }
function LanPublicServerIsReconnection: Boolean; stdcall;
begin
  Result := Sub_00705944.F4C.FRecordManager.FField0661;
end;

{ 0x686B88 }
procedure LanPublicServerPingLock; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B71A0;
end;

{ 0x686B9C }
procedure LanPublicServerPingUnlock; stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005B720C;
end;

{ 0x686BB0 }
function LanPublicServerGetClientSocketHost: AnsiString; stdcall;
begin
  Result := Lan.Sub_005BB11C;
end;

{ 0x686BCC }
procedure LanPublicServerSetClientSocketHost(const val: AnsiString); stdcall;
begin
  Sub_00705944.F4C.FRecordManager.Sub_005BB144(val);
end;

{ 0x686BE8 }
function LanPublicServerGetClientSocketPort: Integer; stdcall;
begin
  Result := Lan.Sub_005BB154;
end;

{ 0x686BFC }
procedure LanPublicServerSetClientSocketPort(val: Integer); stdcall;
begin
  Lan.Sub_005BB164(Word(val));
end;

{ 0x686C18 }
function LanMyInfoSessionID: Integer; stdcall;
var
  I: Integer;
  S: TXLanPublicServerSession;
begin
  if not Lan.Sub_005B72C0 then
  begin
    Result := 0;
    Exit;
  end;
  I := Lan.FPublicServer.Sub_005B35B8(Lan.FField0520);
  if I >= 0 then S := Lan.FPublicServer.Sub_005B3634(I) else S := nil;
  if S <> nil then Result := S.FSessionID else Result := 0;
end;

{ 0x67E420 }
function Sub_0067E420(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function IsLanGame(): Boolean', @IsLanGame);
  AUnit.Sub_0051A78C(' function IsLanReady(): Boolean', @IsLanReady);
  AUnit.Sub_0051A78C('procedure LanDoReady()', @LanDoReady);
  AUnit.Sub_0051A78C('procedure LanDoReadyDone()', @LanDoReadyDone);
  AUnit.Sub_0051A78C('procedure LanDoReadyForce()', @LanDoReadyForce);
  AUnit.Sub_0051A78C('procedure LanDoStart', @LanDoStart);
  AUnit.Sub_0051A78C(' function GetLanMode(): Integer', @GetLanMode);
  AUnit.Sub_0051A78C(' function GetLanGameState(): Integer', @GetLanGameState);
  AUnit.Sub_0051A78C('procedure SetLanGameState(val: Integer)', @SetLanGameState);
  AUnit.Sub_0051A78C('procedure LanKillClient(aip: Integer)', @LanKillClient);
  AUnit.Sub_0051A78C(' function GetRecordManagerGameMode: Integer', @GetRecordManagerGameMode);
  AUnit.Sub_0051A78C('procedure LanSetMyNick(const anick: String)', @LanSetMyNick);
  AUnit.Sub_0051A78C('procedure LanSetMyEmail(const aemail: String)', @LanSetMyEmail);
  AUnit.Sub_0051A78C('procedure LanSetMyCDKey(const akey: String)', @LanSetMyCDKey);
  AUnit.Sub_0051A78C('procedure LanSetMyCountry(const acountry: String)', @LanSetMyCountry);
  AUnit.Sub_0051A78C('procedure LanSetMyPassword(const apassword: String)', @LanSetMyPassword);
  AUnit.Sub_0051A78C('procedure LanSetMyProfInfo(const ainfo: String)', @LanSetMyProfInfo);
  AUnit.Sub_0051A78C('procedure LanPublicServerLogin', @LanPublicServerLogin);
  AUnit.Sub_0051A78C('procedure LanPublicServerRegister', @LanPublicServerRegister);
  AUnit.Sub_0051A78C('procedure LanPublicServerEnter(const ahost: String; aport: Integer)', @LanPublicServerEnter);
  AUnit.Sub_0051A78C('procedure LanPublicServerLeave', @LanPublicServerLeave);
  AUnit.Sub_0051A78C('procedure LanPublicServerCloseSession', @LanPublicServerCloseSession);
  AUnit.Sub_0051A78C('procedure LanPublicServerWrongCloseSession', @LanPublicServerWrongCloseSession);
  AUnit.Sub_0051A78C('procedure LanPublicServerUserExist(const semail: String)', @LanPublicServerUserExist);
  AUnit.Sub_0051A78C('procedure LanPublicServerForgotPassword(const semail: String)', @LanPublicServerForgotPassword);
  AUnit.Sub_0051A78C(' function IsLanPublicServerMode: Boolean', @IsLanPublicServerMode);
  AUnit.Sub_0051A78C('procedure LanPublicServerClientsToParser(iparser: Integer)', @LanPublicServerClientsToParser);
  AUnit.Sub_0051A78C('procedure LanPublicServerSessionsToParser(iparser: Integer)', @LanPublicServerSessionsToParser);
  AUnit.Sub_0051A78C('procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String)', @LanPublicServerSendMessage);
  AUnit.Sub_0051A78C('procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)', @LanPublicServerSendSessionMessage);
  AUnit.Sub_0051A78C('procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer)', @LanPublicServerSendSessionParser);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateClientInfo(idclient: Integer)', @LanPublicServerUpdateClientInfo);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateMySessionInfo', @LanPublicServerUpdateMySessionInfo);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateTopUsers(acount: Integer)', @LanPublicServerUpdateTopUsers);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateInfo', @LanPublicServerUpdateInfo);
  AUnit.Sub_0051A78C(' function LanPublicServerGetRegIDFrom: Integer', @LanPublicServerGetRegIDFrom);
  AUnit.Sub_0051A78C(' function LanPublicServerGetRegIDTo: Integer', @LanPublicServerGetRegIDTo);
  AUnit.Sub_0051A78C(' function LanPublicServerGetRegMessage: String', @LanPublicServerGetRegMessage);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer', @LanPublicServerGetClientTeamByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer', @LanPublicServerGetClientTeamByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean', @LanPublicServerGetClientSpecByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean', @LanPublicServerGetClientSpecByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean', @LanPublicServerGetClientInfoToParserByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean', @LanPublicServerGetClientInfoToParserByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String', @LanPublicServerGetClientNickByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientNickByClientID(aclientid: Integer): String', @LanPublicServerGetClientNickByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String', @LanPublicServerGetClientCountryByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String', @LanPublicServerGetClientCountryByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer', @LanPublicServerGetClientIDByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer', @LanPublicServerGetClientScoreByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer', @LanPublicServerGetClientScoreByClientID);
  AUnit.Sub_0051A78C('procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: boolean)', @LanPublicServerGetClientStatesByIndex);
  AUnit.Sub_0051A78C('procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: boolean)', @LanPublicServerGetClientStatesByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer', @LanPublicServerGetClientGamesPlayedByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer', @LanPublicServerGetClientGamesPlayedByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer', @LanPublicServerGetClientGamesWinByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer', @LanPublicServerGetClientGamesWinByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String', @LanPublicServerGetClientLastGamePlayedByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): String', @LanPublicServerGetClientLastGamePlayedByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String', @LanPublicServerGetClientInfoByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String', @LanPublicServerGetClientInfoByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer', @LanPublicServerGetClientPingtimeByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer', @LanPublicServerGetClientPingtimeByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean', @LanPublicServerGetSessionInfoToParserByIndex);
  AUnit.Sub_0051A78C(' function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean', @LanPublicServerGetSessionInfoToParserByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientsCount: Integer', @LanPublicServerGetClientsCount);
  AUnit.Sub_0051A78C(' function LanPublicServerGetSessionsCount: Integer', @LanPublicServerGetSessionsCount);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer', @LanPublicServerGetClientIndexByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer', @LanPublicServerGetClientIndexByClientNick);
  AUnit.Sub_0051A78C(' function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer', @LanPublicServerGetSessionIndexByClientID);
  AUnit.Sub_0051A78C(' function LanPublicServerProfScore: Integer', @LanPublicServerProfScore);
  AUnit.Sub_0051A78C(' function LanPublicServerProfCountry: String', @LanPublicServerProfCountry);
  AUnit.Sub_0051A78C(' function LanPublicServerProfGamesPlayed: Integer', @LanPublicServerProfGamesPlayed);
  AUnit.Sub_0051A78C(' function LanPublicServerProfGamesWin: Integer', @LanPublicServerProfGamesWin);
  AUnit.Sub_0051A78C(' function LanPublicServerProfLastGameTime: String', @LanPublicServerProfLastGameTime);
  AUnit.Sub_0051A78C(' function LanPublicServerProfInfo: String', @LanPublicServerProfInfo);
  AUnit.Sub_0051A78C('procedure LanTerminateGame', @LanTerminateGame);
  AUnit.Sub_0051A78C('procedure LanShutdown', @LanShutdown);
  AUnit.Sub_0051A78C('procedure LanSrvSetMapFile(const amap: String)', @LanSrvSetMapFile);
  AUnit.Sub_0051A78C('procedure LanSrvSetMoney(const amoney: Integer)', @LanSrvSetMoney);
  AUnit.Sub_0051A78C('procedure LanSrvSetFogOfWarMode(const amode: Boolean)', @LanSrvSetFogOfWarMode);
  AUnit.Sub_0051A78C('procedure LanSrvSetBattleFieldMode(const amode: Byte)', @LanSrvSetBattleFieldMode);
  AUnit.Sub_0051A78C('procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer)', @LanSrvSetClientScore);
  AUnit.Sub_0051A78C('procedure LanClSetMyTeam(const ateam: Integer)', @LanClSetMyTeam);
  AUnit.Sub_0051A78C('procedure LanClSetMyScore(const ascore: Integer)', @LanClSetMyScore);
  AUnit.Sub_0051A78C('procedure LanRefreshServersList', @LanRefreshServersList);
  AUnit.Sub_0051A78C('procedure LanGetServersListToParser(aparserhandle: Integer)', @LanGetServersListToParser);
  AUnit.Sub_0051A78C('procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers: Integer)', @LanCreateGame);
  AUnit.Sub_0051A78C('procedure LanRecreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers, asessionid: Integer)', @LanRecreateGame);
  AUnit.Sub_0051A78C('procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean)', @LanJoinGame);
  AUnit.Sub_0051A78C('procedure LanLockServer', @LanLockServer);
  AUnit.Sub_0051A78C(' function LanMyInfoHost: String', @LanMyInfoHost);
  AUnit.Sub_0051A78C(' function LanMyInfoIP: Integer', @LanMyInfoIP);
  AUnit.Sub_0051A78C(' function LanMyInfoID: Integer', @LanMyInfoID);
  AUnit.Sub_0051A78C(' function LanMyInfoSpec: Boolean', @LanMyInfoSpec);
  AUnit.Sub_0051A78C(' function LanMyInfoName: String', @LanMyInfoName);
  AUnit.Sub_0051A78C(' function LanMyInfoPlayer: String', @LanMyInfoPlayer);
  AUnit.Sub_0051A78C(' function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean', @LanGetServerInfoToParser);
  AUnit.Sub_0051A78C(' function LanIpToString(aip: Integer): String', @LanIpToString);
  AUnit.Sub_0051A78C(' function LanIpToInt(const aip: String): Integer', @LanIpToInt);
  AUnit.Sub_0051A78C(' function LanGetClientsCount: Integer', @LanGetClientsCount);
  AUnit.Sub_0051A78C(' function LanGetClientIDByIndex(aindex: Integer): Integer', @LanGetClientIDByIndex);
  AUnit.Sub_0051A78C(' function LanGetClientHostByIndex(aindex: Integer): String', @LanGetClientHostByIndex);
  AUnit.Sub_0051A78C(' function LanGetClientNameByIndex(aindex: Integer): String', @LanGetClientNameByIndex);
  AUnit.Sub_0051A78C(' function LanGetClientSpecByIndex(aindex: Integer): Boolean', @LanGetClientSpecByIndex);
  AUnit.Sub_0051A78C(' function LanGetClientIndexByID(aid: Integer): Integer', @LanGetClientIndexByID);
  AUnit.Sub_0051A78C(' function LanGetClientPlayerNameByIndex(aindex: Integer): String', @LanGetClientPlayerNameByIndex);
  AUnit.Sub_0051A78C('procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: String)', @LanSetClientPlayerNameByIndex);
  AUnit.Sub_0051A78C('procedure LanSendParser(const aid: Integer; const aparserhandle: Integer)', @LanSendParser);
  AUnit.Sub_0051A78C(' function LanSelectParser: Integer', @LanSelectParser);
  AUnit.Sub_0051A78C(' function LanGetParserID: Integer', @LanGetParserID);
  AUnit.Sub_0051A78C(' function GetRecordEnabled: Boolean', @GetRecordEnabled);
  AUnit.Sub_0051A78C('procedure SetRecordEnabled(const val: Boolean)', @SetRecordEnabled);
  AUnit.Sub_0051A78C(' function GetRecordInitializeEnabled: Boolean', @GetRecordInitializeEnabled);
  AUnit.Sub_0051A78C('procedure SetRecordInitializeEnabled(const val: Boolean)', @SetRecordInitializeEnabled);
  AUnit.Sub_0051A78C(' function GetRecordGroupEnabled: Boolean', @GetRecordGroupEnabled);
  AUnit.Sub_0051A78C('procedure SetRecordGroupEnabled(const val: Boolean)', @SetRecordGroupEnabled);
  AUnit.Sub_0051A78C('procedure RecordSynchBegin()', @RecordSynchBegin);
  AUnit.Sub_0051A78C('procedure RecordSynchBeginByHandle(handle: Integer)', @RecordSynchBeginByHandle);
  AUnit.Sub_0051A78C('procedure RecordSynchBeginGUI()', @RecordSynchBeginGUI);
  AUnit.Sub_0051A78C('procedure RecordSynchBeginMAP()', @RecordSynchBeginMAP);
  AUnit.Sub_0051A78C('procedure RecordSynchEnd()', @RecordSynchEnd);
  AUnit.Sub_0051A78C('procedure RecordSynchState(const name: String)', @RecordSynchState);
  AUnit.Sub_0051A78C('procedure RecordSynchStackIntByIndex(index: Integer)', @RecordSynchStackIntByIndex);
  AUnit.Sub_0051A78C('procedure RecordSynchStackIntByIndexTestChanges(index: Integer)', @RecordSynchStackIntByIndexTestChanges);
  AUnit.Sub_0051A78C('procedure RecordSynchStackFloatByIndex(index: Integer)', @RecordSynchStackFloatByIndex);
  AUnit.Sub_0051A78C('procedure RecordSynchStackFloatByIndexTestChanges(index: Integer)', @RecordSynchStackFloatByIndexTestChanges);
  AUnit.Sub_0051A78C('procedure RecordSynchStackStringByIndex(index: Integer)', @RecordSynchStackStringByIndex);
  AUnit.Sub_0051A78C('procedure RecordSynchStackStringByIndexTestChanges(index: Integer)', @RecordSynchStackStringByIndexTestChanges);
  AUnit.Sub_0051A78C('procedure RecordSynchStackIntByName(const name: String)', @RecordSynchStackIntByName);
  AUnit.Sub_0051A78C('procedure RecordSynchStackIntByNameTestChanges(const name: String)', @RecordSynchStackIntByNameTestChanges);
  AUnit.Sub_0051A78C('procedure RecordSynchStackFloatByName(const name: String)', @RecordSynchStackFloatByName);
  AUnit.Sub_0051A78C('procedure RecordSynchStackFloatByNameTestChanges(const name: String)', @RecordSynchStackFloatByNameTestChanges);
  AUnit.Sub_0051A78C('procedure RecordSynchStackStringByName(const name: String)', @RecordSynchStackStringByName);
  AUnit.Sub_0051A78C('procedure RecordSynchStackStringByNameTestChanges(const name: String)', @RecordSynchStackStringByNameTestChanges);
  AUnit.Sub_0051A78C('procedure RecordSynchIntRegister(const index: Integer)', @RecordSynchIntRegister);
  AUnit.Sub_0051A78C('procedure RecordSynchFloatRegister(const index: Integer)', @RecordSynchFloatRegister);
  AUnit.Sub_0051A78C('procedure RecordSynchStringRegister(const index: Integer)', @RecordSynchStringRegister);
  AUnit.Sub_0051A78C(' function LanGetSendDataThreadCount: Integer', @LanGetSendDataThreadCount);
  AUnit.Sub_0051A78C('procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer)', @LanSetSendDataThreadDeltaPriority);
  AUnit.Sub_0051A78C(' function LanGetSendDataThreadEnabled: Boolean', @LanGetSendDataThreadEnabled);
  AUnit.Sub_0051A78C('procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean)', @LanSetSendDataThreadEnabled);
  AUnit.Sub_0051A78C(' function RecordCustomBegin(const state: String): Boolean', @RecordCustomBegin);
  AUnit.Sub_0051A78C(' function RecordCustomBeginTagObject(const taghnd: Integer; const state: String): Boolean', @RecordCustomBeginTagObject);
  AUnit.Sub_0051A78C(' function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String): Boolean', @RecordCustomBeginStateMachine);
  AUnit.Sub_0051A78C(' function RecordCustomBeginGUI(const state: String): Boolean', @RecordCustomBeginGUI);
  AUnit.Sub_0051A78C(' function RecordCustomBeginMap(const state: String): Boolean', @RecordCustomBeginMap);
  AUnit.Sub_0051A78C('procedure RecordCustomEnd', @RecordCustomEnd);
  AUnit.Sub_0051A78C(' function RecordCustomWriteBeginBitFields: Boolean', @RecordCustomWriteBeginBitFields);
  AUnit.Sub_0051A78C(' function RecordCustomWriteBit(const value: Boolean): Boolean', @RecordCustomWriteBit);
  AUnit.Sub_0051A78C(' function RecordCustomWriteEndBitFields: Boolean', @RecordCustomWriteEndBitFields);
  AUnit.Sub_0051A78C(' function RecordCustomWriteString(const value: String): Boolean', @RecordCustomWriteString);
  AUnit.Sub_0051A78C(' function RecordCustomWriteShortString(const value: String): Boolean', @RecordCustomWriteShortString);
  AUnit.Sub_0051A78C(' function RecordCustomWriteInteger(const value: Integer): Boolean', @RecordCustomWriteInteger);
  AUnit.Sub_0051A78C(' function RecordCustomWriteInt24(const value: Integer): Boolean', @RecordCustomWriteInt24);
  AUnit.Sub_0051A78C(' function RecordCustomWriteSmallInt(const value: SmallInt): Boolean', @RecordCustomWriteSmallInt);
  AUnit.Sub_0051A78C(' function RecordCustomWriteWord(const value: Word): Boolean', @RecordCustomWriteWord);
  AUnit.Sub_0051A78C(' function RecordCustomWriteByte(const value: Byte): Boolean', @RecordCustomWriteByte);
  AUnit.Sub_0051A78C(' function RecordCustomWriteBoolean(const value: Boolean): Boolean', @RecordCustomWriteBoolean);
  AUnit.Sub_0051A78C(' function RecordCustomWriteFloat(const value: Float): Boolean', @RecordCustomWriteFloat);
  AUnit.Sub_0051A78C(' function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float): Boolean', @RecordCustomWritePackedFloat);
  AUnit.Sub_0051A78C(' function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean', @RecordCustomWriteBuffer);
  AUnit.Sub_0051A78C(' function RecordCustomBeginReadBitFields: Boolean', @RecordCustomBeginReadBitFields);
  AUnit.Sub_0051A78C(' function RecordCustomReadBit: Boolean', @RecordCustomReadBit);
  AUnit.Sub_0051A78C(' function RecordCustomEndReadBitFields: Boolean', @RecordCustomEndReadBitFields);
  AUnit.Sub_0051A78C(' function RecordCustomReadString: String', @RecordCustomReadString);
  AUnit.Sub_0051A78C(' function RecordCustomReadShortString: String', @RecordCustomReadShortString);
  AUnit.Sub_0051A78C(' function RecordCustomReadInteger: Integer', @RecordCustomReadInteger);
  AUnit.Sub_0051A78C(' function RecordCustomReadInt24: Integer', @RecordCustomReadInt24);
  AUnit.Sub_0051A78C(' function RecordCustomReadSmallInt: Smallint', @RecordCustomReadSmallInt);
  AUnit.Sub_0051A78C(' function RecordCustomReadWord: Word', @RecordCustomReadWord);
  AUnit.Sub_0051A78C(' function RecordCustomReadByte: Byte', @RecordCustomReadByte);
  AUnit.Sub_0051A78C(' function RecordCustomReadBoolean: Boolean', @RecordCustomReadBoolean);
  AUnit.Sub_0051A78C(' function RecordCustomReadFloat: Float', @RecordCustomReadFloat);
  AUnit.Sub_0051A78C(' function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float', @RecordCustomReadPackedFloat);
  AUnit.Sub_0051A78C(' function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean', @RecordCustomReadBuffer);
  AUnit.Sub_0051A78C(' function RecordCustomGetReadPackageSize: Integer', @RecordCustomGetReadPackageSize);
  AUnit.Sub_0051A78C(' function RecordCustomGetWritePackageSize: Integer', @RecordCustomGetWritePackageSize);
  AUnit.Sub_0051A78C('procedure LanSetNoDelayOption(opt: boolean)', @LanSetNoDelayOption);
  AUnit.Sub_0051A78C(' function LanGetNoDelayOption: boolean', @LanGetNoDelayOption);
  AUnit.Sub_0051A78C('procedure LanSetCustErrHandler(val: boolean)', @LanSetCustErrHandler);
  AUnit.Sub_0051A78C(' function LanGetCustErrHandler: boolean', @LanGetCustErrHandler);
  AUnit.Sub_0051A78C(' function LanGetCustErrEvent: integer', @LanGetCustErrEvent);
  AUnit.Sub_0051A78C('procedure LanSetCustErrCode(val: integer)', @LanSetCustErrCode);
  AUnit.Sub_0051A78C(' function LanGetCustErrCode: integer', @LanGetCustErrCode);
  AUnit.Sub_0051A78C('procedure LanSetOptimizedPackage(val: integer)', @LanSetOptimizedPackage);
  AUnit.Sub_0051A78C(' function LanGetOptimizedPackage: integer', @LanGetOptimizedPackage);
  AUnit.Sub_0051A78C('procedure LanSetOptimizedPackageDef(val: integer)', @LanSetOptimizedPackageDef);
  AUnit.Sub_0051A78C(' function LanGetOptimizedPackageDef: integer', @LanGetOptimizedPackageDef);
  AUnit.Sub_0051A78C('procedure LanSetOptimizedMinMaxFloat(min, max: float)', @LanSetOptimizedMinMaxFloat);
  AUnit.Sub_0051A78C('procedure LanGetOptimizedMinMaxFloat(var min, max: float)', @LanGetOptimizedMinMaxFloat);
  AUnit.Sub_0051A78C('procedure LanSetOptimizedMinMaxFloatDef(min, max: float)', @LanSetOptimizedMinMaxFloatDef);
  AUnit.Sub_0051A78C('procedure LanGetOptimizedMinMaxFloatDef(var min, max: float)', @LanGetOptimizedMinMaxFloatDef);
  AUnit.Sub_0051A78C(' function RecordPackagesCount: Integer', @RecordPackagesCount);
  AUnit.Sub_0051A78C(' function RecordPackagesCursor: Integer', @RecordPackagesCursor);
  AUnit.Sub_0051A78C(' function RecordPackagesSize(cursor: Integer): Integer', @RecordPackagesSize);
  AUnit.Sub_0051A78C(' function RecordPackagesTotalSize: Integer', @RecordPackagesTotalSize);
  AUnit.Sub_0051A78C(' function HTTPGetData(const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer): string', @HTTPGetData);
  AUnit.Sub_0051A78C('procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer)', @HTTPGetPars);
  AUnit.Sub_0051A78C('procedure LanPublicServerSelectFriends(limit, offset: integer)', @LanPublicServerSelectFriends);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateFriends(friend, status: integer)', @LanPublicServerUpdateFriends);
  AUnit.Sub_0051A78C('procedure LanPublicServerDeleteFriends(friend: integer)', @LanPublicServerDeleteFriends);
  AUnit.Sub_0051A78C('procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer)', @LanPublicServerSelectChats);
  AUnit.Sub_0051A78C('procedure LanPublicServerInsertChats(recid, stat: integer; mess: string)', @LanPublicServerInsertChats);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateChats(id, stat: integer)', @LanPublicServerUpdateChats);
  AUnit.Sub_0051A78C('procedure LanPublicServerDeleteChats(id: integer)', @LanPublicServerDeleteChats);
  AUnit.Sub_0051A78C('procedure LanPublicServerSelectClans(id, limit, offset, order: integer)', @LanPublicServerSelectClans);
  AUnit.Sub_0051A78C('procedure LanPublicServerInsertClans(clname: string; status: integer)', @LanPublicServerInsertClans);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateClans(id, status: integer; clname: string)', @LanPublicServerUpdateClans);
  AUnit.Sub_0051A78C('procedure LanPublicServerDeleteClans(id: integer)', @LanPublicServerDeleteClans);
  AUnit.Sub_0051A78C('procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer)', @LanPublicServerSelectMembers);
  AUnit.Sub_0051A78C('procedure LanPublicServerInsertMembers(clanid, userid: integer)', @LanPublicServerInsertMembers);
  AUnit.Sub_0051A78C('procedure LanPublicServerDeleteMembers(clanid, userid: integer)', @LanPublicServerDeleteMembers);
  AUnit.Sub_0051A78C('procedure LanPublicServerSelectAdmins()', @LanPublicServerSelectAdmins);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateAdmins(userid, status: integer)', @LanPublicServerUpdateAdmins);
  AUnit.Sub_0051A78C('procedure LanPublicServerDeleteAdmins(userid: integer)', @LanPublicServerDeleteAdmins);
  AUnit.Sub_0051A78C('procedure LanPublicServerBanningAdmins(userid, ban: integer)', @LanPublicServerBanningAdmins);
  AUnit.Sub_0051A78C('procedure LanPublicServerSelectStats()', @LanPublicServerSelectStats);
  AUnit.Sub_0051A78C('procedure LanPublicServerUpdateStats()', @LanPublicServerUpdateStats);
  AUnit.Sub_0051A78C('procedure LanPublicServerDeleteStats()', @LanPublicServerDeleteStats);
  AUnit.Sub_0051A78C('procedure LanPublicServerGetSessions()', @LanPublicServerGetSessions);
  AUnit.Sub_0051A78C('procedure LanPublicServerReconnection(masterid: integer)', @LanPublicServerReconnection);
  AUnit.Sub_0051A78C('procedure LanPublicServerReconnectionBySID(sid: integer)', @LanPublicServerReconnectionBySID);
  AUnit.Sub_0051A78C(' function LanPublicServerIsReconnection(): boolean', @LanPublicServerIsReconnection);
  AUnit.Sub_0051A78C('procedure LanPublicServerPingLock()', @LanPublicServerPingLock);
  AUnit.Sub_0051A78C('procedure LanPublicServerPingUnlock()', @LanPublicServerPingUnlock);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientSocketHost: string', @LanPublicServerGetClientSocketHost);
  AUnit.Sub_0051A78C('procedure LanPublicServerSetClientSocketHost(const val: string)', @LanPublicServerSetClientSocketHost);
  AUnit.Sub_0051A78C(' function LanPublicServerGetClientSocketPort: integer', @LanPublicServerGetClientSocketPort);
  AUnit.Sub_0051A78C('procedure LanPublicServerSetClientSocketPort(val: integer)', @LanPublicServerSetClientSocketPort);
  AUnit.Sub_0051A78C(' function LanMyInfoSessionID: integer', @LanMyInfoSessionID);
  AUnit.Sub_0051A444('gLanEvent', dsBase.Sub_0051F560, @Var_009048F0);
  AUnit.Sub_0051A444('gLanUID', dsBase.Sub_0051F560, @Var_009048F4);
  AUnit.Sub_0051A620('leNone = 0');
  AUnit.Sub_0051A620('leReady = 1');
  AUnit.Sub_0051A620('leTerminated = 2');
  AUnit.Sub_0051A620('leDisconnect = 3');
  AUnit.Sub_0051A620('leConnect = 4');
  AUnit.Sub_0051A620('leError = 5');
  AUnit.Sub_0051A620('leParser = 6');
  AUnit.Sub_0051A620('leClientInfo = 7');
  AUnit.Sub_0051A620('leServerInfo = 8');
  AUnit.Sub_0051A620('leLocalSrvList = 9');
  AUnit.Sub_0051A620('leShutdown = 10');
  AUnit.Sub_0051A620('leShellGetAuth = 11');
  AUnit.Sub_0051A620('leShellValidEmail = 12');
  AUnit.Sub_0051A620('leShellInvalidEmail = 13');
  AUnit.Sub_0051A620('leShellLogged = 14');
  AUnit.Sub_0051A620('leShellCoreVersionFailed = 15');
  AUnit.Sub_0051A620('leShellDataVersionFailed = 16');
  AUnit.Sub_0051A620('leShellAuthClientFailed = 17');
  AUnit.Sub_0051A620('leShellAuthBannedFailed = 18');
  AUnit.Sub_0051A620('leShellAuthCDKeyFailed = 19');
  AUnit.Sub_0051A620('leShellRegClientFailed = 20');
  AUnit.Sub_0051A620('leShellRegCDKeyFailed = 21');
  AUnit.Sub_0051A620('leShellRegDataFailed = 22');
  AUnit.Sub_0051A620('leShellMessage = 23');
  AUnit.Sub_0051A620('leShellSessionMessage = 24');
  AUnit.Sub_0051A620('leShellSessionCreate = 25');
  AUnit.Sub_0051A620('leShellSessionJoin = 26');
  AUnit.Sub_0051A620('leShellSessionLeave = 29');
  AUnit.Sub_0051A620('leShellSessionLock = 27');
  AUnit.Sub_0051A620('leShellSessionClose = 28');
  AUnit.Sub_0051A620('leShellSessionKick = 31');
  AUnit.Sub_0051A620('leShellSessionInfo = 30');
  AUnit.Sub_0051A620('leShellClientInfo = 32');
  AUnit.Sub_0051A620('leShellClientConnected = 33');
  AUnit.Sub_0051A620('leShellClientDisconnected = 34');
  AUnit.Sub_0051A620('leShellClientUpdateInfo = 35');
  AUnit.Sub_0051A620('leShellUpdateTopList = 36');
  AUnit.Sub_0051A620('leSessionParser = 37');
  AUnit.Sub_0051A620('leShellServerInfo = 38');
  AUnit.Sub_0051A620('leInvalidSynch = 39');
  AUnit.Sub_0051A620('leGenerate = 40');
  AUnit.Sub_0051A620('leLoaded = 41');
  AUnit.Sub_0051A620('leSessionRecreate = 42');
  AUnit.Sub_0051A620('leSessionRejoin = 43');
  AUnit.Sub_0051A620('lePingInfo 44');
  AUnit.Sub_0051A620('leSelectFriends 45');
  AUnit.Sub_0051A620('leSelectChats 46');
  AUnit.Sub_0051A620('leSelectClans 47');
  AUnit.Sub_0051A620('leSelectMembers 48');
  AUnit.Sub_0051A620('leSelectAdmins 49');
  AUnit.Sub_0051A620('leSelectStats 50');
  AUnit.Sub_0051A620('leGetSessions 51');
  AUnit.Sub_0051A620('leChecksumFailed 52');
  Result := True;
end;

end.
