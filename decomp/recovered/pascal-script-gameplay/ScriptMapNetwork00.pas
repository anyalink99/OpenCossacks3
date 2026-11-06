unit ScriptMapNetwork00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure SetMapValue(const key:AnsiString;const value:AnsiString);stdcall;
procedure SetMapIntValue(const key:AnsiString;value:Integer);stdcall;
function GetMapIntValue(const key:AnsiString):Integer;stdcall;
function GetMapBoolValue(const key:AnsiString):Boolean;stdcall;
procedure SetMapBoolValue(const key:AnsiString;value:Boolean);stdcall;
procedure SetMapValueInd(index:Integer;const value:AnsiString);stdcall;
function GetMapIntValueInd(index:Integer):Integer;stdcall;
procedure SetMapIntValueInd(index:Integer;value:Integer);stdcall;
function GetMapBoolValueInd(index:Integer):Boolean;stdcall;
procedure SetMapBoolValueInd(index:Integer;value:Boolean);stdcall;
procedure MapClearStateMachine();stdcall;
procedure MapClearStates();stdcall;
procedure MapSetInitState(const state:AnsiString);stdcall;
function MapGetInitState():AnsiString;stdcall;
procedure MapSetSaveState(const state:AnsiString);stdcall;
function MapGetSaveState():AnsiString;stdcall;
procedure MapSetLoadState(const state:AnsiString);stdcall;
function MapGetLoadState():AnsiString;stdcall;
procedure MapSetLoadFullState(const state:AnsiString);stdcall;
function MapGetLoadFullState():AnsiString;stdcall;
procedure MapSetStateMachineStore(val:Boolean);stdcall;
function MapGetStateMachineStore():Boolean;stdcall;
procedure MapSetStackStore(val:Boolean);stdcall;
function MapGetStackStore():Boolean;stdcall;
procedure MapSetStateMachineReset(val:Boolean);stdcall;
function MapGetStateMachineReset():Boolean;stdcall;
procedure MapSetInfoStructStore(val:Boolean);stdcall;
function MapGetInfoStructStore():Boolean;stdcall;
procedure MapSetInfoStructReset(val:Boolean);stdcall;
function MapGetInfoStructReset():Boolean;stdcall;
function MapGetInitMachineFileName():AnsiString;stdcall;
procedure MapGenerateUniqueId();stdcall;
procedure ClearTrackNodeList(const group:AnsiString);stdcall;
function GetTrackNodeCount():Integer;stdcall;
procedure ReflectTrackNodeConnections();stdcall;
function GetTrackNodeNeighboursCountByHandle(tnhandle:Integer):Integer;stdcall;
function GetLayerTrackNodesCount(layer:Integer):Integer;stdcall;
function GetTrackNodeHandleByLayerByIndex(layer:Integer;index:Integer):Integer;stdcall;
function GetTrackNodeLayerByHandle(tnhandle:Integer):Integer;stdcall;
function GetTrackNodesCountByGroup(const agroup:AnsiString):Integer;stdcall;
procedure SetTrackNodeBoundedByHandle(tnhandle:Integer;cbounded:Boolean);stdcall;
procedure SetTrackNodeFOVByHandle(tnhandle:Integer;fov:Single);stdcall;
function GetTrackNodeNameByHandle(tnhandle:Integer):AnsiString;stdcall;
procedure SetTrackNodeNameByHandle(tnhandle:Integer;const aname:AnsiString);stdcall;
function GetTrackNodeTPCount():Integer;stdcall;
function GetTrackNodeEnabledByHandle(tnhandle:Integer):Boolean;stdcall;
procedure SetTrackNodeEnabledByHandle(tnhandle:Integer;aenabled:Boolean);stdcall;
procedure SetTrackNodeDistFactorByHandle(tnhandle:Integer;adistfactor:Single);stdcall;
function GetTrackNodeNameByIndex(index:Integer):AnsiString;stdcall;
procedure SetTrackNodeNameByIndex(index:Integer;const name:AnsiString);stdcall;
function GetActiveTrackNodeListIndex():Integer;stdcall;
function IsLanGame():Boolean;stdcall;
function IsLanReady():Boolean;stdcall;
procedure LanDoReady();stdcall;
procedure LanDoReadyDone();stdcall;
procedure LanDoReadyForce();stdcall;
procedure LanDoStart();stdcall;
function GetLanMode():Integer;stdcall;
function GetLanGameState():Integer;stdcall;
procedure SetLanGameState(val:Integer);stdcall;
procedure LanKillClient(aip:Integer);stdcall;
function GetRecordManagerGameMode():Integer;stdcall;
procedure LanSetMyNick(const anick:AnsiString);stdcall;
procedure LanSetMyEmail(const aemail:AnsiString);stdcall;
procedure LanSetMyCDKey(const akey:AnsiString);stdcall;
procedure LanSetMyCountry(const acountry:AnsiString);stdcall;
procedure LanSetMyPassword(const apassword:AnsiString);stdcall;
procedure LanSetMyProfInfo(const ainfo:AnsiString);stdcall;
procedure LanPublicServerLogin();stdcall;
procedure LanPublicServerRegister();stdcall;
procedure LanPublicServerEnter(const ahost:AnsiString;aport:Integer);stdcall;
procedure LanPublicServerLeave();stdcall;
procedure LanPublicServerCloseSession();stdcall;
procedure LanPublicServerWrongCloseSession();stdcall;
procedure LanPublicServerUserExist(const semail:AnsiString);stdcall;
function IsLanPublicServerMode():Boolean;stdcall;
procedure LanPublicServerSendMessage(idprivate:Integer;const smsg:AnsiString);stdcall;
procedure LanPublicServerSendSessionMessage(idprivate:Integer;const smsg:AnsiString);stdcall;
procedure LanPublicServerSendSessionParser(idprivate:Integer;idparser:Integer;parserhandle:Integer);stdcall;
procedure LanPublicServerUpdateClientInfo(idclient:Integer);stdcall;
procedure LanPublicServerUpdateMySessionInfo();stdcall;
procedure LanPublicServerUpdateTopUsers(acount:Integer);stdcall;
procedure LanPublicServerUpdateInfo();stdcall;
function LanPublicServerGetRegIDFrom():Integer;stdcall;
function LanPublicServerGetRegIDTo():Integer;stdcall;
function LanPublicServerGetRegMessage():AnsiString;stdcall;
function LanPublicServerGetClientsCount():Integer;stdcall;
function LanPublicServerProfScore():Integer;stdcall;
function LanPublicServerProfCountry():AnsiString;stdcall;
function LanPublicServerProfGamesPlayed():Integer;stdcall;
function LanPublicServerProfGamesWin():Integer;stdcall;
function LanPublicServerProfInfo():AnsiString;stdcall;
procedure LanSrvSetMapFile(const amap:AnsiString);stdcall;
procedure LanSrvSetMoney(amoney:Integer);stdcall;
procedure LanSrvSetFogOfWarMode(amode:Boolean);stdcall;
procedure LanSrvSetBattleFieldMode(amode:Byte);stdcall;
procedure LanSrvSetClientScore(aclientid:Integer;ascore:Integer);stdcall;
procedure LanClSetMyTeam(ateam:Integer);stdcall;
procedure LanClSetMyScore(ascore:Integer);stdcall;
procedure LanRefreshServersList();stdcall;
procedure LanLockServer();stdcall;
function LanMyInfoHost():AnsiString;stdcall;
function LanMyInfoIP():Integer;stdcall;
function LanMyInfoID():Integer;stdcall;
function LanMyInfoName():AnsiString;stdcall;
function LanMyInfoPlayer():AnsiString;stdcall;
function LanIpToString(aip:Integer):AnsiString;stdcall;
function LanIpToInt(const aip:AnsiString):Integer;stdcall;
function LanGetClientsCount():Integer;stdcall;
procedure LanSendParser(aid:Integer;aparserhandle:Integer);stdcall;
function LanGetParserID():Integer;stdcall;
function GetRecordEnabled():Boolean;stdcall;
procedure SetRecordEnabled(val:Boolean);stdcall;
function GetRecordInitializeEnabled():Boolean;stdcall;
procedure SetRecordInitializeEnabled(val:Boolean);stdcall;
function GetRecordGroupEnabled():Boolean;stdcall;
procedure SetRecordGroupEnabled(val:Boolean);stdcall;
procedure RecordSynchEnd();stdcall;
procedure RecordSynchIntRegister(index:Integer);stdcall;
procedure RecordSynchFloatRegister(index:Integer);stdcall;
procedure RecordSynchStringRegister(index:Integer);stdcall;
function LanGetSendDataThreadCount():Integer;stdcall;
procedure LanSetSendDataThreadDeltaPriority(deltapriority:Integer);stdcall;
function LanGetSendDataThreadEnabled():Boolean;stdcall;
procedure LanSetSendDataThreadEnabled(threadsenabled:Boolean);stdcall;
procedure LanSetNoDelayOption(opt:Boolean);stdcall;
function LanGetNoDelayOption():Boolean;stdcall;
procedure LanSetCustErrHandler(val:Boolean);stdcall;
function LanGetCustErrHandler():Boolean;stdcall;
function LanGetCustErrEvent():Integer;stdcall;
procedure LanSetCustErrCode(val:Integer);stdcall;
function LanGetCustErrCode():Integer;stdcall;
procedure LanSetOptimizedPackage(val:Integer);stdcall;
function LanGetOptimizedPackage():Integer;stdcall;
function RecordPackagesCount():Integer;stdcall;
function RecordPackagesCursor():Integer;stdcall;
function RecordPackagesSize(cursor:Integer):Integer;stdcall;
function RecordPackagesTotalSize():Integer;stdcall;
procedure LanPublicServerSelectFriends(limit:Integer;offset:Integer);stdcall;
procedure LanPublicServerUpdateFriends(friend:Integer;status:Integer);stdcall;
procedure LanPublicServerDeleteFriends(friend:Integer);stdcall;
procedure LanPublicServerUpdateChats(id:Integer;stat:Integer);stdcall;
procedure LanPublicServerDeleteChats(id:Integer);stdcall;
procedure LanPublicServerDeleteClans(id:Integer);stdcall;
procedure LanPublicServerInsertMembers(clanid:Integer;userid:Integer);stdcall;
procedure LanPublicServerDeleteMembers(clanid:Integer;userid:Integer);stdcall;
procedure LanPublicServerSelectAdmins();stdcall;
procedure LanPublicServerUpdateAdmins(userid:Integer;status:Integer);stdcall;
procedure LanPublicServerDeleteAdmins(userid:Integer);stdcall;
procedure LanPublicServerBanningAdmins(userid:Integer;ban:Integer);stdcall;
procedure LanPublicServerSelectStats();stdcall;
procedure LanPublicServerDeleteStats();stdcall;
procedure LanPublicServerGetSessions();stdcall;
procedure LanPublicServerReconnection(masterid:Integer);stdcall;
procedure LanPublicServerReconnectionBySID(sid:Integer);stdcall;
function LanPublicServerIsReconnection():Boolean;stdcall;
procedure LanPublicServerPingLock();stdcall;
procedure LanPublicServerPingUnlock();stdcall;
procedure LanPublicServerSetClientSocketHost(const val:AnsiString);stdcall;
procedure LanPublicServerSetClientSocketPort(val:Integer);stdcall;
implementation
{ Script: procedure SetMapValue(const key: String; const value: String) }
procedure SetMapValue(const key:AnsiString;const value:AnsiString);stdcall;
begin

 N00863FD0_Void_Pointer_AnsiString_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
