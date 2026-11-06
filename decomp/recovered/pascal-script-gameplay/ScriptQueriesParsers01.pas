unit ScriptQueriesParsers01;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function QueryMachineQuestQueryGet(const id:AnsiString):Integer;stdcall;
procedure QueryMachineQuestQueryDelete(const id:AnsiString);stdcall;
procedure QueryMachineQuestQueryDeleteLast();stdcall;
function QueryMachineQuestQueryCreate(const id:AnsiString):Integer;stdcall;
function QueryMachineQuestQueryAddNew(const id:AnsiString):Integer;stdcall;
procedure QueryMachineQuestQueriesClear();stdcall;
function QueryMachineQuestQueriesCount():Integer;stdcall;
function QueryMachineGetQuestOnInitial():AnsiString;stdcall;
procedure QueryMachineSetQuestOnInitial(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnAfterLoad():AnsiString;stdcall;
procedure QueryMachineSetQuestOnAfterLoad(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnBeforeSave():AnsiString;stdcall;
procedure QueryMachineSetQuestOnBeforeSave(const val:AnsiString);stdcall;
function QueryMachineGetQuestQueriesHandle():Integer;stdcall;
function QueryMachineGetQuestOnProgress():AnsiString;stdcall;
procedure QueryMachineSetQuestOnProgress(const val:AnsiString);stdcall;
function QueryMachineGetQuestProgressInterval():Integer;stdcall;
procedure QueryMachineSetQuestProgressInterval(val:Integer);stdcall;
function QueryMachineGetQuestOnAfterBattle():AnsiString;stdcall;
procedure QueryMachineSetQuestOnAfterBattle(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnBeforeBattle():AnsiString;stdcall;
procedure QueryMachineSetQuestOnBeforeBattle(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnChangeArmy():AnsiString;stdcall;
procedure QueryMachineSetQuestOnChangeArmy(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnChangeInventory():AnsiString;stdcall;
procedure QueryMachineSetQuestOnChangeInventory(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnCollideObject():AnsiString;stdcall;
procedure QueryMachineSetQuestOnCollideObject(const val:AnsiString);stdcall;
function QueryMachineGetQuestOnUncollideObject():AnsiString;stdcall;
procedure QueryMachineSetQuestOnUncollideObject(const val:AnsiString);stdcall;
procedure ParserClearByHandle(aparser:Integer);stdcall;
procedure ParserFreeCurrentStateMachine();stdcall;
procedure ParserFreeGameObject(gohandle:Integer);stdcall;
procedure ParserFreeGroup(grhandle:Integer);stdcall;
procedure ParserFreePlayer(plhandle:Integer);stdcall;
procedure ParserSetValueByKey(const akey:AnsiString;const avalue:AnsiString);stdcall;
procedure ParserSetIntValueByKey(const akey:AnsiString;avalue:Integer);stdcall;
procedure ParserSetFloatValueByKey(const akey:AnsiString;avalue:Single);stdcall;
procedure ParserSetBoolValueByKey(const akey:AnsiString;avalue:Boolean);stdcall;
procedure ParserSetValueByKeyByHandle(aparser:Integer;const akey:AnsiString;const avalue:AnsiString);stdcall;
procedure ParserSetIntValueByKeyByHandle(aparser:Integer;const akey:AnsiString;avalue:Integer);stdcall;
procedure ParserSetFloatValueByKeyByHandle(aparser:Integer;const akey:AnsiString;avalue:Single);stdcall;
procedure ParserSetBoolValueByKeyByHandle(aparser:Integer;const akey:AnsiString;avalue:Boolean);stdcall;
function ParserGetCountByHandle(handle:Integer):Integer;stdcall;
function ParserGetKeyName(aparser:Integer):AnsiString;stdcall;
function ParserGetFullKeyName(aparser:Integer):AnsiString;stdcall;
function ParserGetActiveParserHandle():Integer;stdcall;
function ParserGetParent(aparser:Integer):Integer;stdcall;
function ParserIsValueExistsByKeyByHandle(aparser:Integer;const akey:AnsiString):Boolean;stdcall;
implementation
{ Script:  function QueryMachineQuestQueryGet(const id : String) : Integer }
function QueryMachineQuestQueryGet(const id:AnsiString):Integer;stdcall;
begin

 Result:=N005E3998_Integer_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script: procedure QueryMachineQuestQueryDelete(const id : String) }
procedure QueryMachineQuestQueryDelete(const id:AnsiString);stdcall;
begin

 N005E39A4_Void_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script: procedure QueryMachineQuestQueryDeleteLast }
procedure QueryMachineQuestQueryDeleteLast();stdcall;
begin

 N005E39C4_Void_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineQuestQueryCreate(const id : String) : Integer }
function QueryMachineQuestQueryCreate(const id:AnsiString):Integer;stdcall;
begin

 Result:=N005E39EC_Integer_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script:  function QueryMachineQuestQueryAddNew(const id : String) : Integer }
function QueryMachineQuestQueryAddNew(const id:AnsiString):Integer;stdcall;
begin

 Result:=N005E3A24_Integer_Pointer_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),id);
