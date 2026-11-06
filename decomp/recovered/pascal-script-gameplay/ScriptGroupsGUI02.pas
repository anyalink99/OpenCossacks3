unit ScriptGroupsGUI02;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset:Single);stdcall;
procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep:Single);stdcall;
procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength:Single);stdcall;
procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength:Single);stdcall;
procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled:Boolean);stdcall;
function GetGUIComboBoxCurrent():Integer;stdcall;
procedure SetGUIPlayerByHandle(plhandle:Integer);stdcall;
procedure NeedRestartGUI();stdcall;
procedure GUIAddPlayerDataViewerZone(cplhandle:Integer);stdcall;
procedure GUIDeletePlayerDataViewerZone(cplhandle:Integer);stdcall;
function GUIGetPlayerDataViewerZoneExist(cplhandle:Integer):Boolean;stdcall;
procedure GUIClearPlayerDataViewerZones();stdcall;
procedure GUIBuildRestrictPlayerDataViewerZones();stdcall;
function GUIAddDataViewerZone():Integer;stdcall;
procedure GUIDeleteDataViewerZone(cindex:Integer);stdcall;
function GUIGetDataViewerZoneCount():Integer;stdcall;
procedure GUIClearDataViewerZones();stdcall;
procedure GUIDataViewerZonePointListClear(cindex:Integer);stdcall;
procedure GUIDataViewerZonePointListAdd(cindex:Integer;x:Single;y:Single;z:Single);stdcall;
function GetGUIEventStateOnCreateGUI():AnsiString;stdcall;
function GetGUIEventStateOnDestroyGUI():AnsiString;stdcall;
function GetGUIEventStateOnUpdateGUI():AnsiString;stdcall;
function GetGUIEventStateOnPressGUI():AnsiString;stdcall;
function GetGUIEventStateOnUnPressGUI():AnsiString;stdcall;
function GetGUIEventStateOnClickGUI():AnsiString;stdcall;
function GetGUIEventStateOnMouseEnterGUI():AnsiString;stdcall;
function GetGUIEventStateOnMouseLeaveGUI():AnsiString;stdcall;
function GetGUIEventStateOnMouseMove():AnsiString;stdcall;
function GetGUIEventStateOnMouseDown():AnsiString;stdcall;
function GetGUIEventStateOnMouseUp():AnsiString;stdcall;
function GetGUIEventStateOnHintGUI():AnsiString;stdcall;
function GetGUIEventStateOnProcessSelection():AnsiString;stdcall;
function GetGUIEventStateOnBeginSelection():AnsiString;stdcall;
function GetGUIEventStateOnEndSelection():AnsiString;stdcall;
function GetGUIEventStateOnCmdExecute():AnsiString;stdcall;
function GetGUIEventStateOnBeforeCmdExecute():AnsiString;stdcall;
function GetGUIEventStateOnProgressGUI():AnsiString;stdcall;
function GetGUIEventStateOnPressMiniMap():AnsiString;stdcall;
function GetGUIEventStateOnResizeGUI():AnsiString;stdcall;
function GetGUIEventStateOnKeyDown():AnsiString;stdcall;
function GetGUIEventStateOnChange():AnsiString;stdcall;
function GetGUIEventStateOnLanChange():AnsiString;stdcall;
function GetGUIEventStateOnGUIHookEvent():AnsiString;stdcall;
function GetGUIEventStateOnBeforeLoadMap():AnsiString;stdcall;
function GetGUIEventStateOnAfterLoadMap():AnsiString;stdcall;
function GetGUIEventStateOnAfterFullLoadMap():AnsiString;stdcall;
function GetGUIEventStateOnBeforeSaveMap():AnsiString;stdcall;
function GetGUIEventStateOnAfterSaveMap():AnsiString;stdcall;
procedure SetGUIEventStateOnCreateGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnDestroyGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnUpdateGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnPressGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnUnPressGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnClickGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnMouseEnterGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnMouseLeaveGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnMouseMove(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnMouseDown(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnMouseUp(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnHintGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnProcessSelection(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnBeginSelection(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnEndSelection(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnCmdExecute(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnBeforeCmdExecute(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnProgressGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnPressMiniMap(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnResizeGUI(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnKeyDown(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnChange(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnLanChange(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnGUIHookEvent(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnBeforeLoadMap(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnAfterLoadMap(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnAfterFullLoadMap(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnBeforeSaveMap(const aname:AnsiString);stdcall;
procedure SetGUIEventStateOnAfterSaveMap(const aname:AnsiString);stdcall;
procedure SetGUIKeyRepeatDelay(val:Single);stdcall;
procedure SetGUIKeyDoubleDelay(val:Single);stdcall;
procedure SetGUIHintWaitDelay(val:Single);stdcall;
function GetGUIProgressInterval():Integer;stdcall;
procedure SetGUIProgressInterval(val:Integer);stdcall;
procedure GUILoadTextures();stdcall;
procedure GUIUnloadTextures();stdcall;
procedure GUIReloadTextures();stdcall;
procedure GUIInvokeMouseMove();stdcall;
procedure GUIRemoveDelayState(const state:AnsiString);stdcall;
procedure GUIClearDelayStates();stdcall;
function GUICountDelayStates():Integer;stdcall;
function GUIFindDelayState(const state:AnsiString):Integer;stdcall;
procedure GUIEvaluateDelayStates();stdcall;
function GUITestElementUnderMouse():Integer;stdcall;
function GUIUpdateElementUnderMouse():Integer;stdcall;
function GetFormatFontFamilyCount(const fontname:AnsiString):Integer;stdcall;
function GetFormatFontFamilyNameByIndex(const fontname:AnsiString;idx:Integer):AnsiString;stdcall;
function GetFormatFontFamilyStyleByIndex(const fontname:AnsiString;idx:Integer):AnsiString;stdcall;
function GetFormatFontFamilyNameByStyle(const fontname:AnsiString;const style:AnsiString):AnsiString;stdcall;
function GetFormatSyntaxTagStyle():AnsiString;stdcall;
procedure SetFormatSyntaxTagStyle(const val:AnsiString);stdcall;
function GetFormatSyntaxTagColor():AnsiString;stdcall;
procedure SetFormatSyntaxTagColor(const val:AnsiString);stdcall;
function GetFormatSyntaxTagRefOpen():AnsiString;stdcall;
procedure SetFormatSyntaxTagRefOpen(const val:AnsiString);stdcall;
function GetFormatSyntaxTagRefClose():AnsiString;stdcall;
procedure SetFormatSyntaxTagRefClose(const val:AnsiString);stdcall;
function GetFormatSyntaxArgAttention():AnsiString;stdcall;
procedure SetFormatSyntaxArgAttention(const val:AnsiString);stdcall;
function GetFormatSyntaxArgInfo():AnsiString;stdcall;
procedure SetFormatSyntaxArgInfo(const val:AnsiString);stdcall;
function GetFormatSyntaxArgExtraInfo():AnsiString;stdcall;
procedure SetFormatSyntaxArgExtraInfo(const val:AnsiString);stdcall;
function GetFormatSyntaxArgWarning():AnsiString;stdcall;
procedure SetFormatSyntaxArgWarning(const val:AnsiString);stdcall;
function GetFormatSyntaxArgDefault():AnsiString;stdcall;
procedure SetFormatSyntaxArgDefault(const val:AnsiString);stdcall;
function GetFormatSyntaxArgIgnore():AnsiString;stdcall;
procedure SetFormatSyntaxArgIgnore(const val:AnsiString);stdcall;
function GetFormatSyntaxArgRestore():AnsiString;stdcall;
procedure SetFormatSyntaxArgRestore(const val:AnsiString);stdcall;
function FormatPosToTextPos(const val:AnsiString;pos:Integer):Integer;stdcall;
function FormatRefCount(const val:AnsiString):Integer;stdcall;
function FormatRefData(const val:AnsiString;refind:Integer;var refpos:Integer;var refarg:AnsiString;var refval:AnsiString):Boolean;stdcall;
function FormatTagData(const val:AnsiString;tagind:Integer;var tag:AnsiString;var tagpos:Integer;var taglen:Integer;var tagarg:AnsiString):Boolean;stdcall;
function FormatTagCountData(const val:AnsiString;var color:Integer;var style:Integer;var refer:Integer;var justtext:AnsiString):Integer;stdcall;
function FormatStyleTagCount(const val:AnsiString):Integer;stdcall;
function FormatColorTagCount(const val:AnsiString):Integer;stdcall;
procedure GUIElementAddDelayTimeFree(index:Integer;time:Single);stdcall;
procedure GUIElementRemoveDelayTimeFree(index:Integer);stdcall;
function GUIEventToParent(index:Integer):Boolean;stdcall;
function GUIEventToInherited(index:Integer):Boolean;stdcall;
procedure GUIEventAccepted(index:Integer);stdcall;
function GUIIsEventAccepted(index:Integer):Boolean;stdcall;
function GUIEventSender():Integer;stdcall;
procedure GUIDelayTimeExecDelete(ind:Integer;evaluate:Boolean);stdcall;
procedure GUIDelayTimeExecClear(evaluate:Boolean);stdcall;
function GUIDelayTimeExecCount():Integer;stdcall;
function GUIDelayTimeExecFind(const state:AnsiString):Integer;stdcall;
procedure GUIDelayTimeExecEvaluate(ind:Integer);stdcall;
function GUIDelayTimeExecNextIndex():Integer;stdcall;
function GetGUIEventStateOnMouseWheel():AnsiString;stdcall;
procedure SetGUIEventStateOnMouseWheel(const state:AnsiString);stdcall;
function GetGUIEventMouseWheelDelta():Integer;stdcall;
function GetGUIFontCollectionFileName():AnsiString;stdcall;
procedure SetGUIFontCollectionFileName(const val:AnsiString);stdcall;
procedure GUIShowCursor(show:Boolean);stdcall;
procedure GUISetCursorPos(screenx:Integer;screeny:Integer);stdcall;
function GUIGetScreenWidth():Integer;stdcall;
function GUIGetScreenHeight():Integer;stdcall;
procedure GUIMiniMapExcludePlayersClear();stdcall;
procedure GUIMiniMapIncludePlayersClear();stdcall;
function GetGUIMiniMapLayer():Integer;stdcall;
procedure SetGUIMiniMapLayer(i:Integer);stdcall;
function GetGUIProgressControlThread():Boolean;stdcall;
procedure SetGUIProgressControlThread(v:Boolean);stdcall;
procedure SetGUIProgressControlPriority(v:Integer);stdcall;
implementation
{ Script: procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float) }
procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset:Single);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField44_Single(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=aoffset;
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float) }
procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep:Single);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField54_Single(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=aanglestep;
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float) }
procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength:Single);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField48_Single(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=atouchlength;
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float) }
procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength:Single);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField4C_Single(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=atouchemptylength;
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean) }
procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled:Boolean);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField50_Boolean(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=atouchenabled;
end;

{ Script:  function GetGUIComboBoxCurrent: Integer }
function GetGUIComboBoxCurrent():Integer;stdcall;
begin
 Result:=N005F486C_Integer_NoArgs;
end;

{ Script: procedure SetGUIPlayerByHandle(plhandle: Integer) }
procedure SetGUIPlayerByHandle(plhandle:Integer);stdcall;
begin

 N00740878_Void_Pointer_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,plhandle);
end;

{ Script: procedure NeedRestartGUI }
procedure NeedRestartGUI();stdcall;
begin

 N0076C710_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure GUIAddPlayerDataViewerZone(cplhandle: Integer) }
procedure GUIAddPlayerDataViewerZone(cplhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,cplhandle);
 if Obj<>nil then N005D909C_Void_Pointer_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj);
end;

{ Script: procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer) }
procedure GUIDeletePlayerDataViewerZone(cplhandle:Integer);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,cplhandle);
 if Obj<>nil then begin Target1:=N005D8FD8_Pointer_Pointer_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj);if Target1<>nil then begin N00404574_Void_Pointer(N005D8FD8_Pointer_Pointer_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj)); end; end;
end;

{ Script:  function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean }
function GUIGetPlayerDataViewerZoneExist(cplhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,cplhandle);
 if Obj<>nil then Result:=(N005D8FD8_Pointer_Pointer_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj)<>nil) else Result:=False;
