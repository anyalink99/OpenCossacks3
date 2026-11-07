unit ScriptValues;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
var NativeSlot_008FC930:Pointer=Pointer($5359000A);
var NativeSlot_008FC6D8:Pointer=Pointer($5359000E);
var NativeSlot_008FBF50:Pointer=Pointer($5359001F);
var NativeSlot_004C66AC:Pointer=Pointer($53590020);
function GetTriggerEnabled(const name:AnsiString):Boolean;stdcall;
procedure SetTriggerEnabled(const name:AnsiString;enabled:Boolean);stdcall;
function GetTriggerManagerStateMachineHandle(const triggername:AnsiString):Integer;stdcall;
function GetUserValue(const key:AnsiString):AnsiString;stdcall;
procedure SetUserFloatValue(const key:AnsiString;value:Single);stdcall;
function GetUserValueInd(index:Integer):AnsiString;stdcall;
procedure SetUserFloatValueInd(index:Integer;value:Single);stdcall;
procedure UserExecuteState(const state:AnsiString);stdcall;
function UserGetProfileNameByIndex(aindex:Integer):AnsiString;stdcall;
function UserGetProfileSaveByIndex(aindex:Integer):AnsiString;stdcall;
function UserGetProfileReplayByIndex(aindex:Integer):AnsiString;stdcall;
function UserGetProfileCustomByIndex(aindex:Integer):AnsiString;stdcall;
function GetUserProfileCustomsRoot():AnsiString;stdcall;
function GetBehavioursCanAdd(objhnd:Integer;const classname:AnsiString):Boolean;stdcall;
function GetEffectsCanAdd(objhnd:Integer;const classname:AnsiString):Boolean;stdcall;
function GetBehaviourByClassName(gohnd:Integer;const classname:AnsiString):Integer;stdcall;
procedure BaseObjectBehaviourClear(objhnd:Integer);stdcall;
procedure BaseObjectBehavioursAssign(srchnd:Integer;dsthnd:Integer);stdcall;
procedure BaseObjectEffectsAssign(srchnd:Integer;dsthnd:Integer);stdcall;
function GetBaseObjectBehaviourByClassName(objhnd:Integer;const classname:AnsiString):Integer;stdcall;
function GetBaseObjectBehaviourCount(objhnd:Integer):Integer;stdcall;
function GetEffectByClassName(gohnd:Integer;const classname:AnsiString):Integer;stdcall;
procedure BaseObjectEffectClear(objhnd:Integer);stdcall;
function GetBaseObjectEffectByClassName(objhnd:Integer;const classname:AnsiString):Integer;stdcall;
function GetBaseObjectEffectCount(objhnd:Integer):Integer;stdcall;
function GetBehaviourIndex(behaviour:Integer):Integer;stdcall;
procedure SetBehaviourIndex(behaviour:Integer;index:Integer);stdcall;
function GetBehaviourKey(behaviour:Integer):AnsiString;stdcall;
procedure SetBehaviourKey(behaviour:Integer;key:AnsiString);stdcall;
function GetBehaviourPropertiesToParser(behaviour:Integer):Boolean;stdcall;
function SetBehaviourPropertiesFromParser(behaviour:Integer):Boolean;stdcall;
function GetBehaviourPropertiesToParserByHandle(behaviour:Integer;parser:Integer):Boolean;stdcall;
procedure SetBehaviourBoolProperty(behaviour:Integer;const name:AnsiString;value:Boolean);stdcall;
procedure SetBehaviourIntProperty(behaviour:Integer;const name:AnsiString;value:Integer);stdcall;
procedure SetBehaviourFloatProperty(behaviour:Integer;const name:AnsiString;value:Single);stdcall;
procedure SetBehaviourStringProperty(behaviour:Integer;const name:AnsiString;value:AnsiString);stdcall;
procedure SetBehaviourVectorProperty(behaviour:Integer;const name:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
procedure SetBehaviourAffineVectorProperty(behaviour:Integer;const name:AnsiString;x:Single;y:Single;z:Single);stdcall;
function GetBehaviourBoolProperty(behaviour:Integer;const name:AnsiString):Boolean;stdcall;
function GetBehaviourIntProperty(behaviour:Integer;const name:AnsiString):Integer;stdcall;
function GetBehaviourFloatProperty(behaviour:Integer;const name:AnsiString):Single;stdcall;
procedure SetupThrowBehaviourSpeed(behaviour:Integer);stdcall;
procedure BehaviourInertiaMirrorTranslation(behaviour:Integer);stdcall;
procedure SavePFXManagerToParser(const managername:AnsiString;parser:Integer);stdcall;
procedure LoadPFXManagerFromParser(const managername:AnsiString;parser:Integer);stdcall;
function GetPFXPerlinPFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXPerlinPFXManagerAcceleration(const managername:AnsiString;x:Single;y:Single;z:Single);stdcall;
procedure SetPFXFireFXManagerFireDir(const managername:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
procedure SetPFXFireFXManagerInitialDir(const managername:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
procedure GetHighlightRenderSettings(var size:Single;var dirx:Single;var diry:Single;var dirz:Single;var texs:Integer;var scaling:Boolean;var visible:Boolean);stdcall;
procedure QueryMachineSaveRuntimeToParserFile(const filename:AnsiString;states:Boolean;variables:Boolean;queries:Boolean;custom:Boolean;quest:Boolean);stdcall;
function QueryMachineQueriesRemove(querieshandle:Integer;queryhandle:Integer):Integer;stdcall;
function QueryMachineQueriesIndexOfByHandle(querieshandle:Integer;queryhandle:Integer):Integer;stdcall;
function QueryMachineQueriesIndexOfByID(querieshandle:Integer;const cid:AnsiString):Integer;stdcall;
procedure QueryMachineQueryAssign(queryhandle:Integer;sourcequeryhandle:Integer);stdcall;
procedure QueryMachineResultsAssign(resultshandle:Integer;sourceresultshandle:Integer);stdcall;
function QueryMachineResultsRemove(resultshandle:Integer;resulthandle:Integer):Integer;stdcall;
function QueryMachineResultsIndexOfByHandle(resultshandle:Integer;resulthandle:Integer):Integer;stdcall;
function QueryMachineResultsIndexOfByID(resultshandle:Integer;const cid:AnsiString):Integer;stdcall;
procedure QueryMachineResultAssign(resulthandle:Integer;sourceresulthandle:Integer);stdcall;
procedure QueryMachineExecuteQuestOnAfterBattle();stdcall;
procedure QueryMachineExecuteQuestOnBeforeBattle();stdcall;
procedure QueryMachineExecuteQuestOnChangeArmy();stdcall;
procedure QueryMachineExecuteQuestOnChangeInventory();stdcall;
procedure QueryMachineExecuteQuestOnCollideObject();stdcall;
procedure QueryMachineExecuteQuestOnUncollideObject();stdcall;
function ParserSelectMap():Integer;stdcall;
function ParserSelectUser():Integer;stdcall;
function ParserSelectRecordManager():Integer;stdcall;
function ParserSelectCurrentStateMachine():Integer;stdcall;
function ParserSelectGameObject(gohandle:Integer):Integer;stdcall;
function ParserSelectGroup(grhandle:Integer):Integer;stdcall;
function ParserSelectPlayer(plhandle:Integer):Integer;stdcall;
function ParserCreateCurrentStateMachine():Integer;stdcall;
function ParserCreateGameObject(gohandle:Integer):Integer;stdcall;
function ParserCreateGroup(grhandle:Integer):Integer;stdcall;
function ParserCreatePlayer(plhandle:Integer):Integer;stdcall;
function ParserSelectStateMachineByHandle(handle:Integer):Integer;stdcall;
function ParserCreateStateMachineByHandle(handle:Integer):Integer;stdcall;
procedure ParserFreeStateMachineByHandle(handle:Integer);stdcall;
function ParserSelectByKey(const aparser:AnsiString):Integer;stdcall;
function ParserSelectByHandle(aparser:Integer):Integer;stdcall;
function ParserSelectByHandleByKey(aparser:Integer;const akey:AnsiString):Integer;stdcall;
function ParserCopyFromByKey(const aparser:AnsiString):Boolean;stdcall;
function ParserCopyToByKey(const aparser:AnsiString):Boolean;stdcall;
function ParserCopyFromByHandle(aparser:Integer):Boolean;stdcall;
function ParserCopyToByHandle(aparser:Integer):Boolean;stdcall;
procedure ParserSetWideValueByKey(const akey:AnsiString;avaluearg:Integer);stdcall;
procedure ParserSetValueByIndex(index:Integer;const avalue:AnsiString);stdcall;
procedure ParserSetWideValueByIndex(index:Integer;avaluearg:Integer);stdcall;
procedure ParserSetIntValueByIndex(index:Integer;avalue:Integer);stdcall;
procedure ParserSetFloatValueByIndex(index:Integer;avalue:Single);stdcall;
procedure ParserSetBoolValueByIndex(index:Integer;avalue:Boolean);stdcall;
function ParserGetIntValueByKey(const akey:AnsiString):Integer;stdcall;
function ParserGetBoolValueByKey(const akey:AnsiString):Boolean;stdcall;
function ParserGetIntValueByKeyByHandle(aparser:Integer;const akey:AnsiString):Integer;stdcall;
function ParserGetBoolValueByKeyByHandle(aparser:Integer;const akey:AnsiString):Boolean;stdcall;
function ParserGetValueByIndex(index:Integer):AnsiString;stdcall;
function ParserGetIntValueByIndex(index:Integer):Integer;stdcall;
function ParserGetFloatValueByIndex(index:Integer):Single;stdcall;
function ParserGetBoolValueByIndex(index:Integer):Boolean;stdcall;
function ParserGetCountByKey(const akey:AnsiString):Integer;stdcall;
function ParserGetCountByIndex(index:Integer):Integer;stdcall;
function ParserAddChildByIndex(aparser:Integer;const achild:AnsiString):Integer;stdcall;
implementation
{  function GetTriggerEnabled(const name: String): Boolean }
function GetTriggerEnabled(const name:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Boolean;
begin
 Value0:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N008611B8_Pointer_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=PField10_Boolean(Selected1)^.Value;
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2:=False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ procedure SetTriggerEnabled(const name: String; enabled: Boolean) }
procedure SetTriggerEnabled(const name:AnsiString;enabled:Boolean);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N008611B8_Pointer_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 PField10_Byte(Selected1)^.Value:=Byte(enabled);
 Branch2:
 ;
end;

{  function GetTriggerManagerStateMachineHandle(const triggername : String) : Integer }
function GetTriggerManagerStateMachineHandle(const triggername:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N008611B8_Pointer_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),triggername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=PField14_Pointer(Selected1)^.Value;
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function GetUserValue(const key: String): String }
function GetUserValue(const key:AnsiString):AnsiString;stdcall;
begin
 Result:=N00863FB4_AnsiString_Pointer_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
 ;
end;

{ procedure SetUserFloatValue(const key: String; value: Float) }
procedure SetUserFloatValue(const key:AnsiString;value:Single);stdcall;
begin
 N00864040_Void_Pointer_AnsiString_Single(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
 ;
end;

{  function GetUserValueInd(index: Integer): String }
function GetUserValueInd(index:Integer):AnsiString;stdcall;
begin
 Result:=N00864210_AnsiString_Pointer_Integer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
 ;
end;

{ procedure SetUserFloatValueInd(index: Integer; value: Float) }
procedure SetUserFloatValueInd(index:Integer;value:Single);stdcall;
begin
 N0086429C_Void_Pointer_Integer_Single(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
 ;
end;

{ procedure UserExecuteState(const state: String) }
procedure UserExecuteState(const state:AnsiString);stdcall;
var Text1:AnsiString;Owner1:PKeeper_6C7680_Owner1;
begin
 Text1:=state;
 Owner1:=PKeeper_6C7680_Owner1(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 PField10_Pointer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Owner1;
 N008638E0_Void_Pointer_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Text1);
 ;
end;

{  function UserGetProfileNameByIndex(aindex: Integer): String }
function UserGetProfileNameByIndex(aindex:Integer):AnsiString;stdcall;
begin
 Result:=N007384AC_AnsiString_Pointer_Integer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aindex);
 ;
end;

{  function UserGetProfileSaveByIndex(aindex: Integer): String }
function UserGetProfileSaveByIndex(aindex:Integer):AnsiString;stdcall;
begin
 Result:=N00737FB8_AnsiString_Pointer_Integer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aindex);
 ;
end;

{  function UserGetProfileReplayByIndex(aindex: Integer): String }
function UserGetProfileReplayByIndex(aindex:Integer):AnsiString;stdcall;
begin
 Result:=N00737D78_AnsiString_Pointer_Integer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aindex);
 ;
end;

{  function UserGetProfileCustomByIndex(aindex: Integer): String }
function UserGetProfileCustomByIndex(aindex:Integer):AnsiString;stdcall;
begin
 Result:=N00737EF4_AnsiString_Pointer_Integer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aindex);
 ;