end;

{ Script: procedure QueryMachineQuestQueriesClear }
procedure QueryMachineQuestQueriesClear();stdcall;
begin

 N005E3A54_Void_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineQuestQueriesCount : Integer }
function QueryMachineQuestQueriesCount():Integer;stdcall;
begin

 Result:=N005E3A60_Integer_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script:  function QueryMachineGetQuestOnInitial : String }
function QueryMachineGetQuestOnInitial():AnsiString;stdcall;
begin

 Result:=PField68_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnInitial(const val : String) }
procedure QueryMachineSetQuestOnInitial(const val:AnsiString);stdcall;
begin

 PField68_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnAfterLoad : String }
function QueryMachineGetQuestOnAfterLoad():AnsiString;stdcall;
begin

 Result:=PField6C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnAfterLoad(const val : String) }
procedure QueryMachineSetQuestOnAfterLoad(const val:AnsiString);stdcall;
begin

 PField6C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnBeforeSave : String }
function QueryMachineGetQuestOnBeforeSave():AnsiString;stdcall;
begin

 Result:=PField70_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnBeforeSave(const val : String) }
procedure QueryMachineSetQuestOnBeforeSave(const val:AnsiString);stdcall;
begin

 PField70_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestQueriesHandle : Integer }
function QueryMachineGetQuestQueriesHandle():Integer;stdcall;
begin

 Result:=PField64_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script:  function QueryMachineGetQuestOnProgress : String }
function QueryMachineGetQuestOnProgress():AnsiString;stdcall;
begin

 Result:=PField74_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnProgress(const val : String) }
procedure QueryMachineSetQuestOnProgress(const val:AnsiString);stdcall;
begin

 PField74_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestProgressInterval : Integer }
function QueryMachineGetQuestProgressInterval():Integer;stdcall;
begin

 Result:=PField78_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestProgressInterval(const val : Integer) }
procedure QueryMachineSetQuestProgressInterval(val:Integer);stdcall;
begin

 PField78_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnAfterBattle : String }
function QueryMachineGetQuestOnAfterBattle():AnsiString;stdcall;
begin

 Result:=PField88_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnAfterBattle(const val : String) }
procedure QueryMachineSetQuestOnAfterBattle(const val:AnsiString);stdcall;
begin

 PField88_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnBeforeBattle : String }
function QueryMachineGetQuestOnBeforeBattle():AnsiString;stdcall;
begin

 Result:=PField8C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnBeforeBattle(const val : String) }
procedure QueryMachineSetQuestOnBeforeBattle(const val:AnsiString);stdcall;
begin

 PField8C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnChangeArmy : String }
function QueryMachineGetQuestOnChangeArmy():AnsiString;stdcall;
begin

 Result:=PField90_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnChangeArmy(const val : String) }
procedure QueryMachineSetQuestOnChangeArmy(const val:AnsiString);stdcall;
begin

 PField90_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnChangeInventory : String }
function QueryMachineGetQuestOnChangeInventory():AnsiString;stdcall;
begin

 Result:=PField90_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnChangeInventory(const val : String) }
procedure QueryMachineSetQuestOnChangeInventory(const val:AnsiString);stdcall;
begin

 PField90_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnCollideObject : String }
function QueryMachineGetQuestOnCollideObject():AnsiString;stdcall;
begin

 Result:=PField98_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnCollideObject(const val : String) }
procedure QueryMachineSetQuestOnCollideObject(const val:AnsiString);stdcall;
begin

 PField98_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script:  function QueryMachineGetQuestOnUncollideObject : String }
function QueryMachineGetQuestOnUncollideObject():AnsiString;stdcall;
begin

 Result:=PField9C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure QueryMachineSetQuestOnUncollideObject(const val : String) }