end;

{ Script: procedure GUIClearPlayerDataViewerZones }
procedure GUIClearPlayerDataViewerZones();stdcall;
begin

 N00425D38_Void_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUIBuildRestrictPlayerDataViewerZones }
procedure GUIBuildRestrictPlayerDataViewerZones();stdcall;
begin

 N005D957C_Void_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script:  function GUIAddDataViewerZone: Integer }
function GUIAddDataViewerZone():Integer;stdcall;
begin

 Result:=N00425A7C_Integer_Pointer(N005D90BC_Pointer_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value));
end;

{ Script: procedure GUIDeleteDataViewerZone(cindex: Integer) }
procedure GUIDeleteDataViewerZone(cindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N005D9008_Pointer_Pointer_Integer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,cindex);
 if Obj<>nil then N00404574_Void_Pointer(Obj);
end;

{ Script:  function GUIGetDataViewerZoneCount: Integer }
function GUIGetDataViewerZoneCount():Integer;stdcall;
begin

 Result:=N00425DDC_Integer_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUIClearDataViewerZones }
procedure GUIClearDataViewerZones();stdcall;
begin

 N00425D38_Void_Pointer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUIDataViewerZonePointListClear(cindex: Integer) }
procedure GUIDataViewerZonePointListClear(cindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N005D9008_Pointer_Pointer_Integer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,cindex);
 if Obj<>nil then N004A96C4_Void_Pointer(PField30_Pointer(Obj)^.Value);