end;

{  function GetUserProfileCustomsRoot: String }
function GetUserProfileCustomsRoot():AnsiString;stdcall;
begin
 Result:=PField0_AnsiString(NativeSlot_008FBF50)^.Value;
 ;
end;

{  function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean }
function GetBehavioursCanAdd(objhnd:Integer;const classname:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6DD5A0_Owner0;Owner1:PKeeper_6DD5A0_Owner1;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=PKeeper_6DD5A0_Owner0(N004C4254_Pointer_AnsiString(classname));
 Owner1:=PKeeper_6DD5A0_Owner1(N006D890C_Pointer_Integer(objhnd));
 if Owner1=nil then goto Missing;
 if Owner0=nil then goto Missing;
 Value2:=N004047AC_Boolean_Pointer_Pointer(Owner0,NativeSlot_004C66AC);
 if not (Value2) then goto Missing;
 Selected3:=TDispatch18_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Owner1)).Invoke(Owner0);
 Result:=Boolean(Cardinal(Selected3));
 goto Branch1;
 Missing:
 Selected3:=nil;
 Result:=Boolean(Cardinal(Selected3));
 Branch1:
 ;
end;

{  function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean }
function GetEffectsCanAdd(objhnd:Integer;const classname:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6DD5EC_Owner0;Owner1:PKeeper_6DD5EC_Owner1;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=PKeeper_6DD5EC_Owner0(N004C4254_Pointer_AnsiString(classname));
 Owner1:=PKeeper_6DD5EC_Owner1(N006D890C_Pointer_Integer(objhnd));
 if Owner1=nil then goto Missing;
 if Owner0=nil then goto Missing;
 Value2:=N004047AC_Boolean_Pointer_Pointer(Owner0,NativeSlot_004C66AC);
 if not (Value2) then goto Missing;
 Selected3:=TDispatch18_Pointer_Pointer(N004CC430_Pointer_Pointer(Owner1)).Invoke(Owner0);
 Result:=Boolean(Cardinal(Selected3));
 goto Branch1;
 Missing:
 Selected3:=nil;
 Result:=Boolean(Cardinal(Selected3));
 Branch1:
 ;
end;

{  function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer }
function GetBehaviourByClassName(gohnd:Integer;const classname:AnsiString):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6DD8E8_Owner0;Value1:Boolean;Owner2:PKeeper_6DD8E8_Owner2;Value3:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6DD8E8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC40C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_6DD8E8_Owner2(N004C4254_Pointer_AnsiString(classname));
 if Owner2=nil then goto Missing;
 Value3:=N004047AC_Boolean_Pointer_Pointer(Owner2,NativeSlot_004C66AC);
 if not (Value3) then goto Missing;
 Result:=N004C4BA0_Integer_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Owner0),Owner2);
 Missing:
 ;
