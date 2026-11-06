unit ScriptStatesBehaviours00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetTriggerManagerEnabled():Boolean;stdcall;
procedure SetTriggerManagerEnabled(enabled:Boolean);stdcall;
procedure TriggerManagerDoRun();stdcall;
procedure TriggerManagerClear();stdcall;
procedure TriggerManagerAdd(const name:AnsiString);stdcall;
procedure TriggerManagerSaveToBinFile(const filename:AnsiString);stdcall;
procedure TriggerManagerLoadFromBinFile(const filename:AnsiString);stdcall;
procedure TriggerManagerSaveToTextFile(const filename:AnsiString);stdcall;
procedure TriggerManagerLoadFromTextFile(const filename:AnsiString);stdcall;
procedure TriggerManagerFromParserStruct(parser:Integer);stdcall;
procedure TriggerManagerToParserStruct(parser:Integer);stdcall;
procedure SetUserValue(const key:AnsiString;const value:AnsiString);stdcall;
procedure SetUserIntValue(const key:AnsiString;value:Integer);stdcall;
function GetUserIntValue(const key:AnsiString):Integer;stdcall;
function GetUserBoolValue(const key:AnsiString):Boolean;stdcall;
procedure SetUserBoolValue(const key:AnsiString;value:Boolean);stdcall;
procedure SetUserValueInd(index:Integer;const value:AnsiString);stdcall;
function GetUserIntValueInd(index:Integer):Integer;stdcall;
procedure SetUserIntValueInd(index:Integer;value:Integer);stdcall;
function GetUserBoolValueInd(index:Integer):Boolean;stdcall;
procedure SetUserBoolValueInd(index:Integer;value:Boolean);stdcall;
function UserProfileReplayIndex(const aname:AnsiString):Integer;stdcall;
function UserProfileCustomIndex(const aname:AnsiString):Integer;stdcall;
function UserGetProfileName():AnsiString;stdcall;
function UserGetProfilesCount():Integer;stdcall;
function UserGetProfileSavesCount():Integer;stdcall;
function UserGetProfileReplaysCount():Integer;stdcall;
function UserGetProfileCustomsCount():Integer;stdcall;
procedure UserProfileRefreshSavesList();stdcall;
procedure UserProfileRefreshReplaysList();stdcall;
procedure UserProfileRefreshCustomsList();stdcall;
procedure UserProfileRefreshProfilesList();stdcall;
function GetUserProfileStateMachineHandle():Integer;stdcall;
procedure BehaviourClear(gohnd:Integer);stdcall;
function GetBehaviourCount(gohnd:Integer):Integer;stdcall;
procedure EffectClear(gohnd:Integer);stdcall;
function GetEffectCount(gohnd:Integer):Integer;stdcall;
function GetOrCreateBehaviourInertia(gohnd:Integer):Integer;stdcall;
function GetPFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
procedure DestroyPFXManager(const managername:AnsiString);stdcall;
function GetPFXPerlinPFXManagerParticleCount(const managername:AnsiString):Integer;stdcall;
function GetPFXPerlinPFXManagerZSort(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXPerlinPFXManagerZSort(const managername:AnsiString;val:Boolean);stdcall;
function GetPFXPerlinPFXManagerZTest(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXPerlinPFXManagerZTest(const managername:AnsiString;val:Boolean);stdcall;
procedure GetPFXPerlinPFXManagerAcceleration(const managername:AnsiString;var x:Single;var y:Single;var z:Single);stdcall;
function GetPFXPerlinPFXManagerFriction(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerFriction(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerMixLSDiff0(const managername:AnsiString):Boolean;stdcall;
procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername:AnsiString;val:Boolean);stdcall;
procedure SetPFXPerlinPFXManagerParticleSize(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerShareLibMaterialName(const managername:AnsiString):AnsiString;stdcall;
procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername:AnsiString;const val:AnsiString);stdcall;
function GetPFXPerlinPFXManagerRotation(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerRotation(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerAspectRatio(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerAspectRatio(const managername:AnsiString;val:Single);stdcall;
function CurrentStateOwner():Integer;stdcall;
function CurrentState():AnsiString;stdcall;
procedure SwitchTo(const state:AnsiString);stdcall;
procedure ExecuteState(const state:AnsiString);stdcall;
procedure SetValueByName(const name:AnsiString;const value:AnsiString);stdcall;
function GetIntValueByName(const name:AnsiString):Integer;stdcall;
procedure SetIntValueByName(const name:AnsiString;value:Integer);stdcall;
function GetBoolValueByName(const name:AnsiString):Boolean;stdcall;
procedure SetBoolValueByName(const name:AnsiString;value:Boolean);stdcall;
procedure SetValueByIndex(index:Integer;const value:AnsiString);stdcall;
function GetIntValueByIndex(index:Integer):Integer;stdcall;
procedure SetIntValueByIndex(index:Integer;value:Integer);stdcall;
function GetBoolValueByIndex(index:Integer):Boolean;stdcall;
procedure SetBoolValueByIndex(index:Integer;value:Boolean);stdcall;
procedure DeleteVariableByIndex(index:Integer);stdcall;
function GetIndexByName(const name:AnsiString):Integer;stdcall;
procedure SetNameByIndex(index:Integer;const name:AnsiString);stdcall;
procedure SetVarsCount(count:Integer);stdcall;
function GetVarsCount():Integer;stdcall;
procedure ArrayAffineVectorSetCount(count:Integer);stdcall;
function ArrayAffineVectorGetCount():Integer;stdcall;
procedure ArrayAffineVectorClear();stdcall;
procedure ArrayPushValue(value:Integer);stdcall;
function ArrayPopValue():Integer;stdcall;
function ArrayGetIndexByValue(value:Integer):Integer;stdcall;
procedure ArraySetDirectCount(count:Integer);stdcall;
function ArrayGetCount():Integer;stdcall;
procedure ArrayClear();stdcall;
procedure ClearVariables();stdcall;
function GetValueExistedByIndex(index:Integer):Boolean;stdcall;
function GetValueExistedByName(const name:AnsiString):Boolean;stdcall;
function StateMachineLibraryGet(const filename:AnsiString):Integer;stdcall;
function StateMachineLibraryGetOrAdd(const filename:AnsiString):Integer;stdcall;
procedure StateMachineSwitchTo(handle:Integer;const state:AnsiString);stdcall;
function StateMachineGetValueByName(handle:Integer;const name:AnsiString):AnsiString;stdcall;
procedure StateMachineSetValueByName(handle:Integer;const name:AnsiString;const value:AnsiString);stdcall;
function StateMachineGetFloatValueByName(handle:Integer;const name:AnsiString):Single;stdcall;
procedure StateMachineSetFloatValueByName(handle:Integer;const name:AnsiString;value:Single);stdcall;
function StateMachineGetIntValueByName(handle:Integer;const name:AnsiString):Integer;stdcall;
procedure StateMachineSetIntValueByName(handle:Integer;const name:AnsiString;value:Integer);stdcall;
function StateMachineGetBoolValueByName(handle:Integer;const name:AnsiString):Boolean;stdcall;
procedure StateMachineSetBoolValueByName(handle:Integer;const name:AnsiString;value:Boolean);stdcall;
function StateMachineGetValueByIndex(handle:Integer;index:Integer):AnsiString;stdcall;
procedure StateMachineSetValueByIndex(handle:Integer;index:Integer;const value:AnsiString);stdcall;
function StateMachineGetFloatValueByIndex(handle:Integer;index:Integer):Single;stdcall;
procedure StateMachineSetFloatValueByIndex(handle:Integer;index:Integer;value:Single);stdcall;
function StateMachineGetIntValueByIndex(handle:Integer;index:Integer):Integer;stdcall;
procedure StateMachineSetIntValueByIndex(handle:Integer;index:Integer;value:Integer);stdcall;
function StateMachineGetBoolValueByIndex(handle:Integer;index:Integer):Boolean;stdcall;
procedure StateMachineSetBoolValueByIndex(handle:Integer;index:Integer;value:Boolean);stdcall;
procedure StateMachineDeleteVariableByIndex(handle:Integer;index:Integer);stdcall;
procedure StateMachineSetNameByIndex(handle:Integer;index:Integer;const name:AnsiString);stdcall;
procedure StateMachineSetVarsCount(handle:Integer;count:Integer);stdcall;
function StateMachineGetVarsCount(handle:Integer):Integer;stdcall;
function StateMachineGetFileScript(handle:Integer):AnsiString;stdcall;
function GetCurrentStateMachineHandle():Integer;stdcall;
function StateMachineLibraryInstrSize():Integer;stdcall;
function StateMachineLibraryCodeSize():Integer;stdcall;
function StateMachineGlobalInstrSize():Integer;stdcall;
function StateMachineGlobalCodeSize():Integer;stdcall;
function GetAddrGlobal(const keyclass:AnsiString;const keyvar:AnsiString):Integer;stdcall;
procedure StateMachineReloadScript(const filescript:AnsiString);stdcall;
procedure StateMachineReloadLibrary();stdcall;
procedure EvaluateCode(const code:AnsiString);stdcall;
function EvaluateFile(const filename:AnsiString):Boolean;stdcall;
function EvaluateCodeThread(const code:AnsiString):Boolean;stdcall;
function EvaluateFileThread(const filename:AnsiString):Boolean;stdcall;
procedure LockThreadAcquire();stdcall;
procedure LockThreadRelease();stdcall;
function RefreshFileList(const path:AnsiString):Integer;stdcall;
function StateMachineGetMapSMHandle():Integer;stdcall;
function StateMachineGetGUISMHandle():Integer;stdcall;
function StateMachineGetGrpSMHandle(const racename:AnsiString):Integer;stdcall;
function StateMachineGetPlrSMHandle(const racename:AnsiString):Integer;stdcall;
function StateMachineGetGrpSMHandleByRaceInd(raceind:Integer):Integer;stdcall;
function StateMachineGetPlrSMHandleByRaceInd(raceind:Integer):Integer;stdcall;
function StateMachineGetOwnerHndByHandle(smhnd:Integer):Integer;stdcall;
function StateMachineGetStateNameByInd(smhnd:Integer;stateind:Integer):AnsiString;stdcall;
procedure StateMachineExecuteByInd(smhnd:Integer;stateind:Integer);stdcall;
procedure StateExecuteByHnd(smhnd:Integer;statehnd:Integer);stdcall;
procedure StateExecuteTagByHnd(smhnd:Integer;statehnd:Integer;taghandle:Integer);stdcall;
procedure StateDirectExecuteByHnd(smhnd:Integer;statehnd:Integer);stdcall;
procedure StateDirectExecuteTagByHnd(smhnd:Integer;statehnd:Integer;taghandle:Integer);stdcall;
function StateGetArgsCount(statehnd:Integer):Integer;stdcall;
function StateGetArgIndByKey(statehnd:Integer;const key:AnsiString;size:Integer):Integer;stdcall;
function GetGroupStateMachineHandle(grhnd:Integer):Integer;stdcall;
function GetPlayerStateMachineHandle(plhnd:Integer):Integer;stdcall;
function GetCurrentStateHandle():Integer;stdcall;
function GetCurrentStateName():AnsiString;stdcall;
function GetCurrentStateIndex():Integer;stdcall;
function GetCurrentStateMachineFileName():AnsiString;stdcall;
function GetCurrentStateIsUsedFile():Boolean;stdcall;
function GetCurrentStateUsedFileName():AnsiString;stdcall;
function GetTagObjectByStateMachine(smhnd:Integer):Integer;stdcall;
procedure MachineLibrarySaveSerialsToFile(const filename:AnsiString);stdcall;
procedure MachineLibraryToSerialTypes(clean:Boolean);stdcall;
procedure SerializedToSerialTypes(clean:Boolean);stdcall;
procedure CleanSerialTypes();stdcall;
procedure ArgumentsToSerialTypes(smhnd:Integer);stdcall;
procedure SaveSerialToParser(parserhnd:Integer;clean:Boolean);stdcall;
procedure LoadSerialFromParser(parserhnd:Integer;clean:Boolean);stdcall;
implementation
{ Script:  function GetTriggerManagerEnabled(): Boolean }
function GetTriggerManagerEnabled():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField3C_Boolean(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=False;
end;

{ Script: procedure SetTriggerManagerEnabled(enabled: Boolean) }
procedure SetTriggerManagerEnabled(enabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00860F78_Void_Pointer_Boolean(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),enabled);
end;

{ Script: procedure TriggerManagerDoRun }
procedure TriggerManagerDoRun();stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N008610A4_Void_Pointer(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script: procedure TriggerManagerClear }
procedure TriggerManagerClear();stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00861204_Void_Pointer(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script: procedure TriggerManagerAdd(const name: String) }
procedure TriggerManagerAdd(const name:AnsiString);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N008610E0_Pointer_Pointer(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs));PField8_AnsiString(Target1)^.Value:=name; end;
end;

{ Script: procedure TriggerManagerSaveToBinFile(const filename : String) }
procedure TriggerManagerSaveToBinFile(const filename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N008612D0_Void_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure TriggerManagerLoadFromBinFile(const filename : String) }
procedure TriggerManagerLoadFromBinFile(const filename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00861330_Void_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure TriggerManagerSaveToTextFile(const filename : String) }
procedure TriggerManagerSaveToTextFile(const filename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00861390_Void_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure TriggerManagerLoadFromTextFile(const filename : String) }
procedure TriggerManagerLoadFromTextFile(const filename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N008613D8_Void_Pointer_AnsiString(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure TriggerManagerFromParserStruct(const parser : Integer) }
procedure TriggerManagerFromParserStruct(parser:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00861430_Void_Pointer_Integer(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),parser);
end;

{ Script: procedure TriggerManagerToParserStruct(const parser : Integer) }
procedure TriggerManagerToParserStruct(parser:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N008614C8_Void_Pointer_Integer(N00705DCC_Pointer_Pointer(N00705944_Pointer_NoArgs),parser);
end;

{ Script: procedure SetUserValue(const key: String; const value: String) }
procedure SetUserValue(const key:AnsiString;const value:AnsiString);stdcall;
begin

 N00863FD0_Void_Pointer_AnsiString_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
end;

{ Script: procedure SetUserIntValue(const key: String; value: Integer) }
procedure SetUserIntValue(const key:AnsiString;value:Integer);stdcall;
begin

 N008640F4_Void_Pointer_AnsiString_Integer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
end;

{ Script:  function GetUserIntValue(const key: String): Integer }
function GetUserIntValue(const key:AnsiString):Integer;stdcall;
begin

 Result:=N0086409C_Integer_Pointer_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
end;

{ Script:  function GetUserBoolValue(const key: String): Boolean }
function GetUserBoolValue(const key:AnsiString):Boolean;stdcall;
begin

 Result:=N0086414C_Boolean_Pointer_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
end;

{ Script: procedure SetUserBoolValue(const key: String; value: Boolean) }
procedure SetUserBoolValue(const key:AnsiString;value:Boolean);stdcall;
begin

 N008641D8_Void_Pointer_AnsiString_Boolean(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
end;

{ Script: procedure SetUserValueInd(index: Integer; const value: String) }
procedure SetUserValueInd(index:Integer;const value:AnsiString);stdcall;
begin

 N0086422C_Void_Pointer_Integer_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
end;

{ Script:  function GetUserIntValueInd(index: Integer): Integer }
function GetUserIntValueInd(index:Integer):Integer;stdcall;
begin

 Result:=N008642F8_Integer_Pointer_Integer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script: procedure SetUserIntValueInd(index: Integer; value: Integer) }
procedure SetUserIntValueInd(index:Integer;value:Integer);stdcall;
begin

 N00864350_Void_Pointer_Integer_Integer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
end;

{ Script:  function GetUserBoolValueInd(index: Integer): Boolean }
function GetUserBoolValueInd(index:Integer):Boolean;stdcall;
begin

 Result:=N008643A8_Boolean_Pointer_Integer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script: procedure SetUserBoolValueInd(index: Integer; value: Boolean) }
procedure SetUserBoolValueInd(index:Integer;value:Boolean);stdcall;
begin

 N0086444C_Void_Pointer_Integer_Boolean(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
end;

{ Script:  function UserProfileReplayIndex(const aname: String): Integer }
function UserProfileReplayIndex(const aname:AnsiString):Integer;stdcall;
begin

 Result:=N00737CCC_Integer_Pointer_AnsiString(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aname);
end;

{ Script:  function UserProfileCustomIndex(const aname: String): Integer }
function UserProfileCustomIndex(const aname:AnsiString):Integer;stdcall;
begin

 Result:=N00737E48_Integer_Pointer_AnsiString(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,aname);
end;

{ Script:  function UserGetProfileName: String }
function UserGetProfileName():AnsiString;stdcall;
begin

 Result:=PField4_AnsiString(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function UserGetProfilesCount: Integer }
function UserGetProfilesCount():Integer;stdcall;
begin

 Result:=N00738538_Integer_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function UserGetProfileSavesCount: Integer }
function UserGetProfileSavesCount():Integer;stdcall;
begin

 Result:=N00738128_Integer_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function UserGetProfileReplaysCount: Integer }
function UserGetProfileReplaysCount():Integer;stdcall;
begin

 Result:=N00737CC0_Integer_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function UserGetProfileCustomsCount: Integer }
function UserGetProfileCustomsCount():Integer;stdcall;
begin

 Result:=N00737E3C_Integer_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure UserProfileRefreshSavesList }
procedure UserProfileRefreshSavesList();stdcall;
begin

 N00738134_Void_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure UserProfileRefreshReplaysList }
procedure UserProfileRefreshReplaysList();stdcall;
begin

 N00738260_Void_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure UserProfileRefreshCustomsList }
procedure UserProfileRefreshCustomsList();stdcall;
begin

 N00738390_Void_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure UserProfileRefreshProfilesList }
procedure UserProfileRefreshProfilesList();stdcall;
begin

 N00738544_Void_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetUserProfileStateMachineHandle: Integer }
function GetUserProfileStateMachineHandle():Integer;stdcall;
begin

 Result:=PField1C_Integer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure BehaviourClear(gohnd: Integer) }
procedure BehaviourClear(gohnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then begin if N004CC40C_Boolean_Pointer(Obj) then begin N004C4B00_Void_Pointer(N004CC3E4_Pointer_Pointer(Obj)); end; end;
end;

{ Script:  function GetBehaviourCount(gohnd: Integer): Integer }
function GetBehaviourCount(gohnd:Integer):Integer;stdcall;
label Missing;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if not (Obj<>nil) then goto Missing;
 if not (N004CC40C_Boolean_Pointer(Obj)) then goto Missing;
 Result:=PFieldC_Integer(N004CC3E4_Pointer_Pointer(Obj))^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script: procedure EffectClear(gohnd: Integer) }
procedure EffectClear(gohnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then begin if N004CC458_Boolean_Pointer(Obj) then begin N004C4B00_Void_Pointer(N004CC430_Pointer_Pointer(Obj)); end; end;
end;

{ Script:  function GetEffectCount(gohnd: Integer): Integer }
function GetEffectCount(gohnd:Integer):Integer;stdcall;
label Missing;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if not (Obj<>nil) then goto Missing;
 if not (N004CC458_Boolean_Pointer(Obj)) then goto Missing;
 Result:=PFieldC_Integer(N004CC430_Pointer_Pointer(Obj))^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script:  function GetOrCreateBehaviourInertia(gohnd: Integer): Integer }