procedure QueryMachineSetQuestOnUncollideObject(const val:AnsiString);stdcall;
begin

 PField9C_AnsiString(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=val;
end;

{ Script: procedure ParserClearByHandle(const aparser: Integer) }
procedure ParserClearByHandle(aparser:Integer);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N00895878_Void_Integer(Input0);
end;

{ Script: procedure ParserFreeCurrentStateMachine }
procedure ParserFreeCurrentStateMachine();stdcall;
begin

 N00866140_Void_Pointer(PField18_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure ParserFreeGameObject(const gohandle: Integer) }
procedure ParserFreeGameObject(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N00866140_Void_Pointer(PField18_Pointer(N007C32EC_Pointer_Pointer(Obj))^.Value);
end;

{ Script: procedure ParserFreeGroup(const grhandle: Integer) }
procedure ParserFreeGroup(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N00866140_Void_Pointer(PField18_Pointer(PField18_Pointer(Obj)^.Value)^.Value);
end;

{ Script: procedure ParserFreePlayer(const plhandle: Integer) }
procedure ParserFreePlayer(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N00866140_Void_Pointer(PField18_Pointer(PField24_Pointer(Obj)^.Value)^.Value);
end;

{ Script: procedure ParserSetValueByKey(const akey: String; const avalue: String) }
procedure ParserSetValueByKey(const akey:AnsiString;const avalue:AnsiString);stdcall;
begin

 if PField74_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PReceiver74_M008971C4_Void_Pointer_AnsiString_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(akey,avalue);
end;

{ Script: procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer) }
procedure ParserSetIntValueByKey(const akey:AnsiString;avalue:Integer);stdcall;
begin

 if PField74_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PReceiver74_M008970B0_Void_Pointer_AnsiString_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(akey,avalue);
end;

{ Script: procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float) }
procedure ParserSetFloatValueByKey(const akey:AnsiString;avalue:Single);stdcall;
begin

 if PField74_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PReceiver74_M0089713C_Void_Pointer_AnsiString_Single(N00705944_Pointer_NoArgs)^.Value.Invoke(akey,avalue);
end;

{ Script: procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean) }
procedure ParserSetBoolValueByKey(const akey:AnsiString;avalue:Boolean);stdcall;
begin

 if PField74_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PReceiver74_M00896E90_Void_Pointer_AnsiString_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(akey,avalue);
end;

{ Script: procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String) }
procedure ParserSetValueByKeyByHandle(aparser:Integer;const akey:AnsiString;const avalue:AnsiString);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N008971C4_Void_Integer_AnsiString_AnsiString(Input0,akey,avalue);
end;

{ Script: procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Integer) }
procedure ParserSetIntValueByKeyByHandle(aparser:Integer;const akey:AnsiString;avalue:Integer);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N008970B0_Void_Integer_AnsiString_Integer(Input0,akey,avalue);
end;

{ Script: procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float) }
procedure ParserSetFloatValueByKeyByHandle(aparser:Integer;const akey:AnsiString;avalue:Single);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N0089713C_Void_Integer_AnsiString_Single(Input0,akey,avalue);
end;

{ Script: procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean) }
procedure ParserSetBoolValueByKeyByHandle(aparser:Integer;const akey:AnsiString;avalue:Boolean);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N00896E90_Void_Integer_AnsiString_Boolean(Input0,akey,avalue);
end;

{ Script:  function ParserGetCountByHandle(handle: Integer): Integer }
function ParserGetCountByHandle(handle:Integer):Integer;stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=handle;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then Result:=N008959B0_Integer_Integer(Input0) else Result:=0;
end;

{ Script:  function ParserGetKeyName(aparser: Integer): String }
function ParserGetKeyName(aparser:Integer):AnsiString;stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then Result:=PField14_AnsiString(Input0)^.Value else Result:='';
end;

{ Script:  function ParserGetFullKeyName(aparser: Integer): String }
function ParserGetFullKeyName(aparser:Integer):AnsiString;stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then Result:=N00895D70_AnsiString_Integer(Input0) else Result:='';
end;

{ Script:  function ParserGetActiveParserHandle: Integer }
function ParserGetActiveParserHandle():Integer;stdcall;
begin

 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
end;

{ Script:  function ParserGetParent(aparser: Integer): Integer }
function ParserGetParent(aparser:Integer):Integer;stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then Result:=PField4_Integer(Input0)^.Value else Result:=0;
end;

{ Script: function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean }
function ParserIsValueExistsByKeyByHandle(aparser:Integer;const akey:AnsiString):Boolean;stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=aparser;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then Result:=N0089847C_Boolean_Integer_AnsiString(Input0,akey) else Result:=False;
end;

end.