end;

{ procedure BaseObjectBehaviourClear(const objhnd: Integer) }
procedure BaseObjectBehaviourClear(objhnd:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6DDBEC_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_6DDBEC_Owner0(N006D890C_Pointer_Integer(objhnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC40C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 N004C4B00_Void_Pointer(N004CC3E4_Pointer_Pointer(Owner0));
 Missing:
 ;
end;

{ procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer) }
procedure BaseObjectBehavioursAssign(srchnd:Integer;dsthnd:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6DDC1C_Owner0;Owner1:PKeeper_6DDC1C_Owner1;
begin
 Owner0:=PKeeper_6DDC1C_Owner0(N006D890C_Pointer_Integer(srchnd));
 Owner1:=PKeeper_6DDC1C_Owner1(N006D890C_Pointer_Integer(dsthnd));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 TDispatch8_Void_Pointer(N004CC3E4_Pointer_Pointer(Owner1)).Invoke(N004CC3E4_Pointer_Pointer(Owner0));
 Missing:
 ;
end;

{ procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer) }
procedure BaseObjectEffectsAssign(srchnd:Integer;dsthnd:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6DDC58_Owner0;Owner1:PKeeper_6DDC58_Owner1;
begin
 Owner0:=PKeeper_6DDC58_Owner0(N006D890C_Pointer_Integer(srchnd));
 Owner1:=PKeeper_6DDC58_Owner1(N006D890C_Pointer_Integer(dsthnd));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 TDispatch8_Void_Pointer(N004CC430_Pointer_Pointer(Owner1)).Invoke(N004CC430_Pointer_Pointer(Owner0));
 Missing:
 ;
end;

{  function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: String): Integer }
function GetBaseObjectBehaviourByClassName(objhnd:Integer;const classname:AnsiString):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6DDC94_Owner0;Value1:Boolean;Owner2:PKeeper_6DDC94_Owner2;Value3:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6DDC94_Owner0(N006D890C_Pointer_Integer(objhnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC40C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_6DDC94_Owner2(N004C4254_Pointer_AnsiString(classname));
 if Owner2=nil then goto Missing;
 Value3:=N004047AC_Boolean_Pointer_Pointer(Owner2,NativeSlot_004C66AC);
 if not (Value3) then goto Missing;
 Result:=N004C4BA0_Integer_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Owner0),Owner2);
 Missing:
 ;
end;

{  function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer }
function GetBaseObjectBehaviourCount(objhnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6DDDA4_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_6DDDA4_Owner0(N006D890C_Pointer_Integer(objhnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC40C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Selected2:=PFieldC_Pointer(N004CC3E4_Pointer_Pointer(Owner0))^.Value;
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GetEffectByClassName(gohnd: Integer; const classname: String): Integer }
function GetEffectByClassName(gohnd:Integer;const classname:AnsiString):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6DDFF8_Owner0;Value1:Boolean;Owner2:PKeeper_6DDFF8_Owner2;Value3:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6DDFF8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC458_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_6DDFF8_Owner2(N004C4254_Pointer_AnsiString(classname));
 if Owner2=nil then goto Missing;
 Value3:=N004047AC_Boolean_Pointer_Pointer(Owner2,NativeSlot_004C66AC);
 if not (Value3) then goto Missing;
 Result:=N004C4BA0_Integer_Pointer_Pointer(N004CC430_Pointer_Pointer(Owner0),Owner2);
 Missing:
 ;
end;

{ procedure BaseObjectEffectClear(objhnd: Integer) }
procedure BaseObjectEffectClear(objhnd:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6DE2C8_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_6DE2C8_Owner0(N006D890C_Pointer_Integer(objhnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC458_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 N004C4B00_Void_Pointer(N004CC430_Pointer_Pointer(Owner0));
 Missing:
 ;
end;

{  function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String): Integer }
function GetBaseObjectEffectByClassName(objhnd:Integer;const classname:AnsiString):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6DE2F8_Owner0;Value1:Boolean;Owner2:PKeeper_6DE2F8_Owner2;Value3:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6DE2F8_Owner0(N006D890C_Pointer_Integer(objhnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC458_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_6DE2F8_Owner2(N004C4254_Pointer_AnsiString(classname));
 if Owner2=nil then goto Missing;
 Value3:=N004047AC_Boolean_Pointer_Pointer(Owner2,NativeSlot_004C66AC);
 if not (Value3) then goto Missing;
 Result:=N004C4BA0_Integer_Pointer_Pointer(N004CC430_Pointer_Pointer(Owner0),Owner2);
 Missing:
 ;
end;

{  function GetBaseObjectEffectCount(objhnd: Integer): Integer }
function GetBaseObjectEffectCount(objhnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6DE408_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_6DE408_Owner0(N006D890C_Pointer_Integer(objhnd));
 if Owner0=nil then goto Missing;
 Value1:=N004CC458_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Selected2:=PFieldC_Pointer(N004CC430_Pointer_Pointer(Owner0))^.Value;
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GetBehaviourIndex(behaviour: Integer): Integer }
function GetBehaviourIndex(behaviour:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 Selected1:=N004C45E8_Pointer_Pointer(Value0);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ procedure SetBehaviourIndex(behaviour, index: Integer) }
procedure SetBehaviourIndex(behaviour:Integer;index:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 N004C458C_Void_Pointer_Integer(Value0,index);
 Missing:
 ;
end;

{  function GetBehaviourKey(behaviour: Integer): String }
function GetBehaviourKey(behaviour:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6DE4B8_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6DE4B8_Owner0(N006D87EC_Pointer_Integer(behaviour));
 if Owner0=nil then goto Missing;
 Result:=Owner0.Field8;
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{ procedure SetBehaviourKey(behaviour: Integer; key: String) }
procedure SetBehaviourKey(behaviour:Integer;key:AnsiString);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatchC_Void_AnsiString(Value0).Invoke(key);
 Missing:
 ;
end;

{  function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean }
function GetBehaviourPropertiesToParser(behaviour:Integer):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_6DE5A4_Owner0;
begin
 Result:=False;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Owner0:=PKeeper_6DE5A4_Owner0(N006D87EC_Pointer_Integer(behaviour));
 if Owner0=nil then goto Missing;
 N00895878_Void_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value);
 TDispatch6C_Void_Pointer(Owner0).Invoke(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value);
 Result:=True;
 Missing:
 ;
end;

{  function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean }
function SetBehaviourPropertiesFromParser(behaviour:Integer):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_6DE5EC_Owner0;
begin
 Result:=False;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Owner0:=PKeeper_6DE5EC_Owner0(N006D87EC_Pointer_Integer(behaviour));
 if Owner0=nil then goto Missing;
 TDispatch68_Void_Pointer(Owner0).Invoke(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value);
 Result:=True;
 Missing:
 ;
end;

{  function BehaviourPropertiesSaveToParserByHandle(behaviour, parser: Integer): Boolean }
function GetBehaviourPropertiesToParserByHandle(behaviour:Integer;parser:Integer):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_6DE628_Owner0;Owner1:PKeeper_6DE628_Owner1;
begin
 Result:=False;
 Owner0:=PKeeper_6DE628_Owner0(N006D88C4_Pointer_Integer(parser));
 if Owner0=nil then goto Missing;
 Owner1:=PKeeper_6DE628_Owner1(N006D87EC_Pointer_Integer(behaviour));
 if Owner1=nil then goto Missing;
 N00895878_Void_Pointer(Owner0);
 TDispatch6C_Void_Pointer(Owner1).Invoke(Owner0);
 Result:=True;
 Missing:
 ;
end;

{ procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value: Boolean) }
procedure SetBehaviourBoolProperty(behaviour:Integer;const name:AnsiString;value:Boolean);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatch38_Void_AnsiString_Boolean(Value0).Invoke(name,value);
 Missing:
 ;
end;

{ procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value: Integer) }
procedure SetBehaviourIntProperty(behaviour:Integer;const name:AnsiString;value:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatch3C_Void_AnsiString_Integer(Value0).Invoke(name,value);
 Missing:
 ;
end;

{ procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value: Float) }
procedure SetBehaviourFloatProperty(behaviour:Integer;const name:AnsiString;value:Single);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatch40_Void_AnsiString_Single(Value0).Invoke(name,value);
 Missing:
 ;
end;

{ procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value: String) }
procedure SetBehaviourStringProperty(behaviour:Integer;const name:AnsiString;value:AnsiString);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatch44_Void_AnsiString_AnsiString(Value0).Invoke(name,value);
 Missing:
 ;
end;

{ procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z, w: Float) }
procedure SetBehaviourVectorProperty(behaviour:Integer;const name:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatch48_Void_AnsiString_Single_Single_Single_Single(Value0).Invoke(name,x,y,z,w);
 Missing:
 ;
end;

{ procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x, y, z: Float) }
procedure SetBehaviourAffineVectorProperty(behaviour:Integer;const name:AnsiString;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 TDispatch4C_Void_AnsiString_Single_Single_Single(Value0).Invoke(name,x,y,z);
 Missing:
 ;
end;

{  function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean }
function GetBehaviourBoolProperty(behaviour:Integer;const name:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 Selected1:=TDispatch50_Pointer_AnsiString(Value0).Invoke(name);
 Result:=Boolean(Cardinal(Selected1));
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Boolean(Cardinal(Selected1));
 Branch1:
 ;
end;

{  function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer }
function GetBehaviourIntProperty(behaviour:Integer;const name:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 Selected1:=TDispatch54_Pointer_AnsiString(Value0).Invoke(name);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float }
function GetBehaviourFloatProperty(behaviour:Integer;const name:AnsiString):Single;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N006D87EC_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 Result:=TDispatch58_Single_AnsiString(Value0).Invoke(name);
 goto Branch1;
 Missing:
 Result:=0.0;
 Branch1:
 ;
end;

{ procedure SetupThrowBehaviourSpeed(behaviour: Integer) }
procedure SetupThrowBehaviourSpeed(behaviour:Integer);stdcall;
label Missing;
begin
 if (behaviour=0) then goto Missing;
 N0062415C_Void_Integer(behaviour);
 Missing:
 ;
end;

{ procedure BehaviourInertiaMirrorTranslation(behaviour: Integer) }
procedure BehaviourInertiaMirrorTranslation(behaviour:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N006D87A4_Pointer_Integer(behaviour);
 if (Value0=nil) then goto Missing;
 N005F29B0_Void_Pointer(Value0);
 Missing:
 ;
end;

{ procedure SavePFXManagerToParser(const managername: String; const parser: Integer) }
procedure SavePFXManagerToParser(const managername:AnsiString;parser:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6DEBE0_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6DEBE0_Owner0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 Value1:=N006D88C4_Pointer_Integer(parser);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N00760124_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer) }
procedure LoadPFXManagerFromParser(const managername:AnsiString;parser:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6DEC20_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6DEC20_Owner0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 Value1:=N006D88C4_Pointer_Integer(parser);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N0075FEE0_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean }
function GetPFXPerlinPFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6DEC60_Owner0;
begin
 Owner0:=PKeeper_6DEC60_Owner0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Owner0<>nil then with Owner0^ do begin
 if (N0075F3C0_Byte_Pointer(Owner0)<>1) then goto Missing;
 Result:=True;
 goto Branch1;
 end;
 Missing:
 Result:=False;
 Branch1:
 ;
end;

{ procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y, z: Float) }
procedure SetPFXPerlinPFXManagerAcceleration(const managername:AnsiString;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6DEE28_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6DEE28_Owner0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Owner0=nil then goto Missing;
 if (N0075F3C0_Byte_Pointer(Owner0)<>1) then goto Missing;
 N00890D34_Void_Pointer_Integer_Single(PField68_Pointer(Owner0.Field10)^.Value,0,x);
 N00890D34_Void_Pointer_Integer_Single(PField68_Pointer(Owner0.Field10)^.Value,1,y);
 N00890D34_Void_Pointer_Integer_Single(PField68_Pointer(Owner0.Field10)^.Value,2,z);
 Missing:
 ;
end;

{ procedure SetPFXFireFXManagerFireDir(const managername: String; x, y, z, w: Float) }
procedure SetPFXFireFXManagerFireDir(const managername:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6DFA58_Owner0;Value1:Byte;Vector2:TVector4;
begin
 Owner0:=TBorrowed_Keeper_6DFA58_Owner0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Owner0=nil then goto Missing;
 Value1:=N0075F3C0_Byte_Pointer(Owner0);
 if (Value1<>2) then goto Missing;
 N004A21E8_Void_Pointer_Single_Single_Single_Single(@Vector2,x,y,z,w);
 N00890CD0_Void_Pointer_Pointer(PField38_Pointer(Owner0.Field10)^.Value,@Vector2);
 Missing:
 ;
end;

{ procedure SetPFXFireFXManagerInitialDir(const managername: String; x, y, z, w: Float) }
procedure SetPFXFireFXManagerInitialDir(const managername:AnsiString;x:Single;y:Single;z:Single;w:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6DFB2C_Owner0;Value1:Byte;Vector2:TVector4;
begin
 Owner0:=TBorrowed_Keeper_6DFB2C_Owner0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Owner0=nil then goto Missing;
 Value1:=N0075F3C0_Byte_Pointer(Owner0);
 if (Value1<>2) then goto Missing;
 N004A21E8_Void_Pointer_Single_Single_Single_Single(@Vector2,x,y,z,w);
 N00890CD0_Void_Pointer_Pointer(PField3C_Pointer(Owner0.Field10)^.Value,@Vector2);
 Missing:
 ;
end;

{ procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs: Integer; var scaling, visible: Boolean) }
procedure GetHighlightRenderSettings(var size:Single;var dirx:Single;var diry:Single;var dirz:Single;var texs:Integer;var scaling:Boolean;var visible:Boolean);stdcall;
var Bits0:Integer absolute size;Bits1:Integer absolute dirx;Bits2:Integer absolute diry;Bits3:Integer absolute dirz;
begin
 Bits0:=PFieldA0_Integer(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits1:=PFieldA4_Integer(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits2:=PFieldA8_Integer(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits3:=PFieldAC_Integer(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 texs:=PFieldB4_Integer(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 scaling:=PFieldB0_Boolean(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 visible:=PField64_Boolean(PFieldEC_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 ;
end;

{ procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean) }
procedure QueryMachineSaveRuntimeToParserFile(const filename:AnsiString;states:Boolean;variables:Boolean;queries:Boolean;custom:Boolean;quest:Boolean);stdcall;
begin
 N005E40E8_Void_Pointer_AnsiString_Boolean_Boolean_Boolean_Boolean_Boolean(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),filename,states,variables,queries,custom,quest);
 ;
end;

{  function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) : Integer }
function QueryMachineQueriesRemove(querieshandle:Integer;queryhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6E6230_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E6230_Owner0(N00705F28_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,querieshandle));
 Value1:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N005E26DC_Integer_Pointer_Pointer(Owner0,Value1);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer }
function QueryMachineQueriesIndexOfByHandle(querieshandle:Integer;queryhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6E62B0_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E62B0_Owner0(N00705F28_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,querieshandle));
 Value1:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N005E26FC_Integer_Pointer_Pointer(Owner0,Value1);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer }
function QueryMachineQueriesIndexOfByID(querieshandle:Integer;const cid:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N00705F28_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,querieshandle);
 if (Value0=nil) then goto Missing;
 Result:=N005E2708_Integer_Pointer_AnsiString(Value0,cid);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer) }
procedure QueryMachineQueryAssign(queryhandle:Integer;sourcequeryhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6E63B8_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E63B8_Owner0(N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,queryhandle));
 Value1:=N00705FB8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,sourcequeryhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N005E1CE0_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer) }
procedure QueryMachineResultsAssign(resultshandle:Integer;sourceresultshandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6E6B28_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E6B28_Owner0(N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle));
 Value1:=N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,sourceresultshandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N005E1808_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer }
function QueryMachineResultsRemove(resultshandle:Integer;resulthandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6E6BD4_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E6BD4_Owner0(N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle));
 Value1:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N005E19A4_Integer_Pointer_Pointer(Owner0,Value1);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer }
function QueryMachineResultsIndexOfByHandle(resultshandle:Integer;resulthandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6E6C54_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E6C54_Owner0(N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle));
 Value1:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N005E19C4_Integer_Pointer_Pointer(Owner0,Value1);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer }
function QueryMachineResultsIndexOfByID(resultshandle:Integer;const cid:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N00705EE0_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resultshandle);
 if (Value0=nil) then goto Missing;
 Result:=N005E19D0_Integer_Pointer_AnsiString(Value0,cid);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer) }
procedure QueryMachineResultAssign(resulthandle:Integer;sourceresulthandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6E6D84_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6E6D84_Owner0(N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,resulthandle));
 Value1:=N00705F70_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,sourceresulthandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N005E0BA4_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure QueryMachineExecuteQuestOnAfterBattle }
