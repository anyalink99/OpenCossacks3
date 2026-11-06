unit ScriptQueriesParsers00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetPFXFireFXManagerFireBurst(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerFireBurst(const managername:AnsiString;val:Single);stdcall;
function GetPFXFireFXManagerFireRadius(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerFireRadius(const managername:AnsiString;val:Single);stdcall;
function GetPFXFireFXManagerDisabled(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXFireFXManagerDisabled(const managername:AnsiString;val:Boolean);stdcall;
function GetPFXFireFXManagerPaused(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXFireFXManagerPaused(const managername:AnsiString;val:Boolean);stdcall;
function GetPFXFireFXManagerParticleInterval(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerParticleInterval(const managername:AnsiString;val:Single);stdcall;
function GetPFXFireFXManagerUseInterval(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXFireFXManagerUseInterval(const managername:AnsiString;val:Boolean);stdcall;
function GetPFXFireFXManagerNoZWrite(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXFireFXManagerNoZWrite(const managername:AnsiString;val:Boolean);stdcall;
procedure QueryMachineDestroy();stdcall;
procedure QueryMachineSaveToParserFile(const filename:AnsiString);stdcall;
procedure QueryMachineLoadFromParserFile(const filename:AnsiString);stdcall;
procedure QueryMachineCustomSaveToParserFile(const filename:AnsiString);stdcall;
procedure QueryMachineCustomLoadFromParserFile(const filename:AnsiString);stdcall;
function QueryMachineCustomQueryLast():Integer;stdcall;
function QueryMachineCustomQueryGet(const id:AnsiString):Integer;stdcall;
procedure QueryMachineCustomQueryDelete(const id:AnsiString);stdcall;
procedure QueryMachineCustomQueryDeleteLast();stdcall;
function QueryMachineCustomQueryCreate(const id:AnsiString):Integer;stdcall;
procedure QueryMachineCustomQueriesClear();stdcall;
function QueryMachineCustomQueriesCount():Integer;stdcall;
function QueryMachineGetStateMachineHandle():Integer;stdcall;
function QueryMachineIsResultHandle(handle:Integer):Boolean;stdcall;
function QueryMachineIsQueryHandle(handle:Integer):Boolean;stdcall;
function QueryMachineIsExecutedEvent():Boolean;stdcall;
function QueryMachineGetExecutedHandle():Integer;stdcall;
function QueryMachineGetOnInitial():AnsiString;stdcall;
procedure QueryMachineSetOnInitial(const val:AnsiString);stdcall;
function QueryMachineGetOnAfterLoad():AnsiString;stdcall;
procedure QueryMachineSetOnAfterLoad(const val:AnsiString);stdcall;
function QueryMachineGetOnBeforeSave():AnsiString;stdcall;
procedure QueryMachineSetOnBeforeSave(const val:AnsiString);stdcall;
function QueryMachineGetCustomOnInitial():AnsiString;stdcall;
procedure QueryMachineSetCustomOnInitial(const val:AnsiString);stdcall;
function QueryMachineGetCustomOnAfterLoad():AnsiString;stdcall;
procedure QueryMachineSetCustomOnAfterLoad(const val:AnsiString);stdcall;
function QueryMachineGetCustomOnBeforeSave():AnsiString;stdcall;
procedure QueryMachineSetCustomOnBeforeSave(const val:AnsiString);stdcall;
function QueryMachineGetQueriesHandle():Integer;stdcall;
function QueryMachineGetCustomQueriesHandle():Integer;stdcall;
procedure QueryMachineQueriesDelete(querieshandle:Integer;index:Integer);stdcall;
function QueryMachineQueriesCount(querieshandle:Integer):Integer;stdcall;
procedure QueryMachineQueriesClear(querieshandle:Integer);stdcall;
function QueryMachineQueryGetQueries(queryhandle:Integer):Integer;stdcall;
procedure QueryMachineQueryDoCreateExecute(queryhandle:Integer);stdcall;
procedure QueryMachineQueryDoParserExecute(queryhandle:Integer);stdcall;
procedure QueryMachineQueryDoCloseExecute(queryhandle:Integer);stdcall;
procedure QueryMachineQueryDoProgressExecute(queryhandle:Integer);stdcall;
function QueryMachineQueryGetResults(queryhandle:Integer):Integer;stdcall;
function QueryMachineQueryGetID(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetID(queryhandle:Integer;const cid:AnsiString);stdcall;
function QueryMachineQueryGetTable(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetTable(queryhandle:Integer;const table:AnsiString);stdcall;
function QueryMachineQueryGetKey(queryhandle:Integer):AnsiString;stdcall;
function QueryMachineQueryGetKeyValue(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetKey(queryhandle:Integer;const key:AnsiString);stdcall;
procedure QueryMachineQuerySetClear(queryhandle:Integer;clear:Boolean);stdcall;
procedure QueryMachineQuerySetHistory(queryhandle:Integer;history:Boolean);stdcall;
function QueryMachineQueryGetIcon(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetIcon(queryhandle:Integer;const icon:AnsiString);stdcall;
function QueryMachineQueryGetStyle(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetStyle(queryhandle:Integer;const style:AnsiString);stdcall;
function QueryMachineQueryGetCaption(queryhandle:Integer):AnsiString;stdcall;
function QueryMachineQueryGetCaptionValue(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetCaption(queryhandle:Integer;const caption:AnsiString);stdcall;
function QueryMachineQueryGetBackgroundImage(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetBackgroundImage(queryhandle:Integer;const backgroundimage:AnsiString);stdcall;
function QueryMachineQueryGetPriority(queryhandle:Integer):Integer;stdcall;
procedure QueryMachineQuerySetPriority(queryhandle:Integer;priority:Integer);stdcall;
function QueryMachineQueryGetOnCreate(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetOnCreate(queryhandle:Integer;const oncreate:AnsiString);stdcall;
function QueryMachineQueryGetOnParser(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetOnParser(queryhandle:Integer;const onparser:AnsiString);stdcall;
function QueryMachineQueryGetOnClose(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetOnClose(queryhandle:Integer;const onclose:AnsiString);stdcall;
function QueryMachineQueryGetOnProgress(queryhandle:Integer):AnsiString;stdcall;
procedure QueryMachineQuerySetOnProgress(queryhandle:Integer;const onprogress:AnsiString);stdcall;
function QueryMachineQueryGetEnable(queryhandle:Integer):Boolean;stdcall;
procedure QueryMachineQuerySetEnable(queryhandle:Integer;enable:Boolean);stdcall;
function QueryMachineQueryGetVisible(queryhandle:Integer):Boolean;stdcall;
procedure QueryMachineQuerySetVisible(queryhandle:Integer;visible:Boolean);stdcall;
function QueryMachineQueryGetUnique(queryhandle:Integer):Boolean;stdcall;
procedure QueryMachineQuerySetUnique(queryhandle:Integer;unique:Boolean);stdcall;
function QueryMachineQueryGetUniqueEnable(queryhandle:Integer):Boolean;stdcall;
procedure QueryMachineQuerySetUniqueEnable(queryhandle:Integer;uniqueenable:Boolean);stdcall;
function QueryMachineQueryGetCustomParserHandle(queryhandle:Integer):Integer;stdcall;
function QueryMachineResultsGetQuery(resultshandle:Integer):Integer;stdcall;
procedure QueryMachineResultsDelete(resultshandle:Integer;index:Integer);stdcall;
function QueryMachineResultsCount(resultshandle:Integer):Integer;stdcall;
procedure QueryMachineResultsClear(resultshandle:Integer);stdcall;
function QueryMachineResultGetResults(resulthandle:Integer):Integer;stdcall;
procedure QueryMachineResultDoParserExecute(resulthandle:Integer);stdcall;
procedure QueryMachineResultDoCreateExecute(resulthandle:Integer);stdcall;
procedure QueryMachineResultDoSelectExecute(resulthandle:Integer);stdcall;
procedure QueryMachineResultDoTargetCollideExecute(resulthandle:Integer);stdcall;
procedure QueryMachineResultDoTargetUncollideExecute(resulthandle:Integer);stdcall;
function QueryMachineResultGetID(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetID(resulthandle:Integer;const cid:AnsiString);stdcall;
function QueryMachineResultGetTable(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTable(resulthandle:Integer;const table:AnsiString);stdcall;
function QueryMachineResultGetKey(resulthandle:Integer):AnsiString;stdcall;
function QueryMachineResultGetKeyValue(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetKey(resulthandle:Integer;const key:AnsiString);stdcall;
function QueryMachineResultGetEnable(resulthandle:Integer):Boolean;stdcall;
procedure QueryMachineResultSetEnable(resulthandle:Integer;enable:Boolean);stdcall;
function QueryMachineResultGetVisible(resulthandle:Integer):Boolean;stdcall;
procedure QueryMachineResultSetVisible(resulthandle:Integer;visible:Boolean);stdcall;
function QueryMachineResultGetNextQuery(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetNextQuery(resulthandle:Integer;const nextQuery:AnsiString);stdcall;
function QueryMachineResultGetIcon(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetIcon(resulthandle:Integer;const icon:AnsiString);stdcall;
function QueryMachineResultGetStyle(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetStyle(resulthandle:Integer;const style:AnsiString);stdcall;
function QueryMachineResultGetOnParser(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetOnParser(resulthandle:Integer;const onparser:AnsiString);stdcall;
function QueryMachineResultGetOnCreate(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetOnCreate(resulthandle:Integer;const oncreate:AnsiString);stdcall;
function QueryMachineResultGetOnSelect(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetOnSelect(resulthandle:Integer;const onselect:AnsiString);stdcall;
function QueryMachineResultGetTagInteger(resulthandle:Integer):Integer;stdcall;
procedure QueryMachineResultSetTagInteger(resulthandle:Integer;taginteger:Integer);stdcall;
function QueryMachineResultGetTagString(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTagString(resulthandle:Integer;const tagstring:AnsiString);stdcall;
function QueryMachineResultGetTagFloat(resulthandle:Integer):Single;stdcall;
procedure QueryMachineResultSetTagFloat(resulthandle:Integer;tagfloat:Single);stdcall;
function QueryMachineResultGetTargetObject(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTargetObject(resulthandle:Integer;const targetobject:AnsiString);stdcall;
function QueryMachineResultGetTargetUniqID(resulthandle:Integer):Integer;stdcall;
procedure QueryMachineResultSetTargetUniqID(resulthandle:Integer;targetuniqid:Integer);stdcall;
function QueryMachineResultGetTargetPlayerName(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTargetPlayerName(resulthandle:Integer;const targetplayername:AnsiString);stdcall;
function QueryMachineResultGetTargetCustomName(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTargetCustomName(resulthandle:Integer;const targetcustomname:AnsiString);stdcall;
function QueryMachineResultGetTargetQueryID(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTargetQueryID(resulthandle:Integer;const targetqueryid:AnsiString);stdcall;
function QueryMachineResultGetTargetMarkerID(resulthandle:Integer):Integer;stdcall;
procedure QueryMachineResultSetTargetMarkerID(resulthandle:Integer;targetmarkerid:Integer);stdcall;
function QueryMachineResultGetTargetDoCollide(resulthandle:Integer):Boolean;stdcall;
procedure QueryMachineResultSetTargetDoCollide(resulthandle:Integer;targetdocollide:Boolean);stdcall;
function QueryMachineResultGetTargetDoUncollide(resulthandle:Integer):Boolean;stdcall;
procedure QueryMachineResultSetTargetDoUncollide(resulthandle:Integer;targetdouncollide:Boolean);stdcall;
function QueryMachineResultGetTargetOnCollide(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTargetOnCollide(resulthandle:Integer;const targetoncollide:AnsiString);stdcall;
function QueryMachineResultGetTargetOnUncollide(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetTargetOnUncollide(resulthandle:Integer;const targetonuncollide:AnsiString);stdcall;
function QueryMachineResultGetDisableQueryID(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetDisableQueryID(resulthandle:Integer;const val:AnsiString);stdcall;
function QueryMachineResultGetDisableResultID(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetDisableResultID(resulthandle:Integer;const val:AnsiString);stdcall;
function QueryMachineResultGetNextResultID(resulthandle:Integer):AnsiString;stdcall;
procedure QueryMachineResultSetNextResultID(resulthandle:Integer;const val:AnsiString);stdcall;
function QueryMachineResultGetCustomParserHandle(resulthandle:Integer):Integer;stdcall;
procedure QueryMachineQuestSaveToParserFile(const filename:AnsiString);stdcall;
procedure QueryMachineQuestLoadFromParserFile(const filename:AnsiString);stdcall;
function QueryMachineQuestQueryLast():Integer;stdcall;
implementation
{ Script:  function GetPFXFireFXManagerFireBurst(const managername: String): Float }
function GetPFXFireFXManagerFireBurst(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006E001C;
begin
 Obj:=PBorrowed006E001C(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField70_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerFireBurst(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerFireBurst(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField70_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerFireRadius(const managername: String): Float }
function GetPFXFireFXManagerFireRadius(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006E00A0;
begin
 Obj:=PBorrowed006E00A0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField74_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerFireRadius(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerFireRadius(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField74_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerDisabled(const managername: String): Boolean }
function GetPFXFireFXManagerDisabled(const managername:AnsiString):Boolean;stdcall;
label Missing;
var Obj:PBorrowed006E0124;
begin
 Obj:=PBorrowed006E0124(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField78_Boolean(Obj^.At10)^.Value;
 Exit;
Missing: Result:=False;
end;

{ Script: procedure SetPFXFireFXManagerDisabled(const managername: String; const val: Boolean) }
procedure SetPFXFireFXManagerDisabled(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField78_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerPaused(const managername: String): Boolean }
function GetPFXFireFXManagerPaused(const managername:AnsiString):Boolean;stdcall;
label Missing;
var Obj:PBorrowed006E01A0;
begin
 Obj:=PBorrowed006E01A0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField79_Boolean(Obj^.At10)^.Value;
 Exit;
Missing: Result:=False;
end;

{ Script: procedure SetPFXFireFXManagerPaused(const managername: String; const val: Boolean) }
procedure SetPFXFireFXManagerPaused(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField79_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerParticleInterval(const managername: String): Float }
function GetPFXFireFXManagerParticleInterval(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006E021C;
begin
 Obj:=PBorrowed006E021C(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField5C_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerParticleInterval(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerParticleInterval(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField5C_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerUseInterval(const managername: String): Boolean }
function GetPFXFireFXManagerUseInterval(const managername:AnsiString):Boolean;stdcall;
label Missing;
var Obj:PBorrowed006E02A0;
begin
 Obj:=PBorrowed006E02A0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField7A_Boolean(Obj^.At10)^.Value;
 Exit;
Missing: Result:=False;
end;

{ Script: procedure SetPFXFireFXManagerUseInterval(const managername: String; const val: Boolean) }
procedure SetPFXFireFXManagerUseInterval(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField7A_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerNoZWrite(const managername: String): Boolean }
function GetPFXFireFXManagerNoZWrite(const managername:AnsiString):Boolean;stdcall;
label Missing;
var Obj:PBorrowed006E031C;
begin
 Obj:=PBorrowed006E031C(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField7B_Boolean(Obj^.At10)^.Value;
 Exit;
Missing: Result:=False;
end;

{ Script: procedure SetPFXFireFXManagerNoZWrite(const managername: String; const val: Boolean) }
procedure SetPFXFireFXManagerNoZWrite(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField7B_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script: procedure QueryMachineDestroy }
procedure QueryMachineDestroy();stdcall;
begin

 N00705E8C_Void_Pointer(N00705944_Pointer_NoArgs);
end;

{ Script: procedure QueryMachineSaveToParserFile(const filename : String) }
procedure QueryMachineSaveToParserFile(const filename:AnsiString);stdcall;
begin

 N005E3518_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure QueryMachineLoadFromParserFile(const filename : String) }
procedure QueryMachineLoadFromParserFile(const filename:AnsiString);stdcall;
begin

 N005E3574_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure QueryMachineCustomSaveToParserFile(const filename : String) }
procedure QueryMachineCustomSaveToParserFile(const filename:AnsiString);stdcall;
begin

 N005E36E4_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure QueryMachineCustomLoadFromParserFile(const filename : String) }
procedure QueryMachineCustomLoadFromParserFile(const filename:AnsiString);stdcall;
begin

 N005E37F8_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script:  function QueryMachineCustomQueryLast : Integer }
function QueryMachineCustomQueryLast():Integer;stdcall;
begin

 Result:=N005E3620_Integer_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineCustomQueryGet(const id : String) : Integer }
function QueryMachineCustomQueryGet(const id:AnsiString):Integer;stdcall;
begin

 Result:=N005E3640_Integer_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script: procedure QueryMachineCustomQueryDelete(const id : String) }
procedure QueryMachineCustomQueryDelete(const id:AnsiString);stdcall;
begin

 N005E364C_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script: procedure QueryMachineCustomQueryDeleteLast }
procedure QueryMachineCustomQueryDeleteLast();stdcall;
begin

 N005E366C_Void_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineCustomQueryCreate(const id : String) : Integer }
function QueryMachineCustomQueryCreate(const id:AnsiString):Integer;stdcall;
begin

 Result:=N005E3694_Integer_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script: procedure QueryMachineCustomQueriesClear }
procedure QueryMachineCustomQueriesClear();stdcall;
begin

 N005E36CC_Void_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineCustomQueriesCount : Integer }
function QueryMachineCustomQueriesCount():Integer;stdcall;
begin

 Result:=N005E36D8_Integer_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineGetStateMachineHandle : Integer }
function QueryMachineGetStateMachineHandle():Integer;stdcall;
begin

 Result:=PField30_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script:  function QueryMachineIsResultHandle(const handle : Integer) : Boolean }
function QueryMachineIsResultHandle(handle:Integer):Boolean;stdcall;
begin

 Result:=(N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle)<>nil);
end;

{ Script:  function QueryMachineIsQueryHandle(const handle : Integer) : Boolean }
function QueryMachineIsQueryHandle(handle:Integer):Boolean;stdcall;
begin

 Result:=(N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle)<>nil);
end;

{ Script:  function QueryMachineIsExecutedEvent : Boolean }
function QueryMachineIsExecutedEvent():Boolean;stdcall;
begin

 Result:=(PField34_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>0);
end;

{ Script:  function QueryMachineGetExecutedHandle : Integer }
function QueryMachineGetExecutedHandle():Integer;stdcall;
begin

 Result:=PField4_Integer(PField34_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script:  function QueryMachineGetOnInitial : String }
function QueryMachineGetOnInitial():AnsiString;stdcall;
begin

 Result:=PField40_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetOnInitial(const val : String) }
procedure QueryMachineSetOnInitial(const val:AnsiString);stdcall;
begin

 PField40_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetOnAfterLoad : String }
function QueryMachineGetOnAfterLoad():AnsiString;stdcall;
begin

 Result:=PField44_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetOnAfterLoad(const val : String) }
procedure QueryMachineSetOnAfterLoad(const val:AnsiString);stdcall;
begin

 PField44_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetOnBeforeSave : String }
function QueryMachineGetOnBeforeSave():AnsiString;stdcall;
begin

 Result:=PField48_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetOnBeforeSave(const val : String) }
procedure QueryMachineSetOnBeforeSave(const val:AnsiString);stdcall;
begin

 PField48_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetCustomOnInitial : String }
function QueryMachineGetCustomOnInitial():AnsiString;stdcall;
begin

 Result:=PField58_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetCustomOnInitial(const val : String) }
procedure QueryMachineSetCustomOnInitial(const val:AnsiString);stdcall;
begin

 PField58_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetCustomOnAfterLoad : String }
function QueryMachineGetCustomOnAfterLoad():AnsiString;stdcall;
begin

 Result:=PField5C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetCustomOnAfterLoad(const val : String) }
procedure QueryMachineSetCustomOnAfterLoad(const val:AnsiString);stdcall;
begin

 PField5C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetCustomOnBeforeSave : String }
function QueryMachineGetCustomOnBeforeSave():AnsiString;stdcall;
begin

 Result:=PField60_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetCustomOnBeforeSave(const val : String) }
procedure QueryMachineSetCustomOnBeforeSave(const val:AnsiString);stdcall;
begin

 PField60_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQueriesHandle : Integer }
function QueryMachineGetQueriesHandle():Integer;stdcall;
begin

 Result:=PField4C_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script:  function QueryMachineGetCustomQueriesHandle : Integer }
function QueryMachineGetCustomQueriesHandle():Integer;stdcall;
begin

 Result:=PField54_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineQueriesDelete(const querieshandle, index : Integer) }
procedure QueryMachineQueriesDelete(querieshandle:Integer;index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F28_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,querieshandle);
 if Obj<>nil then N005E263C_Void_Pointer_Integer(Obj,index);
end;

{ Script:  function QueryMachineQueriesCount(const querieshandle : Integer) : Integer }
function QueryMachineQueriesCount(querieshandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F28_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,querieshandle);
 if Obj<>nil then Result:=N005E26E8_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure QueryMachineQueriesClear(const querieshandle : Integer) }
procedure QueryMachineQueriesClear(querieshandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F28_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,querieshandle);
 if Obj<>nil then N005E26F0_Void_Pointer(Obj);
end;

{ Script:  function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer }
function QueryMachineQueryGetQueries(queryhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField4_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer) }
procedure QueryMachineQueryDoCreateExecute(queryhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then N005E2494_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer) }
procedure QueryMachineQueryDoParserExecute(queryhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then N005E24D4_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer) }
procedure QueryMachineQueryDoCloseExecute(queryhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then N005E2514_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer) }
procedure QueryMachineQueryDoProgressExecute(queryhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then N005E252C_Void_Pointer(Obj);
end;

{ Script:  function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer }
function QueryMachineQueryGetResults(queryhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField8_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function QueryMachineQueryGetID(const queryhandle : Integer) : String }
function QueryMachineQueryGetID(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PFieldC_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String) }
procedure QueryMachineQuerySetID(queryhandle:Integer;const cid:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PFieldC_AnsiString(Obj)^.Value:=cid;
end;

{ Script:  function QueryMachineQueryGetTable(const queryhandle : Integer) : String }
function QueryMachineQueryGetTable(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField10_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String) }
procedure QueryMachineQuerySetTable(queryhandle:Integer;const table:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField10_AnsiString(Obj)^.Value:=table;
end;

{ Script:  function QueryMachineQueryGetKey(const queryhandle : Integer) : String }
function QueryMachineQueryGetKey(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField14_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String }
function QueryMachineQueryGetKeyValue(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=N005E23F0_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String) }
procedure QueryMachineQuerySetKey(queryhandle:Integer;const key:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField14_AnsiString(Obj)^.Value:=key;
end;

{ Script: procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean) }
procedure QueryMachineQuerySetClear(queryhandle:Integer;clear:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField18_Boolean(Obj)^.Value:=clear;
end;

{ Script: procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean) }
procedure QueryMachineQuerySetHistory(queryhandle:Integer;history:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField19_Boolean(Obj)^.Value:=history;
end;

{ Script:  function QueryMachineQueryGetIcon(const queryhandle : Integer) : String }
function QueryMachineQueryGetIcon(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField1C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String) }
procedure QueryMachineQuerySetIcon(queryhandle:Integer;const icon:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField1C_AnsiString(Obj)^.Value:=icon;
end;

{ Script:  function QueryMachineQueryGetStyle(const queryhandle : Integer) : String }
function QueryMachineQueryGetStyle(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField20_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String) }
procedure QueryMachineQuerySetStyle(queryhandle:Integer;const style:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField20_AnsiString(Obj)^.Value:=style;
end;

{ Script:  function QueryMachineQueryGetCaption(const queryhandle : Integer) : String }
function QueryMachineQueryGetCaption(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField24_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String }
function QueryMachineQueryGetCaptionValue(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=N005E2430_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String) }
procedure QueryMachineQuerySetCaption(queryhandle:Integer;const caption:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField24_AnsiString(Obj)^.Value:=caption;
end;

{ Script:  function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String }
function QueryMachineQueryGetBackgroundImage(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField28_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String) }
procedure QueryMachineQuerySetBackgroundImage(queryhandle:Integer;const backgroundimage:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField28_AnsiString(Obj)^.Value:=backgroundimage;
end;

{ Script:  function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer }
function QueryMachineQueryGetPriority(queryhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField2C_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer) }
procedure QueryMachineQuerySetPriority(queryhandle:Integer;priority:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField2C_Integer(Obj)^.Value:=priority;
end;

{ Script:  function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String }
function QueryMachineQueryGetOnCreate(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField30_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String) }
procedure QueryMachineQuerySetOnCreate(queryhandle:Integer;const oncreate:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField30_AnsiString(Obj)^.Value:=oncreate;
end;

{ Script:  function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String }
function QueryMachineQueryGetOnParser(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField34_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String) }
procedure QueryMachineQuerySetOnParser(queryhandle:Integer;const onparser:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField34_AnsiString(Obj)^.Value:=onparser;
end;

{ Script:  function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String }
function QueryMachineQueryGetOnClose(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField38_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String) }
procedure QueryMachineQuerySetOnClose(queryhandle:Integer;const onclose:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField38_AnsiString(Obj)^.Value:=onclose;
end;

{ Script:  function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String }
function QueryMachineQueryGetOnProgress(queryhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField3C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String) }
procedure QueryMachineQuerySetOnProgress(queryhandle:Integer;const onprogress:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField3C_AnsiString(Obj)^.Value:=onprogress;
end;

{ Script:  function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean }
function QueryMachineQueryGetEnable(queryhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField40_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean) }
procedure QueryMachineQuerySetEnable(queryhandle:Integer;enable:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField40_Boolean(Obj)^.Value:=enable;
end;

{ Script:  function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean }
function QueryMachineQueryGetVisible(queryhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField41_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean) }
procedure QueryMachineQuerySetVisible(queryhandle:Integer;visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField41_Boolean(Obj)^.Value:=visible;
end;

{ Script:  function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean }
function QueryMachineQueryGetUnique(queryhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField42_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean) }
procedure QueryMachineQuerySetUnique(queryhandle:Integer;unique:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField42_Boolean(Obj)^.Value:=unique;
end;

{ Script:  function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean }
function QueryMachineQueryGetUniqueEnable(queryhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField43_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean) }
procedure QueryMachineQuerySetUniqueEnable(queryhandle:Integer;uniqueenable:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then PField43_Boolean(Obj)^.Value:=uniqueenable;
end;

{ Script:  function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer }
function QueryMachineQueryGetCustomParserHandle(queryhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Obj<>nil then Result:=PField44_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer }
function QueryMachineResultsGetQuery(resultshandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle);
 if Obj<>nil then Result:=PField8_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineResultsDelete(const resultshandle, index : Integer) }
procedure QueryMachineResultsDelete(resultshandle:Integer;index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle);
 if Obj<>nil then N005E18E8_Void_Pointer_Integer(Obj,index);
end;

{ Script:  function QueryMachineResultsCount(const resultshandle : Integer) : Integer }
function QueryMachineResultsCount(resultshandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle);
 if Obj<>nil then Result:=N005E19B0_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure QueryMachineResultsClear(const resultshandle : Integer) }
procedure QueryMachineResultsClear(resultshandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle);
 if Obj<>nil then N005E19B8_Void_Pointer(Obj);
end;

{ Script:  function QueryMachineResultGetResults(const resulthandle : Integer) : Integer }
function QueryMachineResultGetResults(resulthandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField4_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineResultDoParserExecute(const resulthandle : Integer) }
procedure QueryMachineResultDoParserExecute(resulthandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then N005E1718_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer) }
procedure QueryMachineResultDoCreateExecute(resulthandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then N005E1730_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer) }
procedure QueryMachineResultDoSelectExecute(resulthandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then N005E1748_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer) }
procedure QueryMachineResultDoTargetCollideExecute(resulthandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then N005E1760_Void_Pointer(Obj);
end;

{ Script: procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer) }
procedure QueryMachineResultDoTargetUncollideExecute(resulthandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then N005E1778_Void_Pointer(Obj);
end;

{ Script:  function QueryMachineResultGetID(const resulthandle : Integer) : String }
function QueryMachineResultGetID(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField8_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String) }
procedure QueryMachineResultSetID(resulthandle:Integer;const cid:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField8_AnsiString(Obj)^.Value:=cid;
end;

{ Script:  function QueryMachineResultGetTable(const resulthandle : Integer) : String }
function QueryMachineResultGetTable(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PFieldC_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String) }
procedure QueryMachineResultSetTable(resulthandle:Integer;const table:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PFieldC_AnsiString(Obj)^.Value:=table;
end;

{ Script:  function QueryMachineResultGetKey(const resulthandle : Integer) : String }
function QueryMachineResultGetKey(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField10_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String }
function QueryMachineResultGetKeyValue(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=N005E16B4_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String) }
procedure QueryMachineResultSetKey(resulthandle:Integer;const key:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField10_AnsiString(Obj)^.Value:=key;
end;

{ Script:  function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean }
function QueryMachineResultGetEnable(resulthandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField14_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean) }
procedure QueryMachineResultSetEnable(resulthandle:Integer;enable:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField14_Boolean(Obj)^.Value:=enable;
end;

{ Script:  function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean }
function QueryMachineResultGetVisible(resulthandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField15_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean) }
procedure QueryMachineResultSetVisible(resulthandle:Integer;visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField15_Boolean(Obj)^.Value:=visible;
end;

{ Script:  function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String }
function QueryMachineResultGetNextQuery(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField18_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String) }
procedure QueryMachineResultSetNextQuery(resulthandle:Integer;const nextQuery:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField18_AnsiString(Obj)^.Value:=nextQuery;
end;

{ Script:  function QueryMachineResultGetIcon(const resulthandle : Integer) : String }
function QueryMachineResultGetIcon(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField1C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String) }
procedure QueryMachineResultSetIcon(resulthandle:Integer;const icon:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField1C_AnsiString(Obj)^.Value:=icon;
end;

{ Script:  function QueryMachineResultGetStyle(const resulthandle : Integer) : String }
function QueryMachineResultGetStyle(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField20_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String) }
procedure QueryMachineResultSetStyle(resulthandle:Integer;const style:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField20_AnsiString(Obj)^.Value:=style;
end;

{ Script:  function QueryMachineResultGetOnParser(const resulthandle : Integer) : String }
function QueryMachineResultGetOnParser(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField24_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String) }
procedure QueryMachineResultSetOnParser(resulthandle:Integer;const onparser:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField24_AnsiString(Obj)^.Value:=onparser;
end;

{ Script:  function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String }
function QueryMachineResultGetOnCreate(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField28_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String) }
procedure QueryMachineResultSetOnCreate(resulthandle:Integer;const oncreate:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField28_AnsiString(Obj)^.Value:=oncreate;
end;

{ Script:  function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String }
function QueryMachineResultGetOnSelect(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField2C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String) }
procedure QueryMachineResultSetOnSelect(resulthandle:Integer;const onselect:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField2C_AnsiString(Obj)^.Value:=onselect;
end;

{ Script:  function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer }
function QueryMachineResultGetTagInteger(resulthandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField30_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer) }
procedure QueryMachineResultSetTagInteger(resulthandle:Integer;taginteger:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField30_Integer(Obj)^.Value:=taginteger;
end;

{ Script:  function QueryMachineResultGetTagString(const resulthandle : Integer) : String }
function QueryMachineResultGetTagString(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField34_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String) }
procedure QueryMachineResultSetTagString(resulthandle:Integer;const tagstring:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField34_AnsiString(Obj)^.Value:=tagstring;
end;

{ Script:  function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float }
function QueryMachineResultGetTagFloat(resulthandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField38_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float) }
procedure QueryMachineResultSetTagFloat(resulthandle:Integer;tagfloat:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField38_Single(Obj)^.Value:=tagfloat;
end;

{ Script:  function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String }
function QueryMachineResultGetTargetObject(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField3C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String) }
procedure QueryMachineResultSetTargetObject(resulthandle:Integer;const targetobject:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField3C_AnsiString(Obj)^.Value:=targetobject;
end;

{ Script:  function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer }
function QueryMachineResultGetTargetUniqID(resulthandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField40_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer) }
procedure QueryMachineResultSetTargetUniqID(resulthandle:Integer;targetuniqid:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField40_Integer(Obj)^.Value:=targetuniqid;
end;

{ Script:  function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String }
function QueryMachineResultGetTargetPlayerName(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField44_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String) }
procedure QueryMachineResultSetTargetPlayerName(resulthandle:Integer;const targetplayername:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField44_AnsiString(Obj)^.Value:=targetplayername;
end;

{ Script:  function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String }
function QueryMachineResultGetTargetCustomName(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField48_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String) }
procedure QueryMachineResultSetTargetCustomName(resulthandle:Integer;const targetcustomname:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField48_AnsiString(Obj)^.Value:=targetcustomname;
end;

{ Script:  function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String }
function QueryMachineResultGetTargetQueryID(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField4C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String) }
procedure QueryMachineResultSetTargetQueryID(resulthandle:Integer;const targetqueryid:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField4C_AnsiString(Obj)^.Value:=targetqueryid;
end;

{ Script:  function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer }
function QueryMachineResultGetTargetMarkerID(resulthandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField50_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer) }
procedure QueryMachineResultSetTargetMarkerID(resulthandle:Integer;targetmarkerid:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField50_Integer(Obj)^.Value:=targetmarkerid;
end;

{ Script:  function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean }
function QueryMachineResultGetTargetDoCollide(resulthandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField54_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean) }
procedure QueryMachineResultSetTargetDoCollide(resulthandle:Integer;targetdocollide:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField54_Boolean(Obj)^.Value:=targetdocollide;
end;

{ Script:  function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean }
function QueryMachineResultGetTargetDoUncollide(resulthandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField55_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean) }
procedure QueryMachineResultSetTargetDoUncollide(resulthandle:Integer;targetdouncollide:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField55_Boolean(Obj)^.Value:=targetdouncollide;
end;

{ Script:  function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String }
function QueryMachineResultGetTargetOnCollide(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField58_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String) }
procedure QueryMachineResultSetTargetOnCollide(resulthandle:Integer;const targetoncollide:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField58_AnsiString(Obj)^.Value:=targetoncollide;
end;

{ Script:  function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String }
function QueryMachineResultGetTargetOnUncollide(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField5C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String) }
procedure QueryMachineResultSetTargetOnUncollide(resulthandle:Integer;const targetonuncollide:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField5C_AnsiString(Obj)^.Value:=targetonuncollide;
end;

{ Script:  function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String }
function QueryMachineResultGetDisableQueryID(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField60_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String) }
procedure QueryMachineResultSetDisableQueryID(resulthandle:Integer;const val:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField60_AnsiString(Obj)^.Value:=val;
end;

{ Script:  function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String }
function QueryMachineResultGetDisableResultID(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField64_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String) }
procedure QueryMachineResultSetDisableResultID(resulthandle:Integer;const val:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField64_AnsiString(Obj)^.Value:=val;
end;

{ Script:  function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String }
function QueryMachineResultGetNextResultID(resulthandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField68_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String) }
procedure QueryMachineResultSetNextResultID(resulthandle:Integer;const val:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then PField68_AnsiString(Obj)^.Value:=val;
end;

{ Script:  function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer }
function QueryMachineResultGetCustomParserHandle(resulthandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Obj<>nil then Result:=PField6C_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure QueryMachineQuestSaveToParserFile(const filename : String) }
procedure QueryMachineQuestSaveToParserFile(const filename:AnsiString);stdcall;
begin

 N005E3A6C_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure QueryMachineQuestLoadFromParserFile(const filename : String) }
procedure QueryMachineQuestLoadFromParserFile(const filename:AnsiString);stdcall;
begin

 N005E3D34_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script:  function QueryMachineQuestQueryLast : Integer }
function QueryMachineQuestQueryLast():Integer;stdcall;
begin

 Result:=N005E3978_Integer_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

end.
