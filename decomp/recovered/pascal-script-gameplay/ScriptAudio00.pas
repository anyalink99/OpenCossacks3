unit ScriptAudio00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetGameObjectListCount():Integer;stdcall;
function GetDecalMaterialNameByHandle(handle:Integer):AnsiString;stdcall;
procedure PrepareSpaceChildren();stdcall;
function GetWallCount():Integer;stdcall;
procedure LoadPatterns(binload:Boolean;objload:Boolean);stdcall;
procedure UnloadPatterns(binunload:Boolean;objunload:Boolean);stdcall;
function GetPatternMapValue(i:Integer;j:Integer):Boolean;stdcall;
function GetTerrainColorMode():Integer;stdcall;
procedure SetTerrainColorMode(mode:Integer);stdcall;
function FindUniqIdByGameObject(gohnd:Integer):Integer;stdcall;
function FindGameObjectByUniqId(id:Integer):Integer;stdcall;
function GetVisibilityCulling():Boolean;stdcall;
function GetObjectBasedVisibilityCulling():Boolean;stdcall;
procedure SetTerrainBordersVisible(val:Boolean);stdcall;
function GetTerrainBordersVisible():Boolean;stdcall;
function GetTerrainVisible():Boolean;stdcall;
procedure SetTerrainRayCastPrecison(val:Single);stdcall;
procedure SetCadencerSleepLength(v:Integer);stdcall;
procedure SetCadencerMode(v:Integer);stdcall;
procedure CadencerRestart();stdcall;
function ASAPCadencerCount():Integer;stdcall;
procedure UnlockUpdating();stdcall;
function FramesPerSecond():Single;stdcall;
function FramesPerSecondText(decimals:Integer):AnsiString;stdcall;
function GetDecalNameByHandle(dechnd:Integer):AnsiString;stdcall;
function GetDecalTexRollAngleByHandle(dechnd:Integer):Single;stdcall;
procedure SetDecalTexRollAngleByHandle(dechnd:Integer;texrollangle:Single);stdcall;
function GetDecalTexFlipVerticalByHandle(dechnd:Integer):Boolean;stdcall;
procedure SetDecalTexFlipVerticalByHandle(dechnd:Integer;texflipvertical:Boolean);stdcall;
function GetDecalParentHndByHandle(dechnd:Integer):Integer;stdcall;
procedure DoDecalPositionChangedByHandle(dechnd:Integer);stdcall;
procedure DoDecalSeasonChangedByHandle(dechnd:Integer);stdcall;
function DecalManagerGetDecalHandleByIndex(decindex:Integer):Integer;stdcall;
function DecalManagerGetDecalCount():Integer;stdcall;
procedure DecalManagerClear();stdcall;
procedure AddObjectToDestroyList(handle:Integer);stdcall;
procedure ApplicationProcessMessages();stdcall;
function FrameCount():Integer;stdcall;
procedure ResetPerformanceMonitor();stdcall;
function GetAppSaveDirectoryPath():AnsiString;stdcall;
function GetFogEnable():Boolean;stdcall;
procedure SetFogEnable(val:Boolean);stdcall;
procedure ResourceLODActorLibraryDestroyImposterHandles();stdcall;
function GetResourceLODActorLibraryCount():Integer;stdcall;
function GetResourceLODActorLibraryLibActorNameByIndex(index:Integer):AnsiString;stdcall;
function GetResourceLODActorLibraryLibActorHandleByIndex(index:Integer):Integer;stdcall;
procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle:Integer);stdcall;
procedure LibActorPrepareDistanceMaxByHandle(libactorhandle:Integer);stdcall;
procedure LibActorDestroyImposterHandlesByHandle(libactorhandle:Integer);stdcall;
procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle:Integer;var min:Single;var max:Single;var minim:Single;var maxim:Single);stdcall;
function GetLibActorDistanceMaxByHandle(libactorhandle:Integer):Single;stdcall;
procedure SetLibActorDistanceMaxByHandle(libactorhandle:Integer;distmax:Single);stdcall;
procedure LibActorShaderLODListClearByHandle(libactorhandle:Integer);stdcall;
function GetLibActorShaderLODListCountByHandle(libactorhandle:Integer):Integer;stdcall;
function GetLibActorLODActorCollectionCountByHandle(libactorhandle:Integer):Integer;stdcall;
function GetDecalVisibleByHandle(dechnd:Integer):Boolean;stdcall;
procedure SetDecalVisibleByHandle(dechnd:Integer;visible:Boolean);stdcall;
function GetUseZLib():Boolean;stdcall;
procedure SetUseZLib(val:Boolean);stdcall;
function GetFormatMap():Integer;stdcall;
procedure SetFormatMap(val:Integer);stdcall;
function IsTopologyExist():Boolean;stdcall;
function GetCountEditManagerPickedObjects():Integer;stdcall;
function GetCountGameManagerPickedObjects():Integer;stdcall;
procedure SetGameManagerSelectionRebuildGUICommands(rebuild:Boolean);stdcall;
function GetGameManagerSelectionRebuildGUICommands():Boolean;stdcall;
procedure DoGameManagerSelectionRebuildGUI();stdcall;
function GetPatternPlayerName():AnsiString;stdcall;
function GetFOWEnable():Boolean;stdcall;
procedure SetFOWEnable(val:Boolean);stdcall;
procedure SetFOWElevation(val:Single);stdcall;
procedure SetFOWLerpFactor(val:Single);stdcall;
function GetFOWTextured():Boolean;stdcall;
procedure SetFOWTextured(val:Boolean);stdcall;
procedure ClearFOWPlayers();stdcall;
procedure DelFOWObjects(hnd:Integer);stdcall;
procedure ClearFOWObjects();stdcall;
function GetFOWDefDov():Integer;stdcall;
procedure SetFOWDefDov(val:Integer);stdcall;
procedure SetFOWFillMaxNum(val:Integer);stdcall;
function GetFOWFillMaxNum():Integer;stdcall;
function GetFOWDateTime():Boolean;stdcall;
procedure SetFOWDateTime(val:Boolean);stdcall;
procedure FOWBuildFull();stdcall;
function GetResourceExtDDSBuffEnable():Boolean;stdcall;
procedure SetResourceExtDDSBuffEnable(val:Boolean);stdcall;
function GetResourceExtOSMFileEnable():Boolean;stdcall;
procedure SetResourceExtOSMFileEnable(val:Boolean);stdcall;
function GetAppParamExist():Boolean;stdcall;
procedure SetClipCursor(val:Boolean);stdcall;
function GetClipCursor():Boolean;stdcall;
procedure SetUseProgressPlayersThread(val:Boolean);stdcall;
function GetUseProgressPlayersThread():Boolean;stdcall;
procedure SetUseProgressControlThread(val:Boolean);stdcall;
function GetUseProgressControlThread():Boolean;stdcall;
procedure SetUseMultithreadedMode(val:Boolean);stdcall;
function GetUseMultithreadedMode():Boolean;stdcall;
procedure ReloadProjectNeeded();stdcall;
function GetSoundManagerListenerHandle():Integer;stdcall;
function SoundManagerRequestSource(const slibrary:AnsiString;const ssoundname:AnsiString):Boolean;stdcall;
implementation
{ Script:  function GetGameObjectListCount(): Integer }
function GetGameObjectListCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PField64_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetDecalMaterialNameByHandle(const handle: Integer): String }
function GetDecalMaterialNameByHandle(handle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,handle);
 if Obj<>nil then Result:=PField13C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure PrepareSpaceChildren }