procedure QueryMachineExecuteQuestOnAfterBattle();stdcall;
label Missing;
begin
 if (PField88_Cardinal(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N005E2AE0_Void_Pointer_Pointer_Integer_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),PField88_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,0,0);
 Missing:
 ;
end;

{ procedure QueryMachineExecuteQuestOnBeforeBattle }
procedure QueryMachineExecuteQuestOnBeforeBattle();stdcall;
label Missing;
begin
 if (PField8C_Cardinal(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N005E2AE0_Void_Pointer_Pointer_Integer_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),PField8C_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,0,0);
 Missing:
 ;
end;

{ procedure QueryMachineExecuteQuestOnChangeArmy }
procedure QueryMachineExecuteQuestOnChangeArmy();stdcall;
label Missing;
begin
 if (PField90_Cardinal(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N005E2AE0_Void_Pointer_Pointer_Integer_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),PField90_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,0,0);
 Missing:
 ;
end;

{ procedure QueryMachineExecuteQuestOnChangeInventory }
procedure QueryMachineExecuteQuestOnChangeInventory();stdcall;
label Missing;
begin
 if (PField94_Cardinal(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N005E2AE0_Void_Pointer_Pointer_Integer_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),PField94_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,0,0);
 Missing:
 ;
end;

{ procedure QueryMachineExecuteQuestOnCollideObject }
procedure QueryMachineExecuteQuestOnCollideObject();stdcall;
label Missing;
begin
 if (PField98_Cardinal(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N005E2AE0_Void_Pointer_Pointer_Integer_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),PField98_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,0,5);
 Missing:
 ;