end;

{ Script: procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float) }
procedure GUIDataViewerZonePointListAdd(cindex:Integer;x:Single;y:Single;z:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N005D9008_Pointer_Pointer_Integer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,cindex);
 if Obj<>nil then PReceiver30_M004A9D04_Void_Pointer_Single_Single_Single(Obj)^.Value.Invoke(x,y,z);
end;

{ Script:  function GetGUIEventStateOnCreateGUI: String }
function GetGUIEventStateOnCreateGUI():AnsiString;stdcall;
begin

 Result:=PField2C4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnDestroyGUI: String }
function GetGUIEventStateOnDestroyGUI():AnsiString;stdcall;
begin

 Result:=PField2C8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnUpdateGUI: String }
function GetGUIEventStateOnUpdateGUI():AnsiString;stdcall;
begin

 Result:=PField2CC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnPressGUI: String }
function GetGUIEventStateOnPressGUI():AnsiString;stdcall;
begin

 Result:=PField2D0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnUnPressGUI: String }
function GetGUIEventStateOnUnPressGUI():AnsiString;stdcall;
begin

 Result:=PField2D4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnClickGUI: String }
function GetGUIEventStateOnClickGUI():AnsiString;stdcall;
begin

 Result:=PField2D8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnMouseEnterGUI: String }