procedure PrepareSpaceChildren();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N00828254_Void_Pointer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GetWallCount: Integer }
function GetWallCount():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PFieldC_Integer(PField7C_Pointer(PField168_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
end;

{ Script: procedure LoadPatterns(const binload, objload: Boolean) }
procedure LoadPatterns(binload:Boolean;objload:Boolean);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0075D81C_Void_Pointer_Boolean_Boolean(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,binload,objload);
end;

{ Script: procedure UnloadPatterns(const binunload, objunload: Boolean) }
procedure UnloadPatterns(binunload:Boolean;objunload:Boolean);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0075DBC4_Void_Pointer_Boolean_Boolean(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,binunload,objunload);
end;

{ Script:  function GetPatternMapValue(const i, j: Integer): Boolean }
function GetPatternMapValue(i:Integer;j:Integer):Boolean;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N00764DD4_Boolean_Pointer_Integer_Integer(PField8_Pointer(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,i,j) else Result:=False;
end;

{ Script:  function GetTerrainColorMode: Integer }
function GetTerrainColorMode():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField150_Byte(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetTerrainColorMode(const mode: Integer) }
procedure SetTerrainColorMode(mode:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N00818690_Void_Pointer_Byte(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,Byte(mode));
end;

{ Script:  function FindUniqIdByGameObject(const gohnd: Integer): Integer }
function FindUniqIdByGameObject(gohnd:Integer):Integer;stdcall;
begin

 Result:=N0078FA0C_Integer_Pointer_Integer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,gohnd);
end;

{ Script:  function FindGameObjectByUniqId(const id: Integer): Integer }
function FindGameObjectByUniqId(id:Integer):Integer;stdcall;
begin

 Result:=N0078FA24_Integer_Pointer_Integer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,id);
end;

{ Script:  function GetVisibilityCulling: Boolean }
function GetVisibilityCulling():Boolean;stdcall;
begin

 Result:=(PField149_Byte(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value=1);
end;

{ Script:  function GetObjectBasedVisibilityCulling: Boolean }
function GetObjectBasedVisibilityCulling():Boolean;stdcall;
begin

 Result:=(PField149_Byte(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value=2);
end;

{ Script: procedure SetTerrainBordersVisible(const val: Boolean) }
procedure SetTerrainBordersVisible(val:Boolean);stdcall;
begin

 TDispatch38_Void_Boolean(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value).Invoke(val);
end;

{ Script:  function GetTerrainBordersVisible: Boolean }
function GetTerrainBordersVisible():Boolean;stdcall;
begin

 Result:=PField64_Boolean(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script:  function GetTerrainVisible: Boolean }
function GetTerrainVisible():Boolean;stdcall;
begin

 Result:=PField64_Boolean(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetTerrainRayCastPrecison(const val: Float) }
procedure SetTerrainRayCastPrecison(val:Single);stdcall;
begin

 PFieldEC_Single(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script: procedure SetCadencerSleepLength(v: Integer) }
procedure SetCadencerSleepLength(v:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PField44_Integer(PField70_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=v;
end;

{ Script: procedure SetCadencerMode(v: Integer) }
procedure SetCadencerMode(v:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0050AE20_Void_Pointer_Byte(PField70_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(v));
end;

{ Script: procedure CadencerRestart }
procedure CadencerRestart();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0050B72C_Void_Pointer(PField70_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function ASAPCadencerCount: Integer }
function ASAPCadencerCount():Integer;stdcall;
begin
 Result:=N0050A70C_Integer_NoArgs;
end;

{ Script: procedure UnlockUpdating }
procedure UnlockUpdating();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0071749C_Void_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function FramesPerSecond: Float }
function FramesPerSecond():Single;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N0057D10C_Single_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) else Result:=0.0;
end;

{ Script:  function FramesPerSecondText(decimals: Integer): String }
function FramesPerSecondText(decimals:Integer):AnsiString;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N0057D15C_AnsiString_Pointer_Integer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,decimals) else Result:='';
end;

{ Script:  function GetDecalNameByHandle(dechnd: Integer): String }
function GetDecalNameByHandle(dechnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then Result:=PFieldA8_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetDecalTexRollAngleByHandle(dechnd: Integer): Float }
function GetDecalTexRollAngleByHandle(dechnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then Result:=N0080A2D4_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float) }
procedure SetDecalTexRollAngleByHandle(dechnd:Integer;texrollangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then N0080A294_Void_Pointer_Single(Obj,texrollangle);
end;

{ Script:  function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean }
function GetDecalTexFlipVerticalByHandle(dechnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then Result:=PField114_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean) }
procedure SetDecalTexFlipVerticalByHandle(dechnd:Integer;texflipvertical:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then PField114_Boolean(Obj)^.Value:=texflipvertical;
end;

{ Script:  function GetDecalParentHndByHandle(dechnd: Integer): Integer }
function GetDecalParentHndByHandle(dechnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then Result:=PFieldC_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure DoDecalPositionChangedByHandle(dechnd: Integer) }
procedure DoDecalPositionChangedByHandle(dechnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then TDispatchA4_Void_Pointer(Obj).Invoke(PField44_Pointer(Obj)^.Value);
end;

{ Script: procedure DoDecalSeasonChangedByHandle(dechnd: Integer) }
procedure DoDecalSeasonChangedByHandle(dechnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then N0080B0CC_Void_Pointer(Obj);
end;

{ Script:  function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer }
function DecalManagerGetDecalHandleByIndex(decindex:Integer):Integer;stdcall;
begin

 Result:=N0080C858_Integer_Pointer_Integer(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),decindex);
end;

{ Script:  function DecalManagerGetDecalCount: Integer }
function DecalManagerGetDecalCount():Integer;stdcall;
begin

 Result:=N0080CA14_Integer_Pointer(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure DecalManagerClear }
procedure DecalManagerClear();stdcall;
begin

 N0080C5C4_Void_Pointer(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure AddObjectToDestroyList(handle: Integer) }
procedure AddObjectToDestroyList(handle:Integer);stdcall;
begin

 N00828728_Void_Pointer_Integer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),handle);
end;

{ Script: procedure ApplicationProcessMessages }
procedure ApplicationProcessMessages();stdcall;
begin

 N00718044_Void_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value);
end;

{ Script:  function FrameCount: Integer }
function FrameCount():Integer;stdcall;
begin

 Result:=N0057D080_Integer_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script: procedure ResetPerformanceMonitor }
procedure ResetPerformanceMonitor();stdcall;
begin

 N0057D1B8_Void_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetAppSaveDirectoryPath: String }
function GetAppSaveDirectoryPath():AnsiString;stdcall;
begin
 Result:=N00891EE0_AnsiString_NoArgs;
end;

{ Script:  function GetFogEnable: Boolean }
function GetFogEnable():Boolean;stdcall;
begin

 Result:=PField111_Boolean(N0057C968_Pointer_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure SetFogEnable(const val: Boolean) }
procedure SetFogEnable(val:Boolean);stdcall;
begin

 N004D286C_Void_Pointer_Boolean(N0057C968_Pointer_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),val);
end;

{ Script: procedure ResourceLODActorLibraryDestroyImposterHandles }
procedure ResourceLODActorLibraryDestroyImposterHandles();stdcall;
begin

 N005682EC_Void_Pointer(PFieldA0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function GetResourceLODActorLibraryCount: Integer }
function GetResourceLODActorLibraryCount():Integer;stdcall;
begin

 Result:=N00425DDC_Integer_Pointer(PFieldA0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String }
function GetResourceLODActorLibraryLibActorNameByIndex(index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00567E34_Pointer_Pointer_Integer(PFieldA0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
 if Obj<>nil then Result:=N00567B8C_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script:  function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer }
function GetResourceLODActorLibraryLibActorHandleByIndex(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00567E34_Pointer_Pointer_Integer(PFieldA0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
 if Obj<>nil then Result:=PFieldC_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer) }
procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then N00567064_Void_Pointer(Obj);
end;

{ Script: procedure LibActorPrepareDistanceMaxByHandle(libactorhandle: Integer) }
procedure LibActorPrepareDistanceMaxByHandle(libactorhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then N00567430_Void_Pointer(Obj);
end;

{ Script: procedure LibActorDestroyImposterHandlesByHandle(libactorhandle: Integer) }
procedure LibActorDestroyImposterHandlesByHandle(libactorhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then N005673D0_Void_Pointer(Obj);
end;

{ Script: procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Float) }
procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle:Integer;var min:Single;var max:Single;var minim:Single;var maxim:Single);stdcall;
var Obj:PBorrowed006B5094;
begin
 Obj:=PBorrowed006B5094(N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle));
 if Obj<>nil then N00546C34_Void_Pointer(Obj^.At1AC);