end;

{ procedure QueryMachineExecuteQuestOnUncollideObject }
procedure QueryMachineExecuteQuestOnUncollideObject();stdcall;
label Missing;
begin
 if (PField9C_Cardinal(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N005E2AE0_Void_Pointer_Pointer_Integer_Integer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs),PField9C_Pointer(N00705E48_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,0,6);
 Missing:
 ;
end;

{  function ParserSelectMap: Integer }
function ParserSelectMap():Integer;stdcall;
var Owner0:PKeeper_6E9D64_Owner0;
begin
 Owner0:=PKeeper_6E9D64_Owner0(PField88_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectUser: Integer }
function ParserSelectUser():Integer;stdcall;
var Owner0:PKeeper_6E9D88_Owner0;
begin
 Owner0:=PKeeper_6E9D88_Owner0(PField20_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectRecordManager: Integer }
function ParserSelectRecordManager():Integer;stdcall;
var Owner0:PKeeper_6E9DAC_Owner0;
begin
 Owner0:=PKeeper_6E9DAC_Owner0(PField134_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectCurrentStateMachine: Integer }
function ParserSelectCurrentStateMachine():Integer;stdcall;
var Owner0:PKeeper_6E9DD0_Owner0;
begin
 Owner0:=PKeeper_6E9DD0_Owner0(PField8_Pointer(PField18_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectGameObject(const gohandle: Integer): Integer }
function ParserSelectGameObject(gohandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6E9DF4_Owner0;
begin
 Owner0:=PKeeper_6E9DF4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_6E9DF4_Owner0(PField8_Pointer(PField18_Pointer(N007C32EC_Pointer_Pointer(Owner0))^.Value)^.Value);
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectGroup(const grhandle: Integer): Integer }
function ParserSelectGroup(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6E9E3C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6E9E3C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=PField8_Pointer(PField18_Pointer(Owner0.Field18)^.Value)^.Value;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectPlayer(const plhandle: Integer): Integer }
function ParserSelectPlayer(plhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6E9E80_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6E9E80_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0=nil then goto Missing;
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=PField8_Pointer(PField18_Pointer(Owner0.Field24)^.Value)^.Value;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserCreateCurrentStateMachine: Integer }
function ParserCreateCurrentStateMachine():Integer;stdcall;
var Owner0:PKeeper_6E9EC4_Owner0;
begin
 Owner0:=PKeeper_6E9EC4_Owner0(N00866120_Pointer_Pointer(PField18_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserCreateGameObject(const gohandle: Integer): Integer }
function ParserCreateGameObject(gohandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6E9EEC_Owner0;
begin
 Owner0:=PKeeper_6E9EEC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_6E9EEC_Owner0(N00866120_Pointer_Pointer(PField18_Pointer(N007C32EC_Pointer_Pointer(Owner0))^.Value));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserCreateGroup(const grhandle: Integer): Integer }
function ParserCreateGroup(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6E9F38_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6E9F38_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_6E9F38_Owner0(N00866120_Pointer_Pointer(PField18_Pointer(Owner0.Field18)^.Value));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 N00895878_Void_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value);
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserCreatePlayer(const plhandle: Integer): Integer }
function ParserCreatePlayer(plhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6E9F8C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6E9F8C_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_6E9F8C_Owner0(N00866120_Pointer_Pointer(PField18_Pointer(Owner0.Field24)^.Value));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectStateMachineByHandle(const handle: Integer): Integer }
function ParserSelectStateMachineByHandle(handle:Integer):Integer;stdcall;
var Input0:Integer;
begin
 Input0:=handle;
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=PField8_Pointer(PField18_Pointer(Input0)^.Value)^.Value;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserCreateStateMachineByHandle(const handle: Integer): Integer }
function ParserCreateStateMachineByHandle(handle:Integer):Integer;stdcall;
var Input0:Integer;Owner1:PKeeper_6EA080_Owner1;
begin
 Input0:=handle;
 Owner1:=PKeeper_6EA080_Owner1(N00866120_Pointer_Pointer(PField18_Pointer(Input0)^.Value));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner1;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{ procedure ParserFreeStateMachineByHandle(const handle: Integer) }
procedure ParserFreeStateMachineByHandle(handle:Integer);stdcall;
begin
 N00866140_Void_Pointer(PField18_Pointer(handle)^.Value);
 ;
end;

{  function ParserSelectByKey(const aparser: String):Integer }
function ParserSelectByKey(const aparser:AnsiString):Integer;stdcall;
var Owner0:PKeeper_6EA0BC_Owner0;
begin
 Owner0:=PKeeper_6EA0BC_Owner0(N008959F8_Pointer_Pointer_AnsiString(PField70_Pointer(N00705944_Pointer_NoArgs)^.Value,aparser));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner0;
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectByHandle(const aparser: Integer):Integer }
function ParserSelectByHandle(aparser:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;
begin
 Input0:=aparser;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=Input0;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer }
function ParserSelectByHandleByKey(aparser:Integer;const akey:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;Owner2:PKeeper_6EA120_Owner2;
begin
 Input0:=aparser;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=Input0;
 Owner2:=PKeeper_6EA120_Owner2(N008959F8_Pointer_Pointer_AnsiString(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,akey));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner2;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;

{  function ParserCopyFromByKey(const aparser: String):Boolean }
function ParserCopyFromByKey(const aparser:AnsiString):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_6EA1FC_Owner0;
begin
 Result:=False;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Owner0:=PKeeper_6EA1FC_Owner0(N008959F8_Pointer_Pointer_AnsiString(PField70_Pointer(N00705944_Pointer_NoArgs)^.Value,aparser));
 if Owner0=nil then goto Missing;
 N00895878_Void_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value);
 N00898270_Void_Pointer_Pointer_Byte(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Owner0,Byte(1));
 Result:=True;
 Missing:
 ;
end;

{  function ParserCopyToByKey(const aparser: String):Boolean }
function ParserCopyToByKey(const aparser:AnsiString):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_6EA24C_Owner0;
begin
 Result:=False;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Owner0:=PKeeper_6EA24C_Owner0(N008959F8_Pointer_Pointer_AnsiString(PField70_Pointer(N00705944_Pointer_NoArgs)^.Value,aparser));
 if Owner0=nil then goto Missing;
 N00895878_Void_Pointer(Owner0);
 N00898270_Void_Pointer_Pointer_Byte(Owner0,PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Byte(1));
 Result:=True;
 Missing:
 ;