end;

{ Script: procedure SetMapIntValue(const key: String; value: Integer) }
procedure SetMapIntValue(const key:AnsiString;value:Integer);stdcall;
begin

 N008640F4_Void_Pointer_AnsiString_Integer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
end;

{ Script:  function GetMapIntValue(const key: String): Integer }
function GetMapIntValue(const key:AnsiString):Integer;stdcall;
begin

 Result:=N0086409C_Integer_Pointer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
end;

{ Script:  function GetMapBoolValue(const key: String): Boolean }
function GetMapBoolValue(const key:AnsiString):Boolean;stdcall;
begin

 Result:=N0086414C_Boolean_Pointer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
end;

{ Script: procedure SetMapBoolValue(const key: String; value: Boolean) }
procedure SetMapBoolValue(const key:AnsiString;value:Boolean);stdcall;
begin

 N008641D8_Void_Pointer_AnsiString_Boolean(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
end;

{ Script: procedure SetMapValueInd(index: Integer; const value: String) }
procedure SetMapValueInd(index:Integer;const value:AnsiString);stdcall;
begin

 N0086422C_Void_Pointer_Integer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
end;

{ Script:  function GetMapIntValueInd(index: Integer): Integer }
function GetMapIntValueInd(index:Integer):Integer;stdcall;
begin

 Result:=N008642F8_Integer_Pointer_Integer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script: procedure SetMapIntValueInd(index: Integer; value: Integer) }