function GetGUIEventStateOnMouseEnterGUI():AnsiString;stdcall;
begin

 Result:=PField2E8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnMouseLeaveGUI: String }
function GetGUIEventStateOnMouseLeaveGUI():AnsiString;stdcall;
begin

 Result:=PField2EC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnMouseMove: String }
function GetGUIEventStateOnMouseMove():AnsiString;stdcall;
begin

 Result:=PField2F0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnMouseDown: String }
function GetGUIEventStateOnMouseDown():AnsiString;stdcall;
begin

 Result:=PField2F4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnMouseUp: String }
function GetGUIEventStateOnMouseUp():AnsiString;stdcall;
begin

 Result:=PField2F8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnHintGUI: String }
function GetGUIEventStateOnHintGUI():AnsiString;stdcall;
begin

 Result:=PField2FC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnProcessSelection: String }
function GetGUIEventStateOnProcessSelection():AnsiString;stdcall;
begin

 Result:=PField304_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnBeginSelection: String }
function GetGUIEventStateOnBeginSelection():AnsiString;stdcall;
begin

 Result:=PField308_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnEndSelection: String }
function GetGUIEventStateOnEndSelection():AnsiString;stdcall;
begin

 Result:=PField30C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnCmdExecute: String }
function GetGUIEventStateOnCmdExecute():AnsiString;stdcall;
begin

 Result:=PField318_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnBeforeCmdExecute: String }
function GetGUIEventStateOnBeforeCmdExecute():AnsiString;stdcall;
begin

 Result:=PField31C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnProgressGUI: String }
function GetGUIEventStateOnProgressGUI():AnsiString;stdcall;
begin

 Result:=PField2DC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnPressMiniMap: String }
function GetGUIEventStateOnPressMiniMap():AnsiString;stdcall;
begin

 Result:=PField2E0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnResizeGUI: String }
function GetGUIEventStateOnResizeGUI():AnsiString;stdcall;
begin

 Result:=PField2E4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnKeyDown: String }
function GetGUIEventStateOnKeyDown():AnsiString;stdcall;
begin

 Result:=PField324_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnChange: String }
function GetGUIEventStateOnChange():AnsiString;stdcall;
begin

 Result:=PField328_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnLanChange: String }
function GetGUIEventStateOnLanChange():AnsiString;stdcall;
begin

 Result:=PField32C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnGUIHookEvent: String }
function GetGUIEventStateOnGUIHookEvent():AnsiString;stdcall;
begin

 Result:=PField330_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnBeforeLoadMap: String }
function GetGUIEventStateOnBeforeLoadMap():AnsiString;stdcall;
begin

 Result:=PField334_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnAfterLoadMap: String }
function GetGUIEventStateOnAfterLoadMap():AnsiString;stdcall;
begin

 Result:=PField338_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnAfterFullLoadMap: String }
function GetGUIEventStateOnAfterFullLoadMap():AnsiString;stdcall;
begin

 Result:=PField33C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnBeforeSaveMap: String }
function GetGUIEventStateOnBeforeSaveMap():AnsiString;stdcall;
begin

 Result:=PField340_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIEventStateOnAfterSaveMap: String }
function GetGUIEventStateOnAfterSaveMap():AnsiString;stdcall;
begin

 Result:=PField344_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure SetGUIEventStateOnCreateGUI(const aname: String) }
procedure SetGUIEventStateOnCreateGUI(const aname:AnsiString);stdcall;
begin

 PField2C4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnDestroyGUI(const aname: String) }
procedure SetGUIEventStateOnDestroyGUI(const aname:AnsiString);stdcall;
begin

 PField2C8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnUpdateGUI(const aname: String) }
procedure SetGUIEventStateOnUpdateGUI(const aname:AnsiString);stdcall;
begin

 PField2CC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnPressGUI(const aname: String) }
procedure SetGUIEventStateOnPressGUI(const aname:AnsiString);stdcall;
begin

 PField2D0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnUnPressGUI(const aname: String) }
procedure SetGUIEventStateOnUnPressGUI(const aname:AnsiString);stdcall;
begin

 PField2D4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnClickGUI(const aname: String) }