end;

{  function ParserCopyFromByHandle(const aparser: Integer):Boolean }
function ParserCopyFromByHandle(aparser:Integer):Boolean;stdcall;
label Missing;
var Input0:Integer;Value0:Pointer;
begin
 Input0:=aparser;
 Result:=False;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 N00895878_Void_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value);
 N00898270_Void_Pointer_Integer_Byte(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0,Byte(1));
 Result:=True;
 Missing:
 ;
end;

{  function ParserCopyToByHandle(const aparser: Integer):Boolean }
function ParserCopyToByHandle(aparser:Integer):Boolean;stdcall;
label Missing;
var Input0:Integer;Value0:Pointer;
begin
 Input0:=aparser;
 Result:=False;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 Result:=Boolean(Input0);
 N00895878_Void_Boolean(Result);
 N00898270_Void_Boolean_Pointer_Byte(Result,PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Byte(1));
 Result:=True;
 Missing:
 ;
end;

{ procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer) }
procedure ParserSetWideValueByKey(const akey:AnsiString;avaluearg:Integer);stdcall;
label Missing;
var Input0:Integer;Owner1:PKeeper_6EA688_Owner1;
begin
 Input0:=avaluearg;
 Owner1:=PKeeper_6EA688_Owner1(N004A6E54_Pointer_Integer_Integer_Integer(Input0,0,255));
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 N00897250_Void_Pointer_AnsiString_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,akey,PIndexPointer(NativeSlot_008FC6D8)^[Integer(Owner1)]);
 Missing:
 ;