procedure SetMapIntValueInd(index:Integer;value:Integer);stdcall;
begin

 N00864350_Void_Pointer_Integer_Integer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
end;

{ Script:  function GetMapBoolValueInd(index: Integer): Boolean }
function GetMapBoolValueInd(index:Integer):Boolean;stdcall;
begin

 Result:=N008643A8_Boolean_Pointer_Integer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script: procedure SetMapBoolValueInd(index: Integer; value: Boolean) }
procedure SetMapBoolValueInd(index:Integer;value:Boolean);stdcall;
begin

 N0086444C_Void_Pointer_Integer_Boolean(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
end;

{ Script: procedure MapClearStateMachine }
procedure MapClearStateMachine();stdcall;
begin

 N008628BC_Void_Pointer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure MapClearStates }
procedure MapClearStates();stdcall;
begin

 N008628F4_Void_Pointer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure MapSetInitState(const state: String) }
procedure MapSetInitState(const state:AnsiString);stdcall;
begin

 PField44_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=state;
end;

{ Script:  function MapGetInitState : String }
function MapGetInitState():AnsiString;stdcall;
begin

 Result:=PField44_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetSaveState(const state : String) }
procedure MapSetSaveState(const state:AnsiString);stdcall;
begin

 PField48_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=state;
end;

{ Script:  function MapGetSaveState : String }
function MapGetSaveState():AnsiString;stdcall;
begin

 Result:=PField48_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetLoadState(const state : String) }
procedure MapSetLoadState(const state:AnsiString);stdcall;
begin

 PField4C_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=state;
end;

{ Script:  function MapGetLoadState : String }
function MapGetLoadState():AnsiString;stdcall;
begin

 Result:=PField4C_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetLoadFullState(const state : String) }
