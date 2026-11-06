unit ScriptPlayersCalendar01;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure SetStretchBrushUseGrid(value:Boolean);stdcall;
function GetStretchBrushCollisionPriority():Integer;stdcall;
procedure SetStretchBrushCollisionPriority(val:Integer);stdcall;
function GetStretchBrushLocked():Boolean;stdcall;
procedure SetStretchBrushLocked(value:Boolean);stdcall;
procedure SetStretchBrushLockedOffset(value:Single);stdcall;
function GetUserStretchGroupsCount():Integer;stdcall;
procedure UserStretchGroupsCopyToTemporary();stdcall;
procedure RegenerateMapNeeded();stdcall;
procedure CloseQuery();stdcall;
function GetShadowEnabled():Boolean;stdcall;
procedure SetShadowEnabled(enabled:Boolean);stdcall;
function GetShadowMapSize():Integer;stdcall;
procedure SetShadowMapSize(size:Integer);stdcall;
procedure SetShadowMapScaleHeight(val:Single);stdcall;
procedure SetShadowMapAddHeight(val:Single);stdcall;
procedure SetShadowMapLightDepth(val:Single);stdcall;
function GetRealTime():Single;stdcall;
function GetSeasonType():Integer;stdcall;
procedure PlayerSwitchToByHandle(plhandle:Integer;const state:AnsiString);stdcall;
procedure SetCurrentScenarioName(const name:AnsiString);stdcall;
procedure SetCurrentScenarioIndex(index:Integer);stdcall;
procedure BeginPlayingCurrentScenario();stdcall;
procedure EndPlayingCurrentScenario();stdcall;
function IsPlayingCurrentScenarioImmediately():Boolean;stdcall;
procedure DestroyEditManagerPickedObjects();stdcall;
procedure DestroyGameManagerPickedObjects();stdcall;
procedure SetProgressingPauseMode(value:Boolean);stdcall;
function GetProgressingPauseMode():Boolean;stdcall;
procedure ProjectSaveOptions();stdcall;
procedure SetGameManagerStretchTargetMode(btargetmode:Boolean);stdcall;
procedure GameManagerBeginSelection();stdcall;
procedure GameManagerEndSelection();stdcall;
function GetGameManagerRestrictSelection():Boolean;stdcall;
procedure SetGameManagerRestrictSelection(value:Boolean);stdcall;
function GetGameManagerSelectionUseStep():Boolean;stdcall;
procedure SetGameManagerSelectionUseStep(value:Boolean);stdcall;
procedure SetLocaleTableFileName(const val:AnsiString);stdcall;
procedure SetLocaleTableListFileName(const val:AnsiString);stdcall;
function GetLocaleTableListUseTags():Boolean;stdcall;
procedure SetLocaleTableListUseTags(val:Boolean);stdcall;
function CountLocaleTableList():Integer;stdcall;
function IndexOfLocaleTableList(const id:AnsiString):Integer;stdcall;
function IndexOfLocaleTableListByFile(const filename:AnsiString):Integer;stdcall;
function GetCurrentGameMapType():Integer;stdcall;
procedure SetCurrentGameMapType(val:Integer);stdcall;
procedure SetFullScreenMode(amode:Integer);stdcall;
function GetCurrentResolutionMode():Integer;stdcall;
procedure CleanRecordManager();stdcall;
procedure ClearRecordManager();stdcall;
procedure EnvironmentLoadLensFlareFromFile(const afile:AnsiString);stdcall;
procedure EnvironmentSetSkyDomeMaterial(const amatname:AnsiString);stdcall;
function EnvironmentGetSkyDomeMaterial():AnsiString;stdcall;
procedure EnvironmentSetFogDensity(avalue:Single);stdcall;
function GetAIRegionNameByHandle(reghnd:Integer):AnsiString;stdcall;
function GetAIRegionHandleByName(const name:AnsiString):Integer;stdcall;
function GetAIRegionHandleByIndex(index:Integer):Integer;stdcall;
function GetAIRegionEnabledByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionEnabledByHandle(reghnd:Integer;enabled:Boolean);stdcall;
function GetAIRegionCountOfGroupsByHandle(reghnd:Integer):Integer;stdcall;
function GetAIRegionCountOfGameObjectsByHandle(reghnd:Integer):Integer;stdcall;
function AIRegionDoScanObjectsExtByHandle(reghnd:Integer;clear:Boolean;notify:Boolean):Integer;stdcall;
procedure AIRegionDoClearObjectsByHandle(reghnd:Integer);stdcall;
function GetAIRegionNotifyStateNameByHandle(reghnd:Integer):AnsiString;stdcall;
procedure SetAIRegionExtendsByHandle(reghnd:Integer;minx:Single;miny:Single;maxx:Single;maxy:Single);stdcall;
procedure DeleteAIRegionByIndex(airegind:Integer);stdcall;
procedure AIRegionSaveToTextFile(const filename:AnsiString);stdcall;
procedure AIRegionLoadFromTextFile(const filename:AnsiString);stdcall;
procedure AIRegionFromParserStruct(parser:Integer);stdcall;
procedure AIRegionToParserStruct(parser:Integer);stdcall;
function GetAIRegionStateMachineHandle(reghnd:Integer):Integer;stdcall;
function GetAIRegionStateMachineHandleByName(const regname:AnsiString):Integer;stdcall;
function GetAIRegionScanObjectsByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionScanObjectsByHandle(reghnd:Integer;scanobj:Boolean);stdcall;
function GetAIRegionOnProgressByHandle(reghnd:Integer):AnsiString;stdcall;
procedure SetAIRegionOnProgressByHandle(reghnd:Integer;const onprogress:AnsiString);stdcall;
function GetAIRegionIntervalByHandle(reghnd:Integer):Integer;stdcall;
procedure SetAIRegionIntervalByHandle(reghnd:Integer;interval:Integer);stdcall;
function GetAIRegionScanPlayerByHandle(reghnd:Integer):Integer;stdcall;
procedure SetAIRegionScanPlayerByHandle(reghnd:Integer;plhnd:Integer);stdcall;
function GetAIRegionScanModeByHandle(reghnd:Integer):Integer;stdcall;
procedure SetAIRegionScanModeByHandle(reghnd:Integer;scanmode:Integer);stdcall;
function GetAIRegionOnIncludeByHandle(reghnd:Integer):AnsiString;stdcall;
procedure SetAIRegionOnIncludeByHandle(reghnd:Integer;const oninclude:AnsiString);stdcall;
function GetAIRegionOnDecludeByHandle(reghnd:Integer):AnsiString;stdcall;
procedure SetAIRegionOnDecludeByHandle(reghnd:Integer;const ondeclude:AnsiString);stdcall;
function GetAIRegionOnNotifyByHandle(reghnd:Integer):AnsiString;stdcall;
procedure SetAIRegionOnNotifyByHandle(reghnd:Integer;const onnotify:AnsiString);stdcall;
function GetAIRegionExecuteAsFuncByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionExecuteAsFuncByHandle(reghnd:Integer;execasfunc:Boolean);stdcall;
function GetAIRegionUseCollisionByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionUseCollisionByHandle(reghnd:Integer;val:Boolean);stdcall;
function GetAIRegionUseScanPlayerByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionUseScanPlayerByHandle(reghnd:Integer;val:Boolean);stdcall;
function GetAIRegionUseInitializedByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionUseInitializedByHandle(reghnd:Integer;val:Boolean);stdcall;
function GetAIRegionUsePlayableObjByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionUsePlayableObjByHandle(reghnd:Integer;val:Boolean);stdcall;
function GetAIRegionUseVisibleByHandle(reghnd:Integer):Boolean;stdcall;
procedure SetAIRegionUseVisibleByHandle(reghnd:Integer;val:Boolean);stdcall;
procedure TerrainBordersSmooth();stdcall;
procedure TerrainBordersNormalize();stdcall;
procedure SetTerrainBordersEnabled(enabled:Boolean);stdcall;
function GetTerrainBordersEnabled():Boolean;stdcall;
procedure SetCurrentHDRIndex(hdrindex:Integer);stdcall;
function GetCurrentHDRIndex():Integer;stdcall;
procedure SetCurrentPHDRIndex(phdrindex:Integer);stdcall;
function GetCurrentPHDRIndex():Integer;stdcall;
function GetDOFEnable():Boolean;stdcall;
procedure SetDOFEnable(val:Boolean);stdcall;
function GetSSAOEnable():Boolean;stdcall;
procedure SetSSAOEnable(val:Boolean);stdcall;
function GetFXAAEnable():Boolean;stdcall;
procedure SetFXAAEnable(val:Boolean);stdcall;
implementation
{ Script: procedure SetStretchBrushUseGrid(value: Boolean) }
procedure SetStretchBrushUseGrid(value:Boolean);stdcall;
begin

 PField10D_Boolean(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=value;
end;

{ Script:  function GetStretchBrushCollisionPriority: Integer }
function GetStretchBrushCollisionPriority():Integer;stdcall;
begin

 if PField120_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value<>nil then Result:=PField14_Integer(PField38_Pointer(PField120_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetStretchBrushCollisionPriority(val: Integer) }
procedure SetStretchBrushCollisionPriority(val:Integer);stdcall;
begin

 if PField120_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value<>nil then PField14_Integer(PField38_Pointer(PField120_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)^.Value:=val;
end;

{ Script: function GetStretchBrushLocked(): boolean }
function GetStretchBrushLocked():Boolean;stdcall;
begin

 Result:=PField160_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetStretchBrushLocked(value: boolean) }
procedure SetStretchBrushLocked(value:Boolean);stdcall;
begin

 PField160_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=value;
end;

{ Script: procedure SetStretchBrushLockedOffset(value: Float) }
procedure SetStretchBrushLockedOffset(value:Single);stdcall;
begin

 PField17C_Single(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=value;
end;

{ Script: function GetUserStretchGroupsCount: Integer }
function GetUserStretchGroupsCount():Integer;stdcall;
begin

 Result:=N0079AF6C_Integer_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure UserStretchGroupsCopyToTemporary() }
procedure UserStretchGroupsCopyToTemporary();stdcall;
begin

 N0079B074_Void_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure RegenerateMapNeeded() }
procedure RegenerateMapNeeded();stdcall;
begin

 PFieldF1_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=True;
end;

{ Script: procedure CloseQuery() }
procedure CloseQuery();stdcall;
begin

 PFieldF0_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=True;
end;

{ Script:  function GetShadowEnabled(): Boolean }
function GetShadowEnabled():Boolean;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PFieldD3_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value else Result:=False;
end;

{ Script: procedure SetShadowEnabled(enabled: Boolean) }
procedure SetShadowEnabled(enabled:Boolean);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N005DC58C_Void_Pointer_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),enabled);
end;