end;

{ procedure ParserSetValueByIndex(index: Integer; const avalue: String) }
procedure ParserSetValueByIndex(index:Integer;const avalue:AnsiString);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 PField10_AnsiString(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0))^.Value:=avalue;
 Missing:
 ;
end;

{ procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer) }
procedure ParserSetWideValueByIndex(index:Integer;avaluearg:Integer);stdcall;
label Missing;
var Input0:Integer;Input1:Integer;Owner2:PKeeper_6EA788_Owner2;
begin
 Input0:=avaluearg;
 Input1:=index;
 Owner2:=PKeeper_6EA788_Owner2(N004A6E54_Pointer_Integer_Integer_Integer(Input0,0,255));
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input1<0) then goto Missing;
 if (Input1>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 N008956F0_Void_Pointer_Pointer(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input1),PIndexPointer(NativeSlot_008FC6D8)^[Integer(Owner2)]);
 Missing:
 ;
end;

{ procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer) }
procedure ParserSetIntValueByIndex(index:Integer;avalue:Integer);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 N008957BC_Void_Pointer_Integer(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0),avalue);
 Missing:
 ;
end;

{ procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float) }
procedure ParserSetFloatValueByIndex(index:Integer;avalue:Single);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 N0089580C_Void_Pointer_Single(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0),avalue);
 Missing:
 ;
end;

{ procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean) }
procedure ParserSetBoolValueByIndex(index:Integer;avalue:Boolean);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 N00895774_Void_Pointer_Boolean(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0),avalue);
 Missing:
 ;
end;

{  function ParserGetIntValueByKey(const akey: String): Integer }
function ParserGetIntValueByKey(const akey:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Selected0:Pointer;
begin
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Selected0:=N00896A8C_Pointer_Pointer_AnsiString_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,akey,0);
 Result:=Integer(Selected0);
 goto Branch1;
 Missing:
 Selected0:=nil;
 Result:=Integer(Selected0);
 Branch1:
 ;
end;

{  function ParserGetBoolValueByKey(const akey: String): Boolean }
function ParserGetBoolValueByKey(const akey:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Selected0:Pointer;
begin
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Selected0:=N008967B4_Pointer_Pointer_AnsiString_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,akey,0);
 Result:=Boolean(Cardinal(Selected0));
 goto Branch1;
 Missing:
 Selected0:=nil;
 Result:=Boolean(Cardinal(Selected0));
 Branch1:
 ;
end;

{  function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String): Integer }
function ParserGetIntValueByKeyByHandle(aparser:Integer;const akey:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;Selected2:Pointer;
begin
 Input0:=aparser;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 Selected2:=N00896A8C_Pointer_Integer_AnsiString_Integer(Input0,akey,0);
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String): Boolean }
function ParserGetBoolValueByKeyByHandle(aparser:Integer;const akey:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;Selected2:Pointer;
begin
 Input0:=aparser;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 Selected2:=N008967B4_Pointer_Integer_AnsiString_Integer(Input0,akey,0);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{  function ParserGetValueByIndex(index: Integer): String }
function ParserGetValueByIndex(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 Result:=PField10_AnsiString(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0))^.Value;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function ParserGetIntValueByIndex(index: Integer): Integer }
function ParserGetIntValueByIndex(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Pointer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 Selected1:=N00895594_Pointer_Pointer(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0));
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function ParserGetFloatValueByIndex(index: Integer): Float }
function ParserGetFloatValueByIndex(index:Integer):Single;stdcall;
label Missing,Branch1;
var Input0:Integer;ResultBits:Integer absolute Result;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 Result:=N008955A0_Single_Pointer(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0));
 goto Branch1;
 Missing:
 ResultBits:=0;
 Branch1:
 ;
end;

{  function ParserGetBoolValueByIndex(index: Integer): Boolean }
function ParserGetBoolValueByIndex(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Pointer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Missing;
 Selected1:=N0089554C_Pointer_Pointer(N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0));
 Result:=Boolean(Cardinal(Selected1));
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Boolean(Cardinal(Selected1));
 Branch1:
 ;
end;

{  function ParserGetCountByKey(const akey: String): Integer }
function ParserGetCountByKey(const akey:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N008959F8_Pointer_Pointer_AnsiString(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,akey);
 if (Value0<>nil) then goto Missing;
 Result:=0;
 goto Branch2;
 Missing:
 Selected1:=N008959B0_Pointer_Pointer(Value0);
 Result:=Integer(Selected1);
 goto Branch2;
 Branch1:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch2:
 ;
end;

{  function ParserGetCountByIndex(index: Integer): Integer }
function ParserGetCountByIndex(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Input0:Integer;Value0:Pointer;Selected2:Pointer;
begin
 Input0:=index;
 if (PField74_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 if (Input0<0) then goto Branch1;
 if (Input0>=N008959B0_Integer_Pointer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value)) then goto Branch1;
 Value0:=N00895D5C_Pointer_Pointer_Integer(PField74_Pointer(N00705944_Pointer_NoArgs)^.Value,Input0);
 if (Value0<>nil) then goto Missing;
 Result:=0;
 goto Branch2;
 Missing:
 Selected2:=N008959B0_Pointer_Pointer(Value0);
 Result:=Integer(Selected2);
 goto Branch2;
 Branch1:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch2:
 ;
end;

{  function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer }
function ParserAddChildByIndex(aparser:Integer;const achild:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;Owner2:PKeeper_6EB388_Owner2;
begin
 Input0:=aparser;
 Value0:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if (Value0=nil) then goto Missing;
 Owner2:=PKeeper_6EB388_Owner2(N00895430_Pointer_Integer_AnsiString(Input0,achild));
 PField74_Pointer(N00705944_Pointer_NoArgs)^.Value:=Owner2;
 goto Branch1;
 Missing:
 PField74_Integer(N00705944_Pointer_NoArgs)^.Value:=0;
 Branch1:
 Result:=PField74_Integer(N00705944_Pointer_NoArgs)^.Value;
 ;
end;
end.