function GetOrCreateBehaviourInertia(gohnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=N005F1648_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetPFXManagerExisted(const managername: String): Boolean }
function GetPFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername)<>nil);
end;

{ Script: procedure DestroyPFXManager(const managername: String) }
procedure DestroyPFXManager(const managername:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then N00404574_Void_Pointer(Obj);
end;

{ Script:  function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer }
function GetPFXPerlinPFXManagerParticleCount(const managername:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=TDispatch50_Integer_NoArgs(PField10_Pointer(Obj)^.Value).Invoke else Result:=0;
end;

{ Script:  function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean }
function GetPFXPerlinPFXManagerZSort(const managername:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField5E_Boolean(PField10_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean) }
procedure SetPFXPerlinPFXManagerZSort(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PField5E_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean }
function GetPFXPerlinPFXManagerZTest(const managername:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField5C_Boolean(PField10_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean) }
procedure SetPFXPerlinPFXManagerZTest(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PField5C_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script: procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float; var y: Float; var z: Float) }
procedure GetPFXPerlinPFXManagerAcceleration(const managername:AnsiString;var x:Single;var y:Single;var z:Single);stdcall;
var Obj:PBorrowed006DEDD4;
begin
 Obj:=PBorrowed006DEDD4(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then begin x:=PField1C_Single(PField68_Pointer(Obj^.At10)^.Value)^.Value;y:=PField20_Single(PField68_Pointer(Obj^.At10)^.Value)^.Value;z:=PField24_Single(PField68_Pointer(Obj^.At10)^.Value)^.Value; end;
end;

{ Script:  function GetPFXPerlinPFXManagerFriction(const managername: String): Float }
function GetPFXPerlinPFXManagerFriction(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField6C_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerFriction(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PField6C_Single(PField10_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float }
function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PFieldA4_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PFieldA4_Single(PField10_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean }
function GetPFXPerlinPFXManagerMixLSDiff0(const managername:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PFieldA0_Boolean(PField10_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val: Boolean) }
procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername:AnsiString;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PFieldA0_Boolean(PField10_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script: procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerParticleSize(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PField9C_Single(PField10_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String): String }
function GetPFXPerlinPFXManagerShareLibMaterialName(const managername:AnsiString):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PFieldF8_AnsiString(PField10_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const val: String) }
procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername:AnsiString;const val:AnsiString);stdcall;
var Obj:PBorrowed006DF1B4;
begin
 Obj:=PBorrowed006DF1B4(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Obj^.At10.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerRotation(const managername: String): Float }
function GetPFXPerlinPFXManagerRotation(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PFieldEC_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerRotation(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PReceiver10_M0088CF7C_Void_Pointer_Single(Obj)^.Value.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float }
function GetPFXPerlinPFXManagerAspectRatio(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PFieldE8_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerAspectRatio(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PReceiver10_M0088CF24_Void_Pointer_Single(Obj)^.Value.Invoke(val);
end;

{ Script:  function CurrentStateOwner(): Integer }
function CurrentStateOwner():Integer;stdcall;
begin

 if PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value<>nil then Result:=N008647A0_Integer_Pointer(PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) else Result:=0;
end;

{ Script:  function CurrentState(): String }
function CurrentState():AnsiString;stdcall;
begin

 if PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value<>nil then Result:=PField8_AnsiString(PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value else Result:='';
end;

{ Script: procedure SwitchTo(const state: String) }
procedure SwitchTo(const state:AnsiString);stdcall;
begin

 PReceiver50_M00863A38_Void_Pointer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(state);
end;

{ Script: procedure ExecuteState(const state: String) }
procedure ExecuteState(const state:AnsiString);stdcall;
begin

 PReceiver50_M008638E0_Void_Pointer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(state);
end;

{ Script: procedure SetValueByName(const name: String; const value: String) }
procedure SetValueByName(const name:AnsiString;const value:AnsiString);stdcall;
begin

 PReceiver50_M00863FD0_Void_Pointer_AnsiString_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(name,value);
end;

{ Script:  function GetIntValueByName(const name: String): Integer }
function GetIntValueByName(const name:AnsiString):Integer;stdcall;
begin

 Result:=PReceiver50_M0086409C_Integer_Pointer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(name);
end;

{ Script: procedure SetIntValueByName(const name: String; value: Integer) }
procedure SetIntValueByName(const name:AnsiString;value:Integer);stdcall;
begin

 PReceiver50_M008640F4_Void_Pointer_AnsiString_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(name,value);
end;

{ Script:  function GetBoolValueByName(const name: String): Boolean }
function GetBoolValueByName(const name:AnsiString):Boolean;stdcall;
begin

 Result:=PReceiver50_M0086414C_Boolean_Pointer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(name);
end;

{ Script: procedure SetBoolValueByName(const name: String; value: Boolean) }
procedure SetBoolValueByName(const name:AnsiString;value:Boolean);stdcall;
begin

 PReceiver50_M008641D8_Void_Pointer_AnsiString_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(name,value);
end;

{ Script: procedure SetValueByIndex(index: Integer; const value: String) }
procedure SetValueByIndex(index:Integer;const value:AnsiString);stdcall;
begin

 PReceiver50_M0086422C_Void_Pointer_Integer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(index,value);
end;

{ Script:  function GetIntValueByIndex(index: Integer): Integer }
function GetIntValueByIndex(index:Integer):Integer;stdcall;
begin

 Result:=PReceiver50_M008642F8_Integer_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(index);
end;

{ Script: procedure SetIntValueByIndex(index: Integer; value: Integer) }
procedure SetIntValueByIndex(index:Integer;value:Integer);stdcall;
begin

 PReceiver50_M00864350_Void_Pointer_Integer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(index,value);
end;

{ Script:  function GetBoolValueByIndex(index: Integer): Boolean }
function GetBoolValueByIndex(index:Integer):Boolean;stdcall;
begin

 Result:=PReceiver50_M008643A8_Boolean_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(index);
end;

{ Script: procedure SetBoolValueByIndex(index: Integer; value: Boolean) }
procedure SetBoolValueByIndex(index:Integer;value:Boolean);stdcall;
begin

 PReceiver50_M0086444C_Void_Pointer_Integer_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(index,value);
end;

{ Script: procedure DeleteVariableByIndex(index: Integer) }
procedure DeleteVariableByIndex(index:Integer);stdcall;
begin

 N0086581C_Void_Pointer_Integer(PField18_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,index);
end;

{ Script:  function GetIndexByName(const name: String): Integer }
function GetIndexByName(const name:AnsiString):Integer;stdcall;
begin

 Result:=N00865338_Integer_Pointer_AnsiString(PField18_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,name);
end;

{ Script: procedure SetNameByIndex(index: Integer; const name: String) }
procedure SetNameByIndex(index:Integer;const name:AnsiString);stdcall;
begin

 PReceiver50_M008644A0_Void_Pointer_Integer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(index,name);
end;

{ Script: procedure SetVarsCount(count: Integer) }
procedure SetVarsCount(count:Integer);stdcall;
begin

 PReceiver50_M008644B8_Void_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(count);
end;

{ Script:  function GetVarsCount(): Integer }
function GetVarsCount():Integer;stdcall;
begin

 Result:=N008644AC_Integer_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script: procedure ArrayAffineVectorSetCount(count: Integer) }
procedure ArrayAffineVectorSetCount(count:Integer);stdcall;
begin

 PReceiver58_M004A95B4_Void_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(count);
end;

{ Script:  function ArrayAffineVectorGetCount(): Integer }
function ArrayAffineVectorGetCount():Integer;stdcall;
begin

 Result:=PField8_Integer(PField58_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure ArrayAffineVectorClear() }
procedure ArrayAffineVectorClear();stdcall;
begin

 N004A96C4_Void_Pointer(PField58_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script: procedure ArrayPushValue(value: Integer) }
procedure ArrayPushValue(value:Integer);stdcall;
begin

 PReceiver54_M0089E558_Void_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(value);
end;

{ Script:  function ArrayPopValue(): Integer }
function ArrayPopValue():Integer;stdcall;
begin

 Result:=N0089E560_Integer_Pointer(PField54_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function ArrayGetIndexByValue(value: Integer): Integer }
function ArrayGetIndexByValue(value:Integer):Integer;stdcall;
begin

 Result:=PReceiver54_M0089DF38_Integer_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(value);
end;

{ Script: procedure ArraySetDirectCount(count: Integer) }
procedure ArraySetDirectCount(count:Integer);stdcall;
begin

 PReceiver54_M0089E0F0_Void_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(count);
end;

{ Script:  function ArrayGetCount(): Integer }
function ArrayGetCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PField54_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure ArrayClear() }
procedure ArrayClear();stdcall;
begin

 TDispatch48_Void_NoArgs(PField54_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
end;

{ Script: procedure ClearVariables() }
procedure ClearVariables();stdcall;
begin

 N00865314_Void_Pointer(PField18_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetValueExistedByIndex(index: Integer): Boolean }
function GetValueExistedByIndex(index:Integer):Boolean;stdcall;
begin

 Result:=PReceiver50_M00864524_Boolean_Pointer_Integer(N00705944_Pointer_NoArgs)^.Value.Invoke(index);
end;

{ Script:  function GetValueExistedByName(const name: String): Boolean }
function GetValueExistedByName(const name:AnsiString):Boolean;stdcall;
begin

 Result:=PReceiver50_M0086450C_Boolean_Pointer_AnsiString(N00705944_Pointer_NoArgs)^.Value.Invoke(name);
end;

{ Script:  function StateMachineLibraryGet(const filename: String): Integer }
function StateMachineLibraryGet(const filename:AnsiString):Integer;stdcall;
begin

 Result:=N0056A880_Integer_Pointer_AnsiString(PField4C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,filename);
end;

{ Script:  function StateMachineLibraryGetOrAdd(const filename: String): Integer }
function StateMachineLibraryGetOrAdd(const filename:AnsiString):Integer;stdcall;
begin

 Result:=N0056A838_Integer_Pointer_AnsiString(PField4C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,filename);
end;

{ Script: procedure StateMachineSwitchTo(const handle: Integer; const state: String) }
procedure StateMachineSwitchTo(handle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N00863A38_Void_Pointer_AnsiString(Obj,state);
end;

{ Script:  function StateMachineGetValueByName(const handle: Integer; const name: String): String }
function StateMachineGetValueByName(handle:Integer;const name:AnsiString):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N00863FB4_AnsiString_Pointer_AnsiString(Obj,name) else Result:='';
end;

{ Script: procedure StateMachineSetValueByName(const handle: Integer; const name: String; const value: String) }
procedure StateMachineSetValueByName(handle:Integer;const name:AnsiString;const value:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N00863FD0_Void_Pointer_AnsiString_AnsiString(Obj,name,value);
end;

{ Script:  function StateMachineGetFloatValueByName(const handle: Integer; const name: String): Float }
function StateMachineGetFloatValueByName(handle:Integer;const name:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N00863FDC_Single_Pointer_AnsiString(Obj,name) else Result:=0.0;
end;

{ Script: procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String; value: Float) }
procedure StateMachineSetFloatValueByName(handle:Integer;const name:AnsiString;value:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N00864040_Void_Pointer_AnsiString_Single(Obj,name,value);
end;

{ Script:  function StateMachineGetIntValueByName(const handle: Integer; const name: String): Integer }
function StateMachineGetIntValueByName(handle:Integer;const name:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N0086409C_Integer_Pointer_AnsiString(Obj,name) else Result:=0;
end;

{ Script: procedure StateMachineSetIntValueByName(const handle: Integer; const name: String; value: Integer) }
procedure StateMachineSetIntValueByName(handle:Integer;const name:AnsiString;value:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N008640F4_Void_Pointer_AnsiString_Integer(Obj,name,value);
end;

{ Script:  function StateMachineGetBoolValueByName(const handle: Integer; const name: String): Boolean }
function StateMachineGetBoolValueByName(handle:Integer;const name:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N0086414C_Boolean_Pointer_AnsiString(Obj,name) else Result:=False;
end;

{ Script: procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String; value: Boolean) }
procedure StateMachineSetBoolValueByName(handle:Integer;const name:AnsiString;value:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N008641D8_Void_Pointer_AnsiString_Boolean(Obj,name,value);
end;

{ Script:  function StateMachineGetValueByIndex(const handle: Integer; const index: Integer): String }
function StateMachineGetValueByIndex(handle:Integer;index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N00864210_AnsiString_Pointer_Integer(Obj,index) else Result:='';
end;

{ Script: procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: String) }
procedure StateMachineSetValueByIndex(handle:Integer;index:Integer;const value:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N0086422C_Void_Pointer_Integer_AnsiString(Obj,index,value);
end;

{ Script:  function StateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Float }
function StateMachineGetFloatValueByIndex(handle:Integer;index:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N00864238_Single_Pointer_Integer(Obj,index) else Result:=0.0;
end;

{ Script: procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Float) }
procedure StateMachineSetFloatValueByIndex(handle:Integer;index:Integer;value:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N0086429C_Void_Pointer_Integer_Single(Obj,index,value);
end;

{ Script:  function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer }
function StateMachineGetIntValueByIndex(handle:Integer;index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N008642F8_Integer_Pointer_Integer(Obj,index) else Result:=0;
end;

{ Script: procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer) }
procedure StateMachineSetIntValueByIndex(handle:Integer;index:Integer;value:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N00864350_Void_Pointer_Integer_Integer(Obj,index,value);
end;

{ Script:  function StateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean }
function StateMachineGetBoolValueByIndex(handle:Integer;index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N008643A8_Boolean_Pointer_Integer(Obj,index) else Result:=False;
end;

{ Script: procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean) }
procedure StateMachineSetBoolValueByIndex(handle:Integer;index:Integer;value:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N0086444C_Void_Pointer_Integer_Boolean(Obj,index,value);
end;

{ Script: procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer) }
procedure StateMachineDeleteVariableByIndex(handle:Integer;index:Integer);stdcall;
var Obj:PBorrowed006C3EBC;
begin
 Obj:=PBorrowed006C3EBC(N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle));
 if Obj<>nil then Obj^.At18.Invoke(index);
end;

{ Script: procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: String) }
procedure StateMachineSetNameByIndex(handle:Integer;index:Integer;const name:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N008644A0_Void_Pointer_Integer_AnsiString(Obj,index,name);
end;

{ Script: procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer) }
procedure StateMachineSetVarsCount(handle:Integer;count:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then N008644B8_Void_Pointer_Integer(Obj,count);
end;

{ Script:  function StateMachineGetVarsCount(const handle: Integer): Integer }
function StateMachineGetVarsCount(handle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=N008644AC_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function StateMachineGetFileScript(const handle: Integer): String }
function StateMachineGetFileScript(handle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=PField20_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetCurrentStateMachineHandle(): Integer }
function GetCurrentStateMachineHandle():Integer;stdcall;
begin

 Result:=PField50_Integer(N00705944_Pointer_NoArgs)^.Value;
end;

{ Script:  function StateMachineLibraryInstrSize(): Integer }
function StateMachineLibraryInstrSize():Integer;stdcall;
begin

 Result:=N007181F0_Integer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function StateMachineLibraryCodeSize(): Integer }
function StateMachineLibraryCodeSize():Integer;stdcall;
begin

 Result:=N00718234_Integer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function StateMachineGlobalInstrSize(): Integer }
function StateMachineGlobalInstrSize():Integer;stdcall;
begin

 Result:=N0071827C_Integer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function StateMachineGlobalCodeSize(): Integer }
function StateMachineGlobalCodeSize():Integer;stdcall;
begin

 Result:=N0071828C_Integer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function GetAddrGlobal(const keyclass, keyvar: String): Integer }
function GetAddrGlobal(const keyclass:AnsiString;const keyvar:AnsiString):Integer;stdcall;
begin

 Result:=N0070AAF0_Integer_Pointer_AnsiString_AnsiString(N00705944_Pointer_NoArgs,keyclass,keyvar);
end;

{ Script: procedure StateMachineReloadScript(const filescript: String) }
procedure StateMachineReloadScript(const filescript:AnsiString);stdcall;
begin

 N0056AA4C_Void_Pointer_AnsiString(PField4C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,filescript);
end;

{ Script: procedure StateMachineReloadLibrary }
procedure StateMachineReloadLibrary();stdcall;
begin

 N0056AA68_Void_Pointer(PField4C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure EvaluateCode(const code: String) }
procedure EvaluateCode(const code:AnsiString);stdcall;
begin

 N0070AC7C_Void_Pointer_AnsiString(N00705944_Pointer_NoArgs,code);
end;

{ Script:  function EvaluateFile(const filename: String): Boolean }
function EvaluateFile(const filename:AnsiString):Boolean;stdcall;
begin

 Result:=N0070ACA0_Boolean_Pointer_AnsiString(N00705944_Pointer_NoArgs,filename);
end;

{ Script:  function EvaluateCodeThread(const code: String): Boolean }
function EvaluateCodeThread(const code:AnsiString):Boolean;stdcall;
begin

 Result:=N0070AD00_Boolean_Pointer_AnsiString(N00705944_Pointer_NoArgs,code);
end;

{ Script:  function EvaluateFileThread(const filename: String): Boolean }
function EvaluateFileThread(const filename:AnsiString):Boolean;stdcall;
begin

 Result:=N0070AD40_Boolean_Pointer_AnsiString(N00705944_Pointer_NoArgs,filename);
end;

{ Script: procedure LockThreadAcquire }
procedure LockThreadAcquire();stdcall;
begin

 if PFieldFC_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then TDispatch0_Void_NoArgs(PFieldFC_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
end;

{ Script: procedure LockThreadRelease }
procedure LockThreadRelease();stdcall;
begin

 if PFieldFC_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then TDispatch4_Void_NoArgs(PFieldFC_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
end;

{ Script:  function RefreshFileList(const path: String): Integer }
function RefreshFileList(const path:AnsiString):Integer;stdcall;
begin

 Result:=N0070ADA0_Integer_Pointer_AnsiString(N00705944_Pointer_NoArgs,path);
end;

{ Script:  function StateMachineGetMapSMHandle: Integer }
function StateMachineGetMapSMHandle():Integer;stdcall;
begin

 Result:=PField58_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function StateMachineGetGUISMHandle: Integer }
function StateMachineGetGUISMHandle():Integer;stdcall;
begin

 Result:=PField2C0_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function StateMachineGetGrpSMHandle(const racename: String): Integer }
function StateMachineGetGrpSMHandle(const racename:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename);
 if Obj<>nil then Result:=PField24_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function StateMachineGetPlrSMHandle(const racename: String): Integer }
function StateMachineGetPlrSMHandle(const racename:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename);
 if Obj<>nil then Result:=PField20_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer }
function StateMachineGetGrpSMHandleByRaceInd(raceind:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DDC_Pointer_Pointer_Integer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),raceind);
 if Obj<>nil then Result:=PField24_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer }
function StateMachineGetPlrSMHandleByRaceInd(raceind:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DDC_Pointer_Pointer_Integer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),raceind);
 if Obj<>nil then Result:=PField20_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer }
function StateMachineGetOwnerHndByHandle(smhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);
 if Obj<>nil then Result:=PField4_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String }
function StateMachineGetStateNameByInd(smhnd:Integer;stateind:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);
 if Obj<>nil then Result:=N00863E74_AnsiString_Pointer_Integer(Obj,stateind) else Result:='';
end;

{ Script: procedure StateMachineExecuteByInd(const smhnd, stateind: Integer) }
procedure StateMachineExecuteByInd(smhnd:Integer;stateind:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);
 if Obj<>nil then N00863934_Void_Pointer_Integer(Obj,stateind);
end;

{ Script: procedure StateExecuteByHnd(const smhnd, statehnd: Integer) }
procedure StateExecuteByHnd(smhnd:Integer;statehnd:Integer);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00706048_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,statehnd);
 if Obj<>nil then begin Target1:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);if Target1<>nil then begin TDispatchC_Void_Pointer(Obj).Invoke(Target1); end; end;
end;

{ Script: procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer) }
procedure StateExecuteTagByHnd(smhnd:Integer;statehnd:Integer;taghandle:Integer);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00706048_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,statehnd);
 if Obj<>nil then begin Target1:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);if Target1<>nil then begin TDispatch10_Void_Pointer_Integer(Obj).Invoke(Target1,taghandle); end; end;