{ Script:  function GetShadowMapSize(): Integer }
function GetShadowMapSize():Integer;stdcall;
begin

 Result:=PFieldB4_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetShadowMapSize(size: Integer) }
procedure SetShadowMapSize(size:Integer);stdcall;
var Input0:Integer;
begin
 Input0:=size;
 begin N0081C438_Void_Pointer_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,Input0);N0081C4A8_Void_Pointer_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,Input0); end;
end;

{ Script: procedure SetShadowMapScaleHeight(val: Float) }
procedure SetShadowMapScaleHeight(val:Single);stdcall;
begin

 PField1A8_Single(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script: procedure SetShadowMapAddHeight(val: Float) }
procedure SetShadowMapAddHeight(val:Single);stdcall;
begin

 PField188_Single(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script: procedure SetShadowMapLightDepth(val: Float) }
procedure SetShadowMapLightDepth(val:Single);stdcall;
begin

 PFieldF0_Single(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script:  function GetRealTime(): Float }
function GetRealTime():Single;stdcall;
begin
 Result:=N0040EFF4_Single_NoArgs;
end;

{ Script:  function GetSeasonType(): Integer }
function GetSeasonType():Integer;stdcall;
begin

 if PField18_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value<>nil then Result:=PField18_Byte(PField18_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value else Result:=0;
end;

{ Script: procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String) }
procedure PlayerSwitchToByHandle(plhandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0078F664_Void_Pointer_AnsiString(Obj,state);
end;

{ Script: procedure SetCurrentScenarioName(const name: String) }
procedure SetCurrentScenarioName(const name:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N007A4C00_Void_Pointer_AnsiString(PField44_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
end;

{ Script: procedure SetCurrentScenarioIndex(index: Integer) }
procedure SetCurrentScenarioIndex(index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N007A4BBC_Void_Pointer_Integer(PField44_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);
end;

{ Script: procedure BeginPlayingCurrentScenario() }
procedure BeginPlayingCurrentScenario();stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N007A4B94_Pointer_Pointer(PField44_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);if Target1<>nil then begin N007A4A74_Void_Pointer(N007A4B94_Pointer_Pointer(PField44_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)); end; end;
end;

{ Script: procedure EndPlayingCurrentScenario() }
procedure EndPlayingCurrentScenario();stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N007A4B94_Pointer_Pointer(PField44_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);if Target1<>nil then begin N007A4A88_Void_Pointer(N007A4B94_Pointer_Pointer(PField44_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)); end; end;
end;

{ Script:  function IsPlayingCurrentScenarioImmediately(): Boolean }
function IsPlayingCurrentScenarioImmediately():Boolean;stdcall;
begin

 Result:=PField6C_Boolean(N00705944_Pointer_NoArgs)^.Value;
end;

{ Script: procedure DestroyEditManagerPickedObjects() }
procedure DestroyEditManagerPickedObjects();stdcall;
begin

 N0075E49C_Void_Pointer(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure DestroyGameManagerPickedObjects() }
procedure DestroyGameManagerPickedObjects();stdcall;
begin

 N0075E49C_Void_Pointer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure SetProgressingPauseMode(value: Boolean) }
procedure SetProgressingPauseMode(value:Boolean);stdcall;
begin

 PReceiver4C_M007175D0_Void_Pointer_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(value);
end;

{ Script:  function GetProgressingPauseMode:Boolean }
function GetProgressingPauseMode():Boolean;stdcall;
begin

 Result:=N007175C0_Boolean_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script: procedure ProjectSaveOptions }
procedure ProjectSaveOptions();stdcall;
begin

 N007110D0_Void_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script: procedure SetGameManagerStretchTargetMode(btargetmode: Boolean) }
procedure SetGameManagerStretchTargetMode(btargetmode:Boolean);stdcall;
begin

 N00742A2C_Void_Pointer_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,btargetmode);