procedure MapSetLoadFullState(const state:AnsiString);stdcall;
begin

 PField50_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=state;
end;

{ Script:  function MapGetLoadFullState : String }
function MapGetLoadFullState():AnsiString;stdcall;
begin

 Result:=PField50_AnsiString(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetStateMachineStore(const val : Boolean) }
procedure MapSetStateMachineStore(val:Boolean);stdcall;
begin

 PField56_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function MapGetStateMachineStore : Boolean }
function MapGetStateMachineStore():Boolean;stdcall;
begin

 Result:=PField56_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetStackStore(const val : Boolean) }
procedure MapSetStackStore(val:Boolean);stdcall;
begin

 PField54_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function MapGetStackStore : Boolean }
function MapGetStackStore():Boolean;stdcall;
begin

 Result:=PField54_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetStateMachineReset(const val : Boolean) }
procedure MapSetStateMachineReset(val:Boolean);stdcall;
begin

 PField55_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function MapGetStateMachineReset : Boolean }
function MapGetStateMachineReset():Boolean;stdcall;
begin

 Result:=PField55_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetInfoStructStore(const val : Boolean) }
procedure MapSetInfoStructStore(val:Boolean);stdcall;
begin

 PField8C_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function MapGetInfoStructStore : Boolean }
function MapGetInfoStructStore():Boolean;stdcall;
begin

 Result:=PField8C_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapSetInfoStructReset(const val : Boolean) }
procedure MapSetInfoStructReset(val:Boolean);stdcall;
begin

 PField8D_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function MapGetInfoStructReset : Boolean }
function MapGetInfoStructReset():Boolean;stdcall;
begin

 Result:=PField8D_Boolean(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function MapGetInitMachineFileName : String }
function MapGetInitMachineFileName():AnsiString;stdcall;
begin

 Result:=PField20_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapGenerateUniqueId }
procedure MapGenerateUniqueId();stdcall;
begin

 N0073A814_Void_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure ClearTrackNodeList(const group: String) }
procedure ClearTrackNodeList(const group:AnsiString);stdcall;
begin

 N007E5220_Void_Pointer_AnsiString(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),group);
end;

{ Script:  function GetTrackNodeCount : Integer }
function GetTrackNodeCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value))^.Value;
end;

{ Script: procedure ReflectTrackNodeConnections }
procedure ReflectTrackNodeConnections();stdcall;
begin

 N007E4F34_Void_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value));
end;

{ Script:  function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer }
function GetTrackNodeNeighboursCountByHandle(tnhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle);
 if Obj<>nil then Result:=PField8_Integer(PField28_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetLayerTrackNodesCount(const layer : Integer) : Integer }
function GetLayerTrackNodesCount(layer:Integer):Integer;stdcall;
begin

 Result:=N007E5CE4_Integer_Pointer_Integer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),layer);
end;

{ Script:  function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer }
function GetTrackNodeHandleByLayerByIndex(layer:Integer;index:Integer):Integer;stdcall;
begin

 Result:=N007E5D1C_Integer_Pointer_Integer_Integer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),layer,index);
end;

{ Script:  function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer }
function GetTrackNodeLayerByHandle(tnhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle);
 if Obj<>nil then Result:=PField20_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetTrackNodesCountByGroup(const agroup : String) : Integer }
function GetTrackNodesCountByGroup(const agroup:AnsiString):Integer;stdcall;
begin

 Result:=N007E5E24_Integer_Pointer_AnsiString(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),agroup);
end;

{ Script: procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded : Boolean) }
procedure SetTrackNodeBoundedByHandle(tnhandle:Integer;cbounded:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then PField2C_Boolean(Obj)^.Value:=cbounded;
end;

{ Script: procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float) }
procedure SetTrackNodeFOVByHandle(tnhandle:Integer;fov:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then PField48_Single(Obj)^.Value:=fov;
end;

{ Script:  function GetTrackNodeNameByHandle(const tnhandle : Integer) : String }
function GetTrackNodeNameByHandle(tnhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then Result:=PField8_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String) }
procedure SetTrackNodeNameByHandle(tnhandle:Integer;const aname:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then PField8_AnsiString(Obj)^.Value:=aname;
end;

{ Script:  function GetTrackNodeTPCount : Integer }
function GetTrackNodeTPCount():Integer;stdcall;
begin

 Result:=PField8_Integer(PField1C_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value))^.Value)^.Value;
end;

{ Script:  function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean }
function GetTrackNodeEnabledByHandle(tnhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then Result:=PField4C_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled : Boolean) }
procedure SetTrackNodeEnabledByHandle(tnhandle:Integer;aenabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then PField4C_Boolean(Obj)^.Value:=aenabled;
end;

{ Script: procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor : Float) }
procedure SetTrackNodeDistFactorByHandle(tnhandle:Integer;adistfactor:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_Pointer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)),tnhandle);
 if Obj<>nil then PField1C_Single(Obj)^.Value:=adistfactor;