procedure SetGUIEventStateOnClickGUI(const aname:AnsiString);stdcall;
begin

 PField2D8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnMouseEnterGUI(const aname: String) }
procedure SetGUIEventStateOnMouseEnterGUI(const aname:AnsiString);stdcall;
begin

 PField2E8_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String) }
procedure SetGUIEventStateOnMouseLeaveGUI(const aname:AnsiString);stdcall;
begin

 PField2EC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnMouseMove(const aname: String) }
procedure SetGUIEventStateOnMouseMove(const aname:AnsiString);stdcall;
begin

 PField2F0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnMouseDown(const aname: String) }
procedure SetGUIEventStateOnMouseDown(const aname:AnsiString);stdcall;
begin

 PField2F4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnMouseUp(const aname: String) }
procedure SetGUIEventStateOnMouseUp(const aname:AnsiString);stdcall;
begin

 PField2F4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnHintGUI(const aname: String) }
procedure SetGUIEventStateOnHintGUI(const aname:AnsiString);stdcall;
begin

 PField2FC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnProcessSelection(const aname: String) }
procedure SetGUIEventStateOnProcessSelection(const aname:AnsiString);stdcall;
begin

 PField304_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnBeginSelection(const aname: String) }
procedure SetGUIEventStateOnBeginSelection(const aname:AnsiString);stdcall;
begin

 PField308_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnEndSelection(const aname: String) }
procedure SetGUIEventStateOnEndSelection(const aname:AnsiString);stdcall;
begin

 PField30C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnCmdExecute(const aname: String) }
procedure SetGUIEventStateOnCmdExecute(const aname:AnsiString);stdcall;
begin

 PField318_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String) }
procedure SetGUIEventStateOnBeforeCmdExecute(const aname:AnsiString);stdcall;
begin

 PField31C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnProgressGUI(const aname: String) }
procedure SetGUIEventStateOnProgressGUI(const aname:AnsiString);stdcall;
begin

 PField2DC_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnPressMiniMap(const aname: String) }
procedure SetGUIEventStateOnPressMiniMap(const aname:AnsiString);stdcall;
begin

 PField2E0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnResizeGUI(const aname: String) }
procedure SetGUIEventStateOnResizeGUI(const aname:AnsiString);stdcall;
begin

 PField2E4_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnKeyDown(const aname: String) }
procedure SetGUIEventStateOnKeyDown(const aname:AnsiString);stdcall;
begin

 PField324_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnChange(const aname: String) }
procedure SetGUIEventStateOnChange(const aname:AnsiString);stdcall;
begin

 PField328_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnLanChange(const aname: String) }
procedure SetGUIEventStateOnLanChange(const aname:AnsiString);stdcall;
begin

 PField32C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnGUIHookEvent(const aname: String) }
procedure SetGUIEventStateOnGUIHookEvent(const aname:AnsiString);stdcall;
begin

 PField330_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnBeforeLoadMap(const aname: String) }
procedure SetGUIEventStateOnBeforeLoadMap(const aname:AnsiString);stdcall;
begin

 PField334_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnAfterLoadMap(const aname: String) }
procedure SetGUIEventStateOnAfterLoadMap(const aname:AnsiString);stdcall;
begin

 PField338_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String) }
procedure SetGUIEventStateOnAfterFullLoadMap(const aname:AnsiString);stdcall;
begin

 PField33C_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnBeforeSaveMap(const aname: String) }
procedure SetGUIEventStateOnBeforeSaveMap(const aname:AnsiString);stdcall;
begin

 PField340_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIEventStateOnAfterSaveMap(const aname: String) }
procedure SetGUIEventStateOnAfterSaveMap(const aname:AnsiString);stdcall;
begin

 PField344_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=aname;
end;

{ Script: procedure SetGUIKeyRepeatDelay(const val: Float) }
procedure SetGUIKeyRepeatDelay(val:Single);stdcall;
begin

 PField288_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script: procedure SetGUIKeyDoubleDelay(const val: Float) }
procedure SetGUIKeyDoubleDelay(val:Single);stdcall;
begin

 PField28C_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script: procedure SetGUIHintWaitDelay(const val: Float) }
procedure SetGUIHintWaitDelay(val:Single);stdcall;
begin

 PField290_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script:  function GetGUIProgressInterval: Integer }
function GetGUIProgressInterval():Integer;stdcall;
begin

 Result:=PField348_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure SetGUIProgressInterval(const val: Integer) }
procedure SetGUIProgressInterval(val:Integer);stdcall;
begin

 PField348_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=val;
end;