end;

{ Script:  function GetLibActorDistanceMaxByHandle(libactorhandle: Integer): Float }
function GetLibActorDistanceMaxByHandle(libactorhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then Result:=PField168_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure SetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Float) }
procedure SetLibActorDistanceMaxByHandle(libactorhandle:Integer;distmax:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then N00565834_Void_Pointer_Single(Obj,distmax);
end;

{ Script: procedure LibActorShaderLODListClearByHandle(libactorhandle: Integer) }
procedure LibActorShaderLODListClearByHandle(libactorhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then N00546B10_Void_Pointer(PField1AC_Pointer(Obj)^.Value);
end;

{ Script:  function GetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer }
function GetLibActorShaderLODListCountByHandle(libactorhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then Result:=N00546B4C_Integer_Pointer(PField1AC_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer }
function GetLibActorLODActorCollectionCountByHandle(libactorhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if Obj<>nil then Result:=N0056554C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetDecalVisibleByHandle(dechnd: Integer): Boolean }
function GetDecalVisibleByHandle(dechnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then Result:=PField64_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean) }
procedure SetDecalVisibleByHandle(dechnd:Integer;visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd);
 if Obj<>nil then TDispatch38_Void_Boolean(Obj).Invoke(visible);
end;

{ Script:  function GetUseZLib: Boolean }
function GetUseZLib():Boolean;stdcall;
begin

 Result:=PField1B8_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure SetUseZLib(val: Boolean) }
procedure SetUseZLib(val:Boolean);stdcall;
begin

 PField1B8_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=val;
end;

{ Script:  function GetFormatMap: Integer }
function GetFormatMap():Integer;stdcall;
begin

 Result:=PField1BC_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure SetFormatMap(val: Integer) }