end;

{ Script:  function GetTrackNodeNameByIndex(const index : Integer) : String }
function GetTrackNodeNameByIndex(index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N007E4A40_Pointer_Pointer_Integer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),index);
 if Obj<>nil then Result:=PField8_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetTrackNodeNameByIndex(const index : Integer; const name : String) }
procedure SetTrackNodeNameByIndex(index:Integer;const name:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007E4A40_Pointer_Pointer_Integer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),index);
 if Obj<>nil then PField8_AnsiString(Obj)^.Value:=name;
end;

{ Script:  function GetActiveTrackNodeListIndex : Integer }
function GetActiveTrackNodeListIndex():Integer;stdcall;
begin

 Result:=PField1C_Integer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)^.Value;
end;

{ Script:  function IsLanGame(): Boolean }
function IsLanGame():Boolean;stdcall;
begin

 Result:=(PField1C_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value<>0);
end;

{ Script:  function IsLanReady(): Boolean }
function IsLanReady():Boolean;stdcall;
begin

 if PFieldE8_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value then Result:=(PFieldE8_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value=3) else Result:=False;
end;

{ Script: procedure LanDoReady() }
procedure LanDoReady();stdcall;
begin

 N00736F54_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanDoReadyDone() }
procedure LanDoReadyDone();stdcall;
begin

 N00736FC4_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanDoReadyForce() }
procedure LanDoReadyForce();stdcall;
begin

 N00737034_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanDoStart }
procedure LanDoStart();stdcall;
begin

 N00736EE4_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetLanMode(): Integer }
function GetLanMode():Integer;stdcall;
begin

 Result:=PField1C_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function GetLanGameState(): Integer }
function GetLanGameState():Integer;stdcall;
begin

 Result:=PFieldE8_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetLanGameState(val: Integer) }
procedure SetLanGameState(val:Integer);stdcall;
begin

 PFieldE8_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=Byte(val);
end;

{ Script: procedure LanKillClient(aip: Integer) }
procedure LanKillClient(aip:Integer);stdcall;
begin

 N005B5BA0_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aip);
end;

{ Script:  function GetRecordManagerGameMode: Integer }
function GetRecordManagerGameMode():Integer;stdcall;
begin

 Result:=PFieldF1_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanSetMyNick(const anick: String) }
procedure LanSetMyNick(const anick:AnsiString);stdcall;
begin

 N005B72C8_Void_Pointer_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,anick);
end;

{ Script: procedure LanSetMyEmail(const aemail: String) }
procedure LanSetMyEmail(const aemail:AnsiString);stdcall;
begin

 PField88_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=aemail;
end;

{ Script: procedure LanSetMyCDKey(const akey: String) }
procedure LanSetMyCDKey(const akey:AnsiString);stdcall;
begin

 PField94_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=akey;
end;

{ Script: procedure LanSetMyCountry(const acountry: String) }
procedure LanSetMyCountry(const acountry:AnsiString);stdcall;
begin

 PField90_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=acountry;
end;

{ Script: procedure LanSetMyPassword(const apassword: String) }
procedure LanSetMyPassword(const apassword:AnsiString);stdcall;
begin

 PField8C_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=apassword;
end;

{ Script: procedure LanSetMyProfInfo(const ainfo: String) }
procedure LanSetMyProfInfo(const ainfo:AnsiString);stdcall;
begin

 PFieldC0_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=ainfo;
end;

{ Script: procedure LanPublicServerLogin }
procedure LanPublicServerLogin();stdcall;
begin

 N005BAF0C_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerRegister }
procedure LanPublicServerRegister();stdcall;
begin

 N005BAFC8_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerEnter(const ahost: String; aport: Integer) }
procedure LanPublicServerEnter(const ahost:AnsiString;aport:Integer);stdcall;
begin

 begin N005B5CC8_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);N005B5DB8_Void_Pointer_AnsiString_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,ahost,aport); end;
end;

{ Script: procedure LanPublicServerLeave }
procedure LanPublicServerLeave();stdcall;
begin

 N005B5E20_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerCloseSession }
procedure LanPublicServerCloseSession();stdcall;
begin

 N005B5E88_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerWrongCloseSession }
procedure LanPublicServerWrongCloseSession();stdcall;
begin

 N005B5F08_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerUserExist(const semail: String) }
procedure LanPublicServerUserExist(const semail:AnsiString);stdcall;
begin

 N005B5F80_Void_Pointer_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,semail);
end;

{ Script:  function IsLanPublicServerMode: Boolean }
function IsLanPublicServerMode():Boolean;stdcall;
begin

 Result:=N005B72C0_Boolean_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String) }
procedure LanPublicServerSendMessage(idprivate:Integer;const smsg:AnsiString);stdcall;
begin

 N005B6070_Void_Pointer_Integer_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,idprivate,smsg);
end;