{ Script: procedure GUILoadTextures }
procedure GUILoadTextures();stdcall;
begin

 N0087105C_Void_Pointer(PField1C_Pointer(PField68_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
end;

{ Script: procedure GUIUnloadTextures }
procedure GUIUnloadTextures();stdcall;
begin

 N008710C8_Void_Pointer(PField1C_Pointer(PField68_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
end;

{ Script: procedure GUIReloadTextures }
procedure GUIReloadTextures();stdcall;
begin

 N004F1A18_Void_Pointer(PField38_Pointer(PField1C_Pointer(PField68_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)^.Value);
end;

{ Script: procedure GUIInvokeMouseMove }
procedure GUIInvokeMouseMove();stdcall;
begin

 PField17D_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=True;
end;

{ Script: procedure GUIRemoveDelayState(const state: String) }
procedure GUIRemoveDelayState(const state:AnsiString);stdcall;
begin

 N00770D94_Void_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),state);
end;

{ Script: procedure GUIClearDelayStates }
procedure GUIClearDelayStates();stdcall;
begin

 N00770DD0_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GUICountDelayStates: Integer }
function GUICountDelayStates():Integer;stdcall;
begin

 Result:=N00770DDC_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GUIFindDelayState(const state: String): Integer }
function GUIFindDelayState(const state:AnsiString):Integer;stdcall;
begin

 Result:=N00770DE8_Integer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),state);
end;

{ Script: procedure GUIEvaluateDelayStates }
procedure GUIEvaluateDelayStates();stdcall;
begin

 N00770DF4_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GUITestElementUnderMouse: Integer }
function GUITestElementUnderMouse():Integer;stdcall;
begin

 Result:=N0076FEA0_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GUIUpdateElementUnderMouse: Integer }
function GUIUpdateElementUnderMouse():Integer;stdcall;
begin

 Result:=N0076FEB4_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GetFormatFontFamilyCount(const fontname: String): Integer }
function GetFormatFontFamilyCount(const fontname:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N005A4734_Pointer_Pointer_AnsiString(PField26C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,fontname);
 if Obj<>nil then Result:=N0053C20C_Integer_Pointer(PField4C_Pointer(PFieldC_Pointer(Obj)^.Value)^.Value) else Result:=0;
end;

{ Script:  function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer): String }
function GetFormatFontFamilyNameByIndex(const fontname:AnsiString;idx:Integer):AnsiString;stdcall;
var Obj:PBorrowed0067D258;
begin
 Obj:=PBorrowed0067D258(N005A4734_Pointer_Pointer_AnsiString(PField26C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,fontname));
 if Obj<>nil then Result:=Obj^.AtC.Invoke(idx) else Result:='';
end;

{ Script:  function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer): String }
function GetFormatFontFamilyStyleByIndex(const fontname:AnsiString;idx:Integer):AnsiString;stdcall;
var Obj:PBorrowed0067D2A0;
begin
 Obj:=PBorrowed0067D2A0(N005A4734_Pointer_Pointer_AnsiString(PField26C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,fontname));
 if Obj<>nil then Result:=Obj^.AtC.Invoke(idx) else Result:='';
end;

{ Script:  function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String): String }
function GetFormatFontFamilyNameByStyle(const fontname:AnsiString;const style:AnsiString):AnsiString;stdcall;
var Obj:PBorrowed0067D320;
begin
 Obj:=PBorrowed0067D320(N005A4734_Pointer_Pointer_AnsiString(PField26C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,fontname));
 if Obj<>nil then Result:=Obj^.AtC.Invoke(style) else Result:='';
end;

{ Script:  function GetFormatSyntaxTagStyle: String }
function GetFormatSyntaxTagStyle():AnsiString;stdcall;
begin
 Result:=N0053B2C0_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxTagStyle(const val: String) }
procedure SetFormatSyntaxTagStyle(const val:AnsiString);stdcall;
begin
 N0053B2D4_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxTagColor: String }
function GetFormatSyntaxTagColor():AnsiString;stdcall;
begin
 Result:=N0053B2E8_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxTagColor(const val: String) }
procedure SetFormatSyntaxTagColor(const val:AnsiString);stdcall;
begin
 N0053B2FC_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxTagRefOpen: String }
function GetFormatSyntaxTagRefOpen():AnsiString;stdcall;
begin
 Result:=N0053B310_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxTagRefOpen(const val: String) }
procedure SetFormatSyntaxTagRefOpen(const val:AnsiString);stdcall;
begin
 N0053B324_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxTagRefClose: String }
function GetFormatSyntaxTagRefClose():AnsiString;stdcall;
begin
 Result:=N0053B338_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxTagRefClose(const val: String) }
procedure SetFormatSyntaxTagRefClose(const val:AnsiString);stdcall;
begin
 N0053B34C_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgAttention: String }
function GetFormatSyntaxArgAttention():AnsiString;stdcall;
begin
 Result:=N0053B360_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgAttention(const val: String) }
procedure SetFormatSyntaxArgAttention(const val:AnsiString);stdcall;
begin
 N0053B374_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgInfo: String }
function GetFormatSyntaxArgInfo():AnsiString;stdcall;
begin
 Result:=N0053B388_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgInfo(const val: String) }