end;

{ Script: procedure GameManagerBeginSelection }
procedure GameManagerBeginSelection();stdcall;
begin

 N007425E0_Void_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure GameManagerEndSelection }
procedure GameManagerEndSelection();stdcall;
begin

 N00742600_Void_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetGameManagerRestrictSelection(): boolean }
function GetGameManagerRestrictSelection():Boolean;stdcall;
begin

 Result:=PField11B_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetGameManagerRestrictSelection(value: boolean) }
procedure SetGameManagerRestrictSelection(value:Boolean);stdcall;
begin

 PField11B_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=value;
end;

{ Script:  function GetGameManagerSelectionUseStep(): boolean }
function GetGameManagerSelectionUseStep():Boolean;stdcall;
begin

 Result:=PFieldD0_Boolean(PFieldC8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetGameManagerSelectionUseStep(value: boolean) }
procedure SetGameManagerSelectionUseStep(value:Boolean);stdcall;
begin

 PFieldD0_Boolean(PFieldC8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=value;
end;

{ Script: procedure SetLocaleTableFileName(const val: String) }
procedure SetLocaleTableFileName(const val:AnsiString);stdcall;
begin

 N00753CBC_Void_Pointer_AnsiString(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,val);
end;

{ Script: procedure SetLocaleTableListFileName(const val: String) }
procedure SetLocaleTableListFileName(const val:AnsiString);stdcall;
begin

 N00753C18_Void_Pointer_AnsiString(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,val);
end;

{ Script:  function GetLocaleTableListUseTags: Boolean }
function GetLocaleTableListUseTags():Boolean;stdcall;
begin

 Result:=PField10_Boolean(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetLocaleTableListUseTags(const val: Boolean) }
procedure SetLocaleTableListUseTags(val:Boolean);stdcall;
begin

 PField10_Boolean(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=val;
end;

{ Script:  function CountLocaleTableList: Integer }
function CountLocaleTableList():Integer;stdcall;
begin

 Result:=N005DE0BC_Integer_Pointer(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function IndexOfLocaleTableList(const id: String): Integer }
function IndexOfLocaleTableList(const id:AnsiString):Integer;stdcall;
begin

 Result:=N005DE0D0_Integer_Pointer_AnsiString(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,id);
end;

{ Script:  function IndexOfLocaleTableListByFile(const filename: String): Integer }
function IndexOfLocaleTableListByFile(const filename:AnsiString):Integer;stdcall;
begin

 Result:=N005DE124_Integer_Pointer_AnsiString(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,filename);
end;

{ Script:  function GetCurrentGameMapType: Integer }
function GetCurrentGameMapType():Integer;stdcall;
begin

 Result:=PField198_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure SetCurrentGameMapType(const val: Integer) }
procedure SetCurrentGameMapType(val:Integer);stdcall;
begin

 PField198_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=Byte(val);
end;

{ Script:  procedure SetFullScreenMode(const amode: integer); }
procedure SetFullScreenMode(amode:Integer);stdcall;
begin

 N0057B1C4_Void_Pointer_Integer(PField30_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,amode);
end;

{ Script:  function GetCurrentResolutionMode: Integer }
function GetCurrentResolutionMode():Integer;stdcall;
begin

 Result:=PFieldF8_Integer(PField30_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
end;

{ Script:  procedure CleanRecordManager }
procedure CleanRecordManager();stdcall;
begin

 N00735BF0_Void_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  procedure ClearRecordManager }
procedure ClearRecordManager();stdcall;
begin

 TDispatch4C_Void_NoArgs(PFieldFC_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke;
end;

{ Script: procedure EnvironmentLoadLensFlareFromFile(const afile: String) }
procedure EnvironmentLoadLensFlareFromFile(const afile:AnsiString);stdcall;
begin

 N0059EA68_Void_Pointer_AnsiString(N00710228_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),afile);
end;

{ Script: procedure EnvironmentSetSkyDomeMaterial(const amatname: String) }
procedure EnvironmentSetSkyDomeMaterial(const amatname:AnsiString);stdcall;
begin

 N004EF2C0_Void_Pointer_AnsiString(PFieldA0_Pointer(PFieldAC_Pointer(N00710228_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,amatname);
end;

{ Script: function  EnvironmentGetSkyDomeMaterial: String }
function EnvironmentGetSkyDomeMaterial():AnsiString;stdcall;
begin

 Result:=PField3C_AnsiString(PFieldA0_Pointer(PFieldAC_Pointer(N00710228_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{ Script: procedure EnvironmentSetFogDensity(avalue: Float) }
procedure EnvironmentSetFogDensity(avalue:Single);stdcall;
begin

 PFieldAC_Single(PFieldB4_Pointer(N00710228_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script:  function GetAIRegionNameByHandle(const reghnd: Integer): String }
function GetAIRegionNameByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PFieldC_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetAIRegionHandleByName(const name: String): Integer }
function GetAIRegionHandleByName(const name:AnsiString):Integer;stdcall;
begin

 Result:=N00768E04_Integer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
end;

{ Script:  function GetAIRegionHandleByIndex(const index: Integer): Integer }
function GetAIRegionHandleByIndex(index:Integer):Integer;stdcall;
begin

 Result:=N00768D30_Integer_Pointer_Integer(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);
end;

{ Script:  function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean }
function GetAIRegionEnabledByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField10_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean) }
procedure SetAIRegionEnabledByHandle(reghnd:Integer;enabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField10_Boolean(Obj)^.Value:=enabled;
end;

{ Script:  function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer }
function GetAIRegionCountOfGroupsByHandle(reghnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=N007680CC_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer }
function GetAIRegionCountOfGameObjectsByHandle(reghnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=N00767FF0_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function AIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: boolean): Integer }
function AIRegionDoScanObjectsExtByHandle(reghnd:Integer;clear:Boolean;notify:Boolean):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then begin N00768824_Void_Pointer_Boolean_Boolean(Obj,clear,notify);Result:=N00767FF0_Integer_Pointer(Obj); end else Result:=0;
end;

{ Script: procedure AIRegionDoClearObjectsByHandle(const reghnd: Integer) }
procedure AIRegionDoClearObjectsByHandle(reghnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then N00767FDC_Void_Pointer(Obj);
end;

{ Script:  function GetAIRegionNotifyStateNameByHandle(const reghnd: Integer): String }
function GetAIRegionNotifyStateNameByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField60_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Float) }
procedure SetAIRegionExtendsByHandle(reghnd:Integer;minx:Single;miny:Single;maxx:Single;maxy:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then begin N00767E64_Void_Pointer_Single(Obj,minx);N00767E84_Void_Pointer_Single(Obj,miny);N00767E24_Void_Pointer_Single(Obj,maxx);N00767E44_Void_Pointer_Single(Obj,maxy); end;
end;

{ Script: procedure DeleteAIRegionByIndex(const airegind: Integer) }
procedure DeleteAIRegionByIndex(airegind:Integer);stdcall;
begin

 N004260DC_Void_Pointer_Integer(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,airegind);
end;

{ Script: procedure AIRegionSaveToTextFile(const filename: String) }
procedure AIRegionSaveToTextFile(const filename:AnsiString);stdcall;
begin

 N00769188_Void_Pointer_AnsiString(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure AIRegionLoadFromTextFile(const filename: String) }
procedure AIRegionLoadFromTextFile(const filename:AnsiString);stdcall;
begin

 N007691D0_Void_Pointer_AnsiString(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
end;

{ Script: procedure AIRegionFromParserStruct(const parser: Integer) }
procedure AIRegionFromParserStruct(parser:Integer);stdcall;
begin

 N00769228_Void_Pointer_Integer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs),parser);
end;

{ Script: procedure AIRegionToParserStruct(const parser: Integer) }
procedure AIRegionToParserStruct(parser:Integer);stdcall;
begin

 N00769284_Void_Pointer_Integer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs),parser);
end;

{ Script:  function GetAIRegionStateMachineHandle(const reghnd: Integer): Integer }
function GetAIRegionStateMachineHandle(reghnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField40_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetAIRegionStateMachineHandleByName(const regname: String): Integer }
function GetAIRegionStateMachineHandleByName(const regname:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,regname);
 if Obj<>nil then Result:=PField40_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean }
function GetAIRegionScanObjectsByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField44_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean) }
procedure SetAIRegionScanObjectsByHandle(reghnd:Integer;scanobj:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField44_Boolean(Obj)^.Value:=scanobj;
end;

{ Script:  function GetAIRegionOnProgressByHandle(const reghnd: Integer): String }
function GetAIRegionOnProgressByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=N00766D6C_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure SetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: String) }
procedure SetAIRegionOnProgressByHandle(reghnd:Integer;const onprogress:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then N00766D80_Void_Pointer_AnsiString(Obj,onprogress);
end;

{ Script:  function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer }
function GetAIRegionIntervalByHandle(reghnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField48_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetAIRegionIntervalByHandle(const reghnd, interval: Integer) }
procedure SetAIRegionIntervalByHandle(reghnd:Integer;interval:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField48_Integer(Obj)^.Value:=interval;
end;

{ Script:  function GetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer }
function GetAIRegionScanPlayerByHandle(reghnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField50_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer) }
procedure SetAIRegionScanPlayerByHandle(reghnd:Integer;plhnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then N00766DC8_Void_Pointer_Pointer(Obj,N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
end;

{ Script:  function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer }
function GetAIRegionScanModeByHandle(reghnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField6D_Byte(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetAIRegionScanModeByHandle(const reghnd, scanmode: Integer) }
procedure SetAIRegionScanModeByHandle(reghnd:Integer;scanmode:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField6D_Byte(Obj)^.Value:=Byte(scanmode);
end;

{ Script:  function GetAIRegionOnIncludeByHandle(const reghnd: Integer): String }
function GetAIRegionOnIncludeByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField58_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: String) }
procedure SetAIRegionOnIncludeByHandle(reghnd:Integer;const oninclude:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then N00767DBC_Void_Pointer_AnsiString(Obj,oninclude);
end;

{ Script:  function GetAIRegionOnDecludeByHandle(const reghnd: Integer): String }
function GetAIRegionOnDecludeByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField5C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: String) }
procedure SetAIRegionOnDecludeByHandle(reghnd:Integer;const ondeclude:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then N00767DF0_Void_Pointer_AnsiString(Obj,ondeclude);
end;

{ Script:  function GetAIRegionOnNotifyByHandle(const reghnd: Integer): String }
function GetAIRegionOnNotifyByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField60_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: String) }
procedure SetAIRegionOnNotifyByHandle(reghnd:Integer;const onnotify:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField60_AnsiString(Obj)^.Value:=onnotify;
end;

{ Script:  function GetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean }
function GetAIRegionExecuteAsFuncByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField6C_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean) }
procedure SetAIRegionExecuteAsFuncByHandle(reghnd:Integer;execasfunc:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField6C_Boolean(Obj)^.Value:=execasfunc;
end;

{ Script:  function GetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean }
function GetAIRegionUseCollisionByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField6E_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean) }
procedure SetAIRegionUseCollisionByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField6E_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean }
function GetAIRegionUseScanPlayerByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField6F_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean) }
procedure SetAIRegionUseScanPlayerByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField6F_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean }
function GetAIRegionUseInitializedByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField70_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean) }
procedure SetAIRegionUseInitializedByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField70_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean }
function GetAIRegionUsePlayableObjByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField71_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean) }
procedure SetAIRegionUsePlayableObjByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField71_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean }
function GetAIRegionUseVisibleByHandle(reghnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then Result:=PField72_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean) }
procedure SetAIRegionUseVisibleByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if Obj<>nil then PField72_Boolean(Obj)^.Value:=val;
end;