{ Script: procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String) }
procedure LanPublicServerSendSessionMessage(idprivate:Integer;const smsg:AnsiString);stdcall;
begin

 N005B6114_Void_Pointer_Integer_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,idprivate,smsg);
end;

{ Script: procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer) }
procedure LanPublicServerSendSessionParser(idprivate:Integer;idparser:Integer;parserhandle:Integer);stdcall;
var Input2:Integer;Obj:Pointer;
begin
 Input2:=parserhandle;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input2);
 if Obj<>nil then N005B61B8_Void_Pointer_Integer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,idprivate,idparser,Input2);
end;

{ Script: procedure LanPublicServerUpdateClientInfo(idclient: Integer) }
procedure LanPublicServerUpdateClientInfo(idclient:Integer);stdcall;
begin

 N005B6448_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,idclient);
end;

{ Script: procedure LanPublicServerUpdateMySessionInfo }
procedure LanPublicServerUpdateMySessionInfo();stdcall;
begin

 N005B64C0_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerUpdateTopUsers(acount: Integer) }
procedure LanPublicServerUpdateTopUsers(acount:Integer);stdcall;
begin

 N005B652C_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,acount);
end;

{ Script: procedure LanPublicServerUpdateInfo }
procedure LanPublicServerUpdateInfo();stdcall;
begin

 N005B63D4_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function LanPublicServerGetRegIDFrom: Integer }
function LanPublicServerGetRegIDFrom():Integer;stdcall;
begin

 Result:=PField98_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerGetRegIDTo: Integer }
function LanPublicServerGetRegIDTo():Integer;stdcall;
begin

 Result:=PField9C_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerGetRegMessage: String }
function LanPublicServerGetRegMessage():AnsiString;stdcall;
begin

 Result:=PFieldA0_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerGetClientsCount: Integer }
function LanPublicServerGetClientsCount():Integer;stdcall;
begin

 if N005B72C0_Boolean_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) then Result:=N005B362C_Integer_Pointer(PField7C_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value) else Result:=0;
end;

{ Script:  function LanPublicServerProfScore: Integer }
function LanPublicServerProfScore():Integer;stdcall;
begin

 Result:=PFieldA8_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerProfCountry: String }
function LanPublicServerProfCountry():AnsiString;stdcall;
begin

 Result:=PField90_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerProfGamesPlayed: Integer }
function LanPublicServerProfGamesPlayed():Integer;stdcall;
begin

 Result:=PFieldAC_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerProfGamesWin: Integer }
function LanPublicServerProfGamesWin():Integer;stdcall;
begin

 Result:=PFieldB0_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanPublicServerProfInfo: String }
function LanPublicServerProfInfo():AnsiString;stdcall;
begin

 Result:=PFieldC0_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanSrvSetMapFile(const amap: String) }
procedure LanSrvSetMapFile(const amap:AnsiString);stdcall;
begin

 N005B5664_Void_Pointer_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,amap);
end;

{ Script: procedure LanSrvSetMoney(const amoney: Integer) }
procedure LanSrvSetMoney(amoney:Integer);stdcall;
begin

 N005B569C_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,amoney);
end;

{ Script: procedure LanSrvSetFogOfWarMode(const amode: Boolean) }
procedure LanSrvSetFogOfWarMode(amode:Boolean);stdcall;
begin

 N005B5690_Void_Pointer_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,amode);
end;

{ Script: procedure LanSrvSetBattleFieldMode(const amode: Byte) }
procedure LanSrvSetBattleFieldMode(amode:Byte);stdcall;
begin

 N005B5684_Void_Pointer_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,amode);
end;

{ Script: procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer) }
procedure LanSrvSetClientScore(aclientid:Integer;ascore:Integer);stdcall;
begin

 N005B56A8_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aclientid,ascore);
end;

{ Script: procedure LanClSetMyTeam(const ateam: Integer) }
procedure LanClSetMyTeam(ateam:Integer);stdcall;
begin

 N005B575C_Void_Pointer_Byte(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(ateam));
end;

{ Script: procedure LanClSetMyScore(const ascore: Integer) }
procedure LanClSetMyScore(ascore:Integer);stdcall;
begin

 N005B5754_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,ascore);
end;

{ Script: procedure LanRefreshServersList }
procedure LanRefreshServersList();stdcall;
begin

 N005BA9D0_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanLockServer }
procedure LanLockServer();stdcall;
begin

 N005B5768_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function LanMyInfoHost: String }
function LanMyInfoHost():AnsiString;stdcall;
begin
 Result:=N005A3DA0_AnsiString_NoArgs;
end;

{ Script:  function LanMyInfoIP: Integer }
function LanMyInfoIP():Integer;stdcall;
begin

 Result:=N005BAF04_Integer_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function LanMyInfoID: Integer }
function LanMyInfoID():Integer;stdcall;
begin

 Result:=PField80_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanMyInfoName: String }
function LanMyInfoName():AnsiString;stdcall;
begin

 Result:=PField84_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanMyInfoPlayer: String }