procedure SetFormatSyntaxArgInfo(const val:AnsiString);stdcall;
begin
 N0053B39C_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgExtraInfo: String }
function GetFormatSyntaxArgExtraInfo():AnsiString;stdcall;
begin
 Result:=N0053B3B0_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgExtraInfo(const val: String) }
procedure SetFormatSyntaxArgExtraInfo(const val:AnsiString);stdcall;
begin
 N0053B3C4_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgWarning: String }
function GetFormatSyntaxArgWarning():AnsiString;stdcall;
begin
 Result:=N0053B3D8_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgWarning(const val: String) }
procedure SetFormatSyntaxArgWarning(const val:AnsiString);stdcall;
begin
 N0053B3EC_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgDefault: String }
function GetFormatSyntaxArgDefault():AnsiString;stdcall;
begin
 Result:=N0053B400_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgDefault(const val: String) }
procedure SetFormatSyntaxArgDefault(const val:AnsiString);stdcall;
begin
 N0053B414_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgIgnore: String }
function GetFormatSyntaxArgIgnore():AnsiString;stdcall;
begin
 Result:=N0053B428_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgIgnore(const val: String) }
procedure SetFormatSyntaxArgIgnore(const val:AnsiString);stdcall;
begin
 N0053B43C_Void_AnsiString(val);
end;

{ Script:  function GetFormatSyntaxArgRestore: String }
function GetFormatSyntaxArgRestore():AnsiString;stdcall;
begin
 Result:=N0053B450_AnsiString_NoArgs;
end;

{ Script: procedure SetFormatSyntaxArgRestore(const val: String) }
procedure SetFormatSyntaxArgRestore(const val:AnsiString);stdcall;
begin
 N0053B464_Void_AnsiString(val);
end;

{ Script:  function FormatPosToTextPos(const val: String; const pos: Integer): Integer }
function FormatPosToTextPos(const val:AnsiString;pos:Integer):Integer;stdcall;
begin
 Result:=N0053B478_Integer_AnsiString_Integer(val,pos);
end;

{ Script:  function FormatRefCount(const val: String): Integer }
function FormatRefCount(const val:AnsiString):Integer;stdcall;
begin
 Result:=N0053B598_Integer_AnsiString(val);
end;

{ Script:  function FormatRefData(const val: String; const refind: Integer; var refpos: Integer; var refarg, refval: String): Boolean }
function FormatRefData(const val:AnsiString;refind:Integer;var refpos:Integer;var refarg:AnsiString;var refval:AnsiString):Boolean;stdcall;
begin
 Result:=N0053B674_Boolean_AnsiString_Integer_Pointer_Pointer_Pointer(val,refind,@refpos,@refarg,@refval);
end;

{ Script:  function FormatTagData(const val: String; const tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String): Boolean }
function FormatTagData(const val:AnsiString;tagind:Integer;var tag:AnsiString;var tagpos:Integer;var taglen:Integer;var tagarg:AnsiString):Boolean;stdcall;
begin
 Result:=N0053B874_Boolean_AnsiString_Integer_Pointer_Pointer_Pointer_Pointer(val,tagind,@tag,@tagpos,@taglen,@tagarg);
end;

{ Script:  function FormatTagCountData(const val: String; var color, style, refer: Integer; var justtext: String): Integer }
function FormatTagCountData(const val:AnsiString;var color:Integer;var style:Integer;var refer:Integer;var justtext:AnsiString):Integer;stdcall;
begin
 Result:=N0053BBA4_Integer_AnsiString_Pointer_Pointer_Pointer_Pointer(val,@color,@style,@refer,@justtext);
end;

{ Script:  function FormatStyleTagCount(const val: String): Integer }
function FormatStyleTagCount(const val:AnsiString):Integer;stdcall;
begin
 Result:=N0053BD54_Integer_AnsiString(val);
end;

{ Script:  function FormatColorTagCount(const val: String): Integer }
function FormatColorTagCount(const val:AnsiString):Integer;stdcall;
begin
 Result:=N0053BD60_Integer_AnsiString(val);
end;

{ Script: procedure GUIElementAddDelayTimeFree(index: Integer; time: Float) }
procedure GUIElementAddDelayTimeFree(index:Integer;time:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N00770C04_Void_Pointer_Pointer(N00710248_Pointer_Pointer_Single(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value,time),Obj);
end;

{ Script: procedure GUIElementRemoveDelayTimeFree(index: Integer) }
procedure GUIElementRemoveDelayTimeFree(index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N00770D00_Void_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj);
end;

{ Script:  function GUIEventToParent(index: Integer): Boolean }
function GUIEventToParent(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=N00770ED4_Boolean_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj) else Result:=False;
end;

{ Script:  function GUIEventToInherited(index: Integer): Boolean }
function GUIEventToInherited(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=N00770F4C_Boolean_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj) else Result:=False;
end;

{ Script: procedure GUIEventAccepted(index: Integer) }
procedure GUIEventAccepted(index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N00770FF0_Void_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj);
end;

{ Script:  function GUIIsEventAccepted(index: Integer): Boolean }
function GUIIsEventAccepted(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=N00770FD4_Boolean_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj) else Result:=False;
end;

{ Script:  function GUIEventSender: Integer }
function GUIEventSender():Integer;stdcall;
begin

 Result:=PField398_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean) }