end;

{ Script: procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer) }
procedure StateDirectExecuteByHnd(smhnd:Integer;statehnd:Integer);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00706048_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,statehnd);
 if Obj<>nil then begin Target1:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);if Target1<>nil then begin TDispatch14_Void_Pointer(Obj).Invoke(Target1); end; end;
end;

{ Script: procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer) }
procedure StateDirectExecuteTagByHnd(smhnd:Integer;statehnd:Integer;taghandle:Integer);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00706048_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,statehnd);
 if Obj<>nil then begin Target1:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);if Target1<>nil then begin TDispatch18_Void_Pointer_Integer(Obj).Invoke(Target1,taghandle); end; end;
end;

{ Script:  function StateGetArgsCount(const statehnd: Integer): Integer }
function StateGetArgsCount(statehnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706048_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,statehnd);
 if Obj<>nil then Result:=N008650D0_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size: Integer): Integer }
function StateGetArgIndByKey(statehnd:Integer;const key:AnsiString;size:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706048_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,statehnd);
 if Obj<>nil then Result:=N008651F4_Integer_Pointer_AnsiString_Integer(Obj,key,size) else Result:=0;
end;

{ Script:  function GetGroupStateMachineHandle(const grhnd: Integer): Integer }
function GetGroupStateMachineHandle(grhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhnd);
 if Obj<>nil then Result:=PField18_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetPlayerStateMachineHandle(const plhnd: Integer): Integer }