procedure SetFormatMap(val:Integer);stdcall;
begin

 PField1BC_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=val;
end;

{ Script:  function IsTopologyExist: Boolean }
function IsTopologyExist():Boolean;stdcall;
begin

 Result:=(PField60_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value<>0);
end;

{ Script:  function GetCountEditManagerPickedObjects(): Integer }
function GetCountEditManagerPickedObjects():Integer;stdcall;
begin

 Result:=N0075E0F4_Integer_Pointer(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function GetCountGameManagerPickedObjects(): Integer }
function GetCountGameManagerPickedObjects():Integer;stdcall;
begin

 Result:=N0075E0F4_Integer_Pointer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean) }
procedure SetGameManagerSelectionRebuildGUICommands(rebuild:Boolean);stdcall;
begin

 PField190_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=rebuild;
end;

{ Script:  function GetGameManagerSelectionRebuildGUICommands(): Boolean }
function GetGameManagerSelectionRebuildGUICommands():Boolean;stdcall;
begin

 Result:=PField190_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure DoGameManagerSelectionRebuildGUI() }
procedure DoGameManagerSelectionRebuildGUI();stdcall;
begin

 N00741C90_Void_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetPatternPlayerName: String }
function GetPatternPlayerName():AnsiString;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField48_AnsiString(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value else Result:='';
end;

{ Script:  function GetFOWEnable: Boolean }
function GetFOWEnable():Boolean;stdcall;
begin

 Result:=N005DB29C_Boolean_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure SetFOWEnable(val: Boolean) }
procedure SetFOWEnable(val:Boolean);stdcall;
begin

 N005DB2A8_Void_Pointer_Boolean(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),val);
end;

{ Script: procedure SetFOWElevation(val: Float) }
procedure SetFOWElevation(val:Single);stdcall;
begin

 PFieldAC_Single(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script: procedure SetFOWLerpFactor(val: Float) }
procedure SetFOWLerpFactor(val:Single);stdcall;
begin

 PFieldA8_Single(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script:  function GetFOWTextured: Boolean }
function GetFOWTextured():Boolean;stdcall;
begin

 Result:=PFieldB0_Boolean(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetFOWTextured(val: Boolean) }
procedure SetFOWTextured(val:Boolean);stdcall;
begin

 PFieldB0_Boolean(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script: procedure ClearFOWPlayers }
procedure ClearFOWPlayers();stdcall;
begin

 TDispatch48_Void_NoArgs(PField40_Pointer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value).Invoke;
end;

{ Script: procedure DelFOWObjects(hnd: Integer) }
procedure DelFOWObjects(hnd:Integer);stdcall;
begin

 N0089E038_Void_Pointer_Integer(PField44_Pointer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value,hnd);
end;

{ Script: procedure ClearFOWObjects }
procedure ClearFOWObjects();stdcall;
begin

 TDispatch48_Void_NoArgs(PField44_Pointer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value).Invoke;
end;

{ Script:  function GetFOWDefDov: Integer }
function GetFOWDefDov():Integer;stdcall;
begin

 Result:=PField4C_Integer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{ Script: procedure SetFOWDefDov(val: Integer) }
procedure SetFOWDefDov(val:Integer);stdcall;
begin

 PField4C_Integer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=val;
end;