function LanMyInfoPlayer():AnsiString;stdcall;
begin

 Result:=PField4_AnsiString(N00736B08_Pointer_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script:  function LanIpToString(aip: Integer): String }
function LanIpToString(aip:Integer):AnsiString;stdcall;
begin
 Result:=N005B4CC4_AnsiString_Integer(aip);
end;

{ Script:  function LanIpToInt(const aip: String): Integer }
function LanIpToInt(const aip:AnsiString):Integer;stdcall;
begin
 Result:=N005B4CB0_Integer_AnsiString(aip);
end;

{ Script:  function LanGetClientsCount: Integer }
function LanGetClientsCount():Integer;stdcall;
begin

 if PField1C_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value then Result:=N005BAB34_Integer_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) else Result:=0;
end;

{ Script: procedure LanSendParser(const aid: Integer; const aparserhandle: Integer) }
procedure LanSendParser(aid:Integer;aparserhandle:Integer);stdcall;
var Input1:Integer;Obj:Pointer;
begin
 Input1:=aparserhandle;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input1);
 if Obj<>nil then N005BAE28_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aid,Input1);
end;

{ Script:  function LanGetParserID: Integer }
function LanGetParserID():Integer;stdcall;
begin

 Result:=PField78_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function GetRecordEnabled: Boolean }
function GetRecordEnabled():Boolean;stdcall;
begin

 Result:=PField130_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetRecordEnabled(const val: Boolean) }
procedure SetRecordEnabled(val:Boolean);stdcall;
begin

 PField130_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function GetRecordInitializeEnabled: Boolean }
function GetRecordInitializeEnabled():Boolean;stdcall;
begin

 Result:=PField132_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetRecordInitializeEnabled(const val: Boolean) }
procedure SetRecordInitializeEnabled(val:Boolean);stdcall;
begin

 PField132_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function GetRecordGroupEnabled: Boolean }
function GetRecordGroupEnabled():Boolean;stdcall;
begin

 Result:=PField131_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetRecordGroupEnabled(const val: Boolean) }
procedure SetRecordGroupEnabled(val:Boolean);stdcall;
begin

 PField131_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script: procedure RecordSynchEnd() }
procedure RecordSynchEnd();stdcall;
begin

 N00733B68_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure RecordSynchIntRegister(const index: Integer) }
procedure RecordSynchIntRegister(index:Integer);stdcall;
begin

 N00733E7C_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,index);
end;

{ Script: procedure RecordSynchFloatRegister(const index: Integer) }
procedure RecordSynchFloatRegister(index:Integer);stdcall;
begin

 N00733D50_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,index);
end;

{ Script: procedure RecordSynchStringRegister(const index: Integer) }
procedure RecordSynchStringRegister(index:Integer);stdcall;
begin

 N00733FB0_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,index);
end;

{ Script:  function LanGetSendDataThreadCount: Integer }
function LanGetSendDataThreadCount():Integer;stdcall;
begin

 Result:=N005BB308_Integer_Pointer(PFieldC4_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer) }
procedure LanSetSendDataThreadDeltaPriority(deltapriority:Integer);stdcall;
begin

 PField48_Integer(PFieldC4_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=deltapriority;
end;

{ Script:  function LanGetSendDataThreadEnabled: Boolean }
function LanGetSendDataThreadEnabled():Boolean;stdcall;
begin

 Result:=PField133_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean) }
procedure LanSetSendDataThreadEnabled(threadsenabled:Boolean);stdcall;
begin

 PField133_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=threadsenabled;
end;

{ Script: procedure LanSetNoDelayOption(opt: boolean) }
procedure LanSetNoDelayOption(opt:Boolean);stdcall;
begin

 N005BA098_Void_Pointer_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,opt);
end;

{ Script:  function LanGetNoDelayOption: boolean }
function LanGetNoDelayOption():Boolean;stdcall;
begin

 Result:=PFieldC8_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanSetCustErrHandler(val: boolean) }
procedure LanSetCustErrHandler(val:Boolean);stdcall;
begin

 PFieldC9_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function LanGetCustErrHandler: boolean }
function LanGetCustErrHandler():Boolean;stdcall;
begin

 Result:=PFieldC9_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function LanGetCustErrEvent: integer }
function LanGetCustErrEvent():Integer;stdcall;
begin

 Result:=PFieldCC_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanSetCustErrCode(val: integer) }
procedure LanSetCustErrCode(val:Integer);stdcall;
begin

 PFieldD0_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function LanGetCustErrCode: integer }
function LanGetCustErrCode():Integer;stdcall;
begin

 Result:=PFieldD0_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanSetOptimizedPackage(val: integer) }
procedure LanSetOptimizedPackage(val:Integer);stdcall;
begin

 PField13C_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function LanGetOptimizedPackage: integer }
function LanGetOptimizedPackage():Integer;stdcall;
begin

 Result:=PField13C_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function RecordPackagesCount: Integer }
function RecordPackagesCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PFieldFC_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
end;

{ Script:  function RecordPackagesCursor: Integer }
function RecordPackagesCursor():Integer;stdcall;
begin

 Result:=PField100_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function RecordPackagesSize(cursor: Integer): Integer }
function RecordPackagesSize(cursor:Integer):Integer;stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=cursor;Obj:=N00736774_Pointer_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Input0);
 if Obj<>nil then Result:=N005B3E30_Integer_Pointer(N00736774_Pointer_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Input0)) else Result:=0;
end;

{ Script:  function RecordPackagesTotalSize: Integer }
function RecordPackagesTotalSize():Integer;stdcall;
begin

 Result:=N007367A0_Integer_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerSelectFriends(limit, offset: integer) }
procedure LanPublicServerSelectFriends(limit:Integer;offset:Integer);stdcall;
begin

 N005B65A4_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,limit,offset);
end;

{ Script: procedure LanPublicServerUpdateFriends(friend, status: integer) }
procedure LanPublicServerUpdateFriends(friend:Integer;status:Integer);stdcall;
begin

 N005B662C_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,friend,status);
end;

{ Script: procedure LanPublicServerDeleteFriends(friend: integer) }
procedure LanPublicServerDeleteFriends(friend:Integer);stdcall;
begin

 N005B66B4_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,friend);
end;

{ Script: procedure LanPublicServerUpdateChats(id, stat: integer) }
procedure LanPublicServerUpdateChats(id:Integer;stat:Integer);stdcall;
begin

 N005B6894_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,id,stat);
end;

{ Script: procedure LanPublicServerDeleteChats(id: integer) }
procedure LanPublicServerDeleteChats(id:Integer);stdcall;
begin

 N005B691C_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,id);
end;

{ Script: procedure LanPublicServerDeleteClans(id: integer) }
procedure LanPublicServerDeleteClans(id:Integer);stdcall;
begin

 N005B6BB8_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,id);
end;

{ Script: procedure LanPublicServerInsertMembers(clanid, userid: integer) }
procedure LanPublicServerInsertMembers(clanid:Integer;userid:Integer);stdcall;
begin

 N005B6CD0_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,clanid,userid);
end;

{ Script: procedure LanPublicServerDeleteMembers(clanid, userid: integer) }
procedure LanPublicServerDeleteMembers(clanid:Integer;userid:Integer);stdcall;
begin

 N005B6D58_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,clanid,userid);
end;

{ Script: procedure LanPublicServerSelectAdmins() }
procedure LanPublicServerSelectAdmins();stdcall;
begin

 N005B6DE0_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerUpdateAdmins(userid, status: integer) }
procedure LanPublicServerUpdateAdmins(userid:Integer;status:Integer);stdcall;
begin

 N005B6E4C_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,userid,status);
end;

{ Script: procedure LanPublicServerDeleteAdmins(userid: integer) }
procedure LanPublicServerDeleteAdmins(userid:Integer);stdcall;
begin

 N005B6ED4_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,userid);
end;

{ Script: procedure LanPublicServerBanningAdmins(userid, ban: integer) }
procedure LanPublicServerBanningAdmins(userid:Integer;ban:Integer);stdcall;
begin

 N005B6F4C_Void_Pointer_Integer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,userid,ban);
end;

{ Script: procedure LanPublicServerSelectStats() }
procedure LanPublicServerSelectStats();stdcall;
begin

 N005B6FD4_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerDeleteStats() }
procedure LanPublicServerDeleteStats();stdcall;
begin

 N005B70C8_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerGetSessions() }
procedure LanPublicServerGetSessions();stdcall;
begin

 N005B7134_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerReconnection(masterid: integer) }
procedure LanPublicServerReconnection(masterid:Integer);stdcall;
begin

 N005B5CE0_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,masterid);
end;

{ Script: procedure LanPublicServerReconnectionBySID(sid: integer) }
procedure LanPublicServerReconnectionBySID(sid:Integer);stdcall;
begin

 N005B5D4C_Void_Pointer_Integer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,sid);
end;

{ Script:  function LanPublicServerIsReconnection(): boolean }
function LanPublicServerIsReconnection():Boolean;stdcall;
begin

 Result:=PFieldD4_Boolean(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure LanPublicServerPingLock() }
procedure LanPublicServerPingLock();stdcall;
begin

 N005B71A0_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerPingUnlock() }
procedure LanPublicServerPingUnlock();stdcall;
begin

 N005B720C_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure LanPublicServerSetClientSocketHost(const val: string) }
procedure LanPublicServerSetClientSocketHost(const val:AnsiString);stdcall;
begin

 N005BB144_Void_Pointer_AnsiString(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,val);
end;

{ Script: procedure LanPublicServerSetClientSocketPort(val: integer) }
procedure LanPublicServerSetClientSocketPort(val:Integer);stdcall;
begin

 N005BB164_Void_Pointer_Word(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Word(val));
end;

end.