function GetPlayerStateMachineHandle(plhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField24_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetCurrentStateHandle: Integer }
function GetCurrentStateHandle():Integer;stdcall;
begin

 Result:=PField8_Integer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetCurrentStateName: String }
function GetCurrentStateName():AnsiString;stdcall;
begin

 if PField50_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N00863B2C_AnsiString_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value) else Result:='';
end;

{ Script:  function GetCurrentStateIndex: Integer }
function GetCurrentStateIndex():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetCurrentStateMachineFileName: String }
function GetCurrentStateMachineFileName():AnsiString;stdcall;
begin

 Result:=PField20_AnsiString(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetCurrentStateIsUsedFile: Boolean }
function GetCurrentStateIsUsedFile():Boolean;stdcall;
begin

 if PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value<>nil then Result:=N00864888_Boolean_Pointer(PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) else Result:=False;
end;

{ Script:  function GetCurrentStateUsedFileName: String }
function GetCurrentStateUsedFileName():AnsiString;stdcall;
begin

 if PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value<>nil then Result:=PField14_AnsiString(PField8_Pointer(PField50_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value else Result:='';
end;

{ Script:  function GetTagObjectByStateMachine(const smhnd: Integer): Integer }
function GetTagObjectByStateMachine(smhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);
 if Obj<>nil then Result:=PField10_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure MachineLibrarySaveSerialsToFile(const filename: String) }
procedure MachineLibrarySaveSerialsToFile(const filename:AnsiString);stdcall;
begin

 N0056AD58_Void_Pointer_AnsiString(N00705E7C_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure MachineLibraryToSerialTypes(const clean: Boolean) }
procedure MachineLibraryToSerialTypes(clean:Boolean);stdcall;
begin

 N0070BEF0_Void_Pointer_Boolean(N00705944_Pointer_NoArgs,clean);
end;

{ Script: procedure SerializedToSerialTypes(const clean: Boolean) }
procedure SerializedToSerialTypes(clean:Boolean);stdcall;
begin

 N0070BF48_Void_Pointer_Boolean(N00705944_Pointer_NoArgs,clean);
end;

{ Script: procedure CleanSerialTypes }
procedure CleanSerialTypes();stdcall;
begin

 N0070AEA0_Void_Pointer(N00705944_Pointer_NoArgs);
end;

{ Script: procedure ArgumentsToSerialTypes(const smhnd: Integer) }
procedure ArgumentsToSerialTypes(smhnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706000_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,smhnd);
 if Obj<>nil then N0070BE60_Void_Pointer_Pointer(N00705944_Pointer_NoArgs,Obj);
end;

{ Script: procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean) }
procedure SaveSerialToParser(parserhnd:Integer;clean:Boolean);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=parserhnd;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N0070C6B4_Void_Pointer_Integer_Boolean(N00705944_Pointer_NoArgs,Input0,clean);
end;

{ Script: procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean) }
procedure LoadSerialFromParser(parserhnd:Integer;clean:Boolean);stdcall;
var Input0:Integer;Obj:Pointer;
begin
 Input0:=parserhnd;Obj:=N0070643C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0);
 if Obj<>nil then N0070C4B4_Void_Pointer_Integer_Boolean(N00705944_Pointer_NoArgs,Input0,clean);
end;

end.