{ Script: procedure SetFOWFillMaxNum(val: Integer) }
procedure SetFOWFillMaxNum(val:Integer);stdcall;
begin

 PField60_Integer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=val;
end;

{ Script:  function GetFOWFillMaxNum: Integer }
function GetFOWFillMaxNum():Integer;stdcall;
begin

 Result:=PField60_Integer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{ Script:  function GetFOWDateTime: Boolean }
function GetFOWDateTime():Boolean;stdcall;
begin

 Result:=PField110_Boolean(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetFOWDateTime(val: Boolean) }
procedure SetFOWDateTime(val:Boolean);stdcall;
begin

 PField110_Boolean(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script: procedure FOWBuildFull }
procedure FOWBuildFull();stdcall;
begin

 N00763070_Void_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script:  function GetResourceExtDDSBuffEnable: Boolean }
function GetResourceExtDDSBuffEnable():Boolean;stdcall;
begin
 Result:=N0088D8F8_Boolean_NoArgs;
end;

{ Script: procedure SetResourceExtDDSBuffEnable(const val: Boolean) }
procedure SetResourceExtDDSBuffEnable(val:Boolean);stdcall;
begin
 N0088D900_Void_Boolean(val);
end;

{ Script:  function GetResourceExtOSMFileEnable: Boolean }
function GetResourceExtOSMFileEnable():Boolean;stdcall;
begin
 Result:=N00553A60_Boolean_NoArgs;
end;

{ Script: procedure SetResourceExtOSMFileEnable(const val: Boolean) }
procedure SetResourceExtOSMFileEnable(val:Boolean);stdcall;
begin
 N00553A68_Void_Boolean(val);
end;

{ Script:  function GetAppParamExist: Boolean }
function GetAppParamExist():Boolean;stdcall;
begin
 Result:=N0089B514_Boolean_NoArgs;
end;

{ Script: procedure SetClipCursor(const val: boolean) }
procedure SetClipCursor(val:Boolean);stdcall;
begin

 PReceiver4C_M00717A64_Void_Pointer_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(val);
end;

{ Script:  function GetClipCursor: boolean }
function GetClipCursor():Boolean;stdcall;
begin

 Result:=PField1D0_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure SetUseProgressPlayersThread(const val: boolean) }
procedure SetUseProgressPlayersThread(val:Boolean);stdcall;
begin

 PReceiver4C_M00717ABC_Void_Pointer_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(val);
end;

{ Script:  function GetUseProgressPlayersThread: boolean }
function GetUseProgressPlayersThread():Boolean;stdcall;
begin

 Result:=PField1D2_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure SetUseProgressControlThread(const val: boolean) }
procedure SetUseProgressControlThread(val:Boolean);stdcall;
begin

 PReceiver4C_M00717AE8_Void_Pointer_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(val);
end;

{ Script:  function GetUseProgressControlThread: boolean }
function GetUseProgressControlThread():Boolean;stdcall;
begin

 Result:=PField1D3_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure SetUseMultithreadedMode(const val: boolean) }
procedure SetUseMultithreadedMode(val:Boolean);stdcall;
begin

 PReceiver4C_M00717AB0_Void_Pointer_Boolean(N00705944_Pointer_NoArgs)^.Value.Invoke(val);
end;

{ Script:  function GetUseMultithreadedMode: boolean }
function GetUseMultithreadedMode():Boolean;stdcall;
begin

 Result:=PField1D1_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure ReloadProjectNeeded() }
procedure ReloadProjectNeeded();stdcall;
begin

 PField164_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=True;
end;

{ Script:  function GetSoundManagerListenerHandle : Integer }
function GetSoundManagerListenerHandle():Integer;stdcall;
begin

 Result:=N00835268_Integer_Pointer(PField88_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean }
function SoundManagerRequestSource(const slibrary:AnsiString;const ssoundname:AnsiString):Boolean;stdcall;
var Obj:PBorrowed006BCBC0;Target1:Pointer;
begin
 Result:=False;Obj:=PBorrowed006BCBC0(N00862030_Pointer_Pointer_AnsiString(PField78_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,slibrary));
 if Obj<>nil then begin Target1:=N00514D0C_Pointer_Pointer_AnsiString(PField30_Pointer(Obj^.AtC)^.Value,ssoundname);if Target1<>nil then begin PField45_Boolean(Target1)^.Value:=True; end; end;
end;

end.