procedure GUIDelayTimeExecDelete(ind:Integer;evaluate:Boolean);stdcall;
begin

 N00771064_Void_Pointer_Integer_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),ind,evaluate);
end;

{ Script: procedure GUIDelayTimeExecClear(const evaluate: Boolean) }
procedure GUIDelayTimeExecClear(evaluate:Boolean);stdcall;
begin

 N00771098_Void_Pointer_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),evaluate);
end;

{ Script:  function GUIDelayTimeExecCount: Integer }
function GUIDelayTimeExecCount():Integer;stdcall;
begin

 Result:=N007710B4_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GUIDelayTimeExecFind(const state: String): Integer }
function GUIDelayTimeExecFind(const state:AnsiString):Integer;stdcall;
begin

 Result:=N007710C0_Integer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),state);
end;

{ Script: procedure GUIDelayTimeExecEvaluate(const ind: Integer) }
procedure GUIDelayTimeExecEvaluate(ind:Integer);stdcall;
begin

 N0077110C_Void_Pointer_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),ind);
end;

{ Script:  function GUIDelayTimeExecNextIndex: Integer }
function GUIDelayTimeExecNextIndex():Integer;stdcall;
begin

 Result:=N00771258_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GetGUIEventStateOnMouseWheel: String }
function GetGUIEventStateOnMouseWheel():AnsiString;stdcall;
begin

 Result:=PField3A0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure SetGUIEventStateOnMouseWheel(const state: String) }
procedure SetGUIEventStateOnMouseWheel(const state:AnsiString);stdcall;
begin

 PField3A0_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=state;
end;

{ Script:  function GetGUIEventMouseWheelDelta: Integer }
function GetGUIEventMouseWheelDelta():Integer;stdcall;
begin

 Result:=PField3A4_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIFontCollectionFileName: String }
function GetGUIFontCollectionFileName():AnsiString;stdcall;
begin

 Result:=PFieldFC_AnsiString(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure SetGUIFontCollectionFileName(const val: String) }
procedure SetGUIFontCollectionFileName(const val:AnsiString);stdcall;
begin

 N00753914_Void_Pointer_AnsiString(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,val);
end;

{ Script: procedure GUIShowCursor(show: Boolean) }
procedure GUIShowCursor(show:Boolean);stdcall;
begin
 N0057A96C_Void_Boolean(show);
end;

{ Script: procedure GUISetCursorPos(screenx, screeny: Integer) }
procedure GUISetCursorPos(screenx:Integer;screeny:Integer);stdcall;
begin
 N0057A978_Void_Integer_Integer(screenx,screeny);
end;

{ Script:  function GUIGetScreenWidth: Integer }
function GUIGetScreenWidth():Integer;stdcall;
begin
 Result:=N0057A988_Integer_NoArgs;
end;

{ Script:  function GUIGetScreenHeight: Integer }
function GUIGetScreenHeight():Integer;stdcall;
begin
 Result:=N0057A998_Integer_NoArgs;
end;

{ Script: procedure GUIMiniMapExcludePlayersClear }
procedure GUIMiniMapExcludePlayersClear();stdcall;
begin

 TDispatch44_Void_NoArgs(PField23C_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value).Invoke;
end;

{ Script: procedure GUIMiniMapIncludePlayersClear }
procedure GUIMiniMapIncludePlayersClear();stdcall;
begin

 TDispatch44_Void_NoArgs(PField240_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value).Invoke;
end;

{ Script:  function GetGUIMiniMapLayer: Integer }
function GetGUIMiniMapLayer():Integer;stdcall;
begin

 Result:=N004CB730_Integer_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script: procedure SetGUIMiniMapLayer(i: Integer) }
procedure SetGUIMiniMapLayer(i:Integer);stdcall;
begin

 N004CB748_Void_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,i);
end;

{ Script:  function GetGUIProgressControlThread: Boolean }
function GetGUIProgressControlThread():Boolean;stdcall;
begin

 Result:=N0076B894_Boolean_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure SetGUIProgressControlThread(const v: Boolean) }
procedure SetGUIProgressControlThread(v:Boolean);stdcall;
begin

 N0076B884_Void_Pointer_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),v);
end;

{ Script: procedure SetGUIProgressControlPriority(const v: Integer) }
procedure SetGUIProgressControlPriority(v:Integer);stdcall;
begin

 N0076B8B8_Void_Pointer_Byte(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Byte(v));
end;

end.