{ Script: procedure TerrainBordersSmooth }
procedure TerrainBordersSmooth();stdcall;
begin

 begin N0077B6E4_Void_Pointer(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);N0077AA2C_Void_Pointer(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value); end;
end;

{ Script: procedure TerrainBordersNormalize }
procedure TerrainBordersNormalize();stdcall;
begin

 N007893C8_Void_Pointer(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script: procedure SetTerrainBordersEnabled(enabled: Boolean) }
procedure SetTerrainBordersEnabled(enabled:Boolean);stdcall;
begin

 N007790E4_Void_Pointer_Boolean(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,enabled);
end;

{ Script:  function GetTerrainBordersEnabled: Boolean }
function GetTerrainBordersEnabled():Boolean;stdcall;
begin

 Result:=PField15C_Boolean(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetCurrentHDRIndex(hdrindex: Integer) }
procedure SetCurrentHDRIndex(hdrindex:Integer);stdcall;
begin

 N005D61B0_Void_Pointer_Integer(PField68_Pointer(PField148_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,hdrindex);
end;

{ Script:  function GetCurrentHDRIndex: Integer }
function GetCurrentHDRIndex():Integer;stdcall;
begin

 Result:=PField8_Integer(PField68_Pointer(PField148_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{ Script: procedure SetCurrentPHDRIndex(phdrindex: Integer) }
procedure SetCurrentPHDRIndex(phdrindex:Integer);stdcall;
begin

 N005D61B0_Void_Pointer_Integer(PField68_Pointer(PField148_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,phdrindex);
end;

{ Script:  function GetCurrentPHDRIndex: Integer }
function GetCurrentPHDRIndex():Integer;stdcall;
begin

 Result:=PField8_Integer(PField68_Pointer(PField148_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{ Script:  function GetDOFEnable(): Boolean }
function GetDOFEnable():Boolean;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField160_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value else Result:=False;
end;

{ Script: procedure SetDOFEnable(const val: Boolean) }
procedure SetDOFEnable(val:Boolean);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PField160_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script:  function GetSSAOEnable(): Boolean }
function GetSSAOEnable():Boolean;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField161_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value else Result:=False;
end;

{ Script: procedure SetSSAOEnable(const val: Boolean) }
procedure SetSSAOEnable(val:Boolean);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PField161_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script:  function GetFXAAEnable(): Boolean }
function GetFXAAEnable():Boolean;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField162_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value else Result:=False;
end;

{ Script: procedure SetFXAAEnable(const val: Boolean) }
procedure SetFXAAEnable(val:Boolean);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PField162_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

end.
