unit ScriptGroupsGUI01;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetGroupStretchBrushTrackMode(grhandle:Integer):Boolean;stdcall;
procedure GroupAddTrackPosition(grhandle:Integer);stdcall;
procedure GroupClearTrackPosition(grhandle:Integer);stdcall;
function GroupGetTrackPositionCount(grhandle:Integer):Integer;stdcall;
procedure GroupDeleteTrackByIndex(grhandle:Integer;aindex:Integer);stdcall;
function GetGroupIsTrackMode(grhandle:Integer):Boolean;stdcall;
procedure GroupRebuildCmds(grhandle:Integer);stdcall;
function GetGroupActionsCount(grhandle:Integer):Integer;stdcall;
procedure GroupActionRemoveByIndex(grhandle:Integer;aaction:Integer);stdcall;
procedure GroupActionsClear(grhandle:Integer);stdcall;
procedure SetGroupAlignmentToFlagmanByHandle(grhandle:Integer;aenabled:Boolean);stdcall;
function GetGroupAlignmentToFlagmanByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupCollectingIndexByHandle(grhandle:Integer;aindex:Integer);stdcall;
procedure GroupResetLastTimeFastCalcCentralPosition(grhandle:Integer);stdcall;
procedure GroupCalcCentralDirectionByHandle(grhandle:Integer);stdcall;
procedure GroupCalcCentralPositionAndDirection(grhandle:Integer);stdcall;
function GetGroupControlModeIntByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupBVRayCastIntersectedByHandle(grhandle:Integer):Integer;stdcall;
procedure GroupCancelDelayExecuteStateByHandle(grhandle:Integer);stdcall;
procedure GroupSetStaticGridByHandle(grhandle:Integer;staticgrid:Boolean);stdcall;
function GroupGetStaticGridByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupWidthReflectByHandle(grhandle:Integer);stdcall;
procedure GroupHeightReflectByHandle(grhandle:Integer);stdcall;
function GetGroupIDByHandle(grhandle:Integer):Integer;stdcall;
procedure GroupGameObjectsGridInitialize(grhandle:Integer;rows:Integer;cols:Integer);stdcall;
procedure SetGroupNoRebuildCmdsByHandle(grhandle:Integer;val:Boolean);stdcall;
function GetGroupNoRebuildCmdsByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGUIValue(const key:AnsiString;const value:AnsiString);stdcall;
procedure SetGUIIntValue(const key:AnsiString;value:Integer);stdcall;
function GetGUIIntValue(const key:AnsiString):Integer;stdcall;
function GetGUIBoolValue(const key:AnsiString):Boolean;stdcall;
procedure SetGUIBoolValue(const key:AnsiString;value:Boolean);stdcall;
procedure SetGUIValueInd(index:Integer;const value:AnsiString);stdcall;
function GetGUIIntValueInd(index:Integer):Integer;stdcall;
procedure SetGUIIntValueInd(index:Integer;value:Integer);stdcall;
function GetGUIBoolValueInd(index:Integer):Boolean;stdcall;
procedure SetGUIBoolValueInd(index:Integer;value:Boolean);stdcall;
procedure GUIExecuteState(const state:AnsiString);stdcall;
function GetGUIBaseControlVisible():Boolean;stdcall;
procedure SetGUIBaseControlVisible(visible:Boolean);stdcall;
procedure GUIClearElements();stdcall;
procedure GUIDelayClearElements();stdcall;
function GetGUIElementParentByIndex(aindex:Integer):Integer;stdcall;
function GetGUIElementChildrenCount(ahandle:Integer):Integer;stdcall;
function GetGUIElementPositionX(index:Integer):Integer;stdcall;
function GetGUIElementPositionY(index:Integer):Integer;stdcall;
procedure SetGUIElementPositionX(index:Integer;x:Integer);stdcall;
procedure SetGUIElementPositionY(index:Integer;y:Integer);stdcall;
procedure SetGUIElementPosition(index:Integer;x:Integer;y:Integer);stdcall;
function GetGUIMiniMapVisible():Boolean;stdcall;
procedure SetGUIMiniMapVisible(visible:Boolean);stdcall;
function GetGUIElementVisible(index:Integer):Boolean;stdcall;
procedure SetGUIElementVisible(index:Integer;visible:Boolean);stdcall;
function GetGUIElementInstanced(index:Integer):Boolean;stdcall;
procedure SetGUIElementInstanced(index:Integer;instanced:Boolean);stdcall;
function GetGUIElementAbsScaled(index:Integer):Boolean;stdcall;
procedure SetGUIElementAbsScaled(index:Integer;absscaled:Boolean);stdcall;
procedure SetGUIElementBlink(index:Integer;interval:Single;count:Integer);stdcall;
function GetGUIElementBlink(index:Integer):Boolean;stdcall;
procedure SetGUIElementBlinkMode(index:Integer;mode:Integer);stdcall;
procedure GUIMiniMapUpdate();stdcall;
procedure SetGUIMiniMapTextureSize(width:Integer;height:Integer);stdcall;
function GetGUIMiniMapTextureWidth():Integer;stdcall;
function GetGUIMiniMapTextureHeight():Integer;stdcall;
procedure GUIMiniMapSaveToBitmap(const filename:AnsiString);stdcall;
function GetGUIMiniMapUseCustomMaterial():Boolean;stdcall;
procedure SetGUIMiniMapUseCustomMaterial(val:Boolean);stdcall;
procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename:AnsiString);stdcall;
procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename:AnsiString);stdcall;
function GetMiniMapFrustumVisible():Boolean;stdcall;
procedure SetMiniMapFrustumVisible(frustumvisible:Boolean);stdcall;
function GetGUIElementWidth(index:Integer):Integer;stdcall;
function GetGUIElementHeight(index:Integer):Integer;stdcall;
procedure SetGUIElementWidth(index:Integer;width:Integer);stdcall;
procedure SetGUIElementHeight(index:Integer;height:Integer);stdcall;
function GetGUIElementLogicWidth(index:Integer):Integer;stdcall;
function GetGUIElementLogicHeight(index:Integer):Integer;stdcall;
procedure SetGUIElementLogicWidth(index:Integer;width:Integer);stdcall;
procedure SetGUIElementLogicHeight(index:Integer;height:Integer);stdcall;
procedure SetGUIElementRect(index:Integer;width:Integer;height:Integer);stdcall;
procedure SetGUIElementPositionRect(index:Integer;x:Integer;y:Integer;width:Integer;height:Integer);stdcall;
procedure GUIProgressShortcuts();stdcall;
procedure SetGUIElementCursorByIndex(index:Integer;cursor:Integer);stdcall;
function GetGUIElementCursorByIndex(index:Integer):Integer;stdcall;
procedure SetGUICursorByIndex(cursor:Integer);stdcall;
function GetGUICursorByIndex():Integer;stdcall;
function GetGUIDirectCursorByIndex():Integer;stdcall;
procedure GUIDirectCursorUpdate();stdcall;
procedure GUIElementEmulatePress(index:Integer);stdcall;
procedure SetGUIElementText(index:Integer;const text:AnsiString);stdcall;
procedure SetGUIElementUserBlend(index:Integer;aalpha:Single);stdcall;
procedure SetGUIMiniMapPrimitivePosition(index:Integer;x:Single;y:Single);stdcall;
procedure SetGUIMiniMapPrimitiveDirection(index:Integer;x:Single;y:Single);stdcall;
procedure SetGUIMiniMapPrimitiveTag(index:Integer;tag:Integer);stdcall;
procedure SetGUIMiniMapPrimitiveVisible(index:Integer;vis:Boolean);stdcall;
procedure GUIMiniMapPrimitivesClear();stdcall;
function GetGUIMiniMapPrimitiveTag(index:Integer):Integer;stdcall;
function GetGUIMiniMapPrimitiveVisible(index:Integer):Boolean;stdcall;
function GetGUIMiniMapPrimitivesCount():Integer;stdcall;
procedure SetGUIMinimapZoom(zoom:Single);stdcall;
procedure SetGUILoadProgressBarActiveIndex(index:Integer);stdcall;
procedure SetGUISaveProgressBarActiveIndex(index:Integer);stdcall;
function GetGUISaveProgressBarActiveIndex():Integer;stdcall;
function GetGUILoadProgressBarActiveIndex():Integer;stdcall;
function GetGUIProgressBarElementHandle():Integer;stdcall;
procedure SetGUPProgressBarFullScreen(value:Boolean);stdcall;
function GetGUPProgressBarFullScreen():Boolean;stdcall;
function IsGUIShortcutPressed(const name:AnsiString):Boolean;stdcall;
procedure UnregisterGUIShortcut(const name:AnsiString);stdcall;
procedure UnregisterGUIAllShortcuts();stdcall;
procedure EmulateGUIShortcut(const name:AnsiString);stdcall;
procedure GUIStoreElementToFile(index:Integer;const filename:AnsiString);stdcall;
procedure GUISetupElementFromFile(index:Integer;const filename:AnsiString);stdcall;
procedure GUISetupElementFromCollection(index:Integer;const itemname:AnsiString);stdcall;
function GetGUIVisibleStretchBrushVisualizer():Boolean;stdcall;
procedure SetGUIVisibleStretchBrushRender(brender:Boolean);stdcall;
procedure SetGUIStretchBrushRenderAddMode(bvalue:Boolean);stdcall;
procedure SetGUIElementTag(index:Integer;tag:Integer);stdcall;
function GetGUIElementTag(index:Integer):Integer;stdcall;
procedure SetGUIElementStringTag(index:Integer;const tag:AnsiString);stdcall;
procedure SetGUIElementHint(index:Integer;const hint:AnsiString);stdcall;
function GetGUICmdCount():Integer;stdcall;
function GetGUICmdIndexByCmdName(const cmdname:AnsiString):Integer;stdcall;
procedure SetGUIFontCharWidth(const fontname:AnsiString;ch:Integer;val:Integer);stdcall;
procedure SetGUIElementAllowScroll(index:Integer;allow:Boolean);stdcall;
procedure SetGUIElementName(index:Integer;const name:AnsiString);stdcall;
procedure GUIElementBringToFront(index:Integer);stdcall;
procedure GUIElementSendToBack(index:Integer);stdcall;
function GetGUIElementUnderMouse():Integer;stdcall;
function GetGUIFocusedElementHandle():Integer;stdcall;
function GetGUIElementFocusedByHandle(aindex:Integer):Boolean;stdcall;
procedure GUIInvalidateParentPositions(aindex:Integer);stdcall;
procedure GUISetGroupDataViewerBlinked(avalue:Boolean);stdcall;
procedure GUISetGroupDataViewerBlinkingCount(avalue:Integer);stdcall;
procedure GUISetGroupDataViewerBlinkingFreq(avalue:Single);stdcall;
procedure GUISetGroupDataViewerFade(avalue:Boolean);stdcall;
procedure GUISetGroupDataViewerFadeCount(avalue:Integer);stdcall;
procedure GUISetGroupDataViewerFadeFreq(avalue:Single);stdcall;
procedure GUISetGroupDataViewerSize(avalue:Single);stdcall;
procedure GUISetGroupDataViewerMinDistance(avalue:Single);stdcall;
procedure GUISetGroupDataViewerMidDistance(avalue:Single);stdcall;
procedure GUISetGroupDataViewerMaxDistance(avalue:Single);stdcall;
procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean);stdcall;
procedure GUIDeleteGroupDataViewer(agrhandle:Integer);stdcall;
function GUIGetGroupDataViewerExist(agrhandle:Integer):Boolean;stdcall;
function GUIGetGroupDataViewerFixedExist(agrhandle:Integer):Boolean;stdcall;
procedure GUIClearGroupDataViewerFixed();stdcall;
procedure GUIClearGroupDataViewer();stdcall;
procedure GUIFullClearGroupDataViewer();stdcall;
procedure GUIAddGroupDataViewerZone(agrhandle:Integer);stdcall;
procedure GUIDeleteGroupDataViewerZone(agrhandle:Integer);stdcall;
function GUIGetGroupDataViewerZoneExist(agrhandle:Integer):Boolean;stdcall;
procedure GUIClearGroupDataViewerZones();stdcall;
procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:Integer);stdcall;
procedure GUIClearAllPlayersGroupDataViewerSelection();stdcall;
procedure GUIClearGroupDataViewerCurrentSelection();stdcall;
procedure GUICurrentGroupDataViewerSelectionApplyProperties();stdcall;
procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue:Boolean);stdcall;
procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled:Boolean);stdcall;
procedure GUICurrentGroupDataViewerSelectionBorderSize(asize:Single);stdcall;
implementation
{ Script:  function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean }
function GetGroupStretchBrushTrackMode(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField104_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure GroupAddTrackPosition(grhandle: Integer) }
procedure GroupAddTrackPosition(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B521C_Void_Pointer(Obj);
end;

{ Script: procedure GroupClearTrackPosition(grhandle: Integer) }
procedure GroupClearTrackPosition(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B5274_Void_Pointer(Obj);
end;

{ Script:  function GroupGetTrackPositionCount(grhandle: Integer): Integer }
function GroupGetTrackPositionCount(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B5424_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer) }
procedure GroupDeleteTrackByIndex(grhandle:Integer;aindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B529C_Void_Pointer_Integer(Obj,aindex);
end;

{ Script:  function GetGroupIsTrackMode(grhandle: Integer): Boolean }
function GetGroupIsTrackMode(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=(Integer(N007B5424_Pointer_Pointer(Obj))>0) else Result:=False;
end;

{ Script: procedure GroupRebuildCmds(grhandle: Integer) }
procedure GroupRebuildCmds(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BE054_Void_Pointer(Obj);
end;

{ Script:  function GetGroupActionsCount(grhandle: Integer):Integer }
function GetGroupActionsCount(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B5190_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer) }
procedure GroupActionRemoveByIndex(grhandle:Integer;aaction:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B51D8_Void_Pointer_Integer(Obj,aaction);
end;

{ Script: procedure GroupActionsClear(grhandle: Integer) }
procedure GroupActionsClear(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B5210_Void_Pointer(Obj);
end;

{ Script: procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean) }
procedure SetGroupAlignmentToFlagmanByHandle(grhandle:Integer;aenabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField184_Boolean(Obj)^.Value:=aenabled;
end;

{ Script:  function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean }
function GetGroupAlignmentToFlagmanByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField184_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer) }
procedure SetGroupCollectingIndexByHandle(grhandle:Integer;aindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007C02D8_Void_Pointer_Integer(Obj,aindex);
end;

{ Script: procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer) }
procedure GroupResetLastTimeFastCalcCentralPosition(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BFF88_Void_Pointer(Obj);
end;

{ Script: procedure GroupCalcCentralDirectionByHandle(grhandle: Integer) }
procedure GroupCalcCentralDirectionByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B3958_Void_Pointer(Obj);
end;

{ Script: procedure GroupCalcCentralPositionAndDirection(grhandle: Integer) }
procedure GroupCalcCentralPositionAndDirection(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B3A80_Void_Pointer(Obj);
end;

{ Script:  function GetGroupControlModeIntByHandle(grhandle: Integer): Integer }
function GetGroupControlModeIntByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField1C_Byte(N007B049C_Pointer_Pointer(Obj))^.Value else Result:=0;
end;

{ Script:  function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer }
function GetGroupBVRayCastIntersectedByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField19C_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer) }
procedure GroupCancelDelayExecuteStateByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B20D8_Void_Pointer(Obj);
end;

{ Script: procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean) }
procedure GroupSetStaticGridByHandle(grhandle:Integer;staticgrid:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField60_Boolean(PField14_Pointer(Obj)^.Value)^.Value:=staticgrid;
end;

{ Script:  function GroupGetStaticGridByHandle(grhandle: Integer): Boolean }
function GroupGetStaticGridByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField60_Boolean(PField14_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure GroupWidthReflectByHandle(grhandle: Integer) }
procedure GroupWidthReflectByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007C1EDC_Void_Pointer(PField14_Pointer(Obj)^.Value);
end;

{ Script: procedure GroupHeightReflectByHandle(grhandle: Integer) }
procedure GroupHeightReflectByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007C1F90_Void_Pointer(PField14_Pointer(Obj)^.Value);
end;

{ Script:  function GetGroupIDByHandle(grhandle: Integer): Integer }
function GetGroupIDByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField8_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer) }
procedure GroupGameObjectsGridInitialize(grhandle:Integer;rows:Integer;cols:Integer);stdcall;
var Obj:PBorrowed00665C20;
begin
 Obj:=PBorrowed00665C20(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At14.Invoke(rows,cols);
end;

{ Script: procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean) }
procedure SetGroupNoRebuildCmdsByHandle(grhandle:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField1AC_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean }
function GetGroupNoRebuildCmdsByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField1AC_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGUIValue(const key: String; const value: String) }
procedure SetGUIValue(const key:AnsiString;const value:AnsiString);stdcall;
begin

 N00863FD0_Void_Pointer_AnsiString_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key,value);
end;

{ Script: procedure SetGUIIntValue(const key: String; value: Integer) }
procedure SetGUIIntValue(const key:AnsiString;value:Integer);stdcall;
begin

 N008640F4_Void_Pointer_AnsiString_Integer(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key,value);
end;

{ Script:  function GetGUIIntValue(const key: String): Integer }
function GetGUIIntValue(const key:AnsiString):Integer;stdcall;
begin

 Result:=N0086409C_Integer_Pointer_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key);
end;

{ Script:  function GetGUIBoolValue(const key: String): Boolean }
function GetGUIBoolValue(const key:AnsiString):Boolean;stdcall;
begin

 Result:=N0086414C_Boolean_Pointer_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key);
end;

{ Script: procedure SetGUIBoolValue(const key: String; value: Boolean) }
procedure SetGUIBoolValue(const key:AnsiString;value:Boolean);stdcall;
begin

 N008641D8_Void_Pointer_AnsiString_Boolean(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key,value);
end;

{ Script: procedure SetGUIValueInd(index: Integer; const value: String) }
procedure SetGUIValueInd(index:Integer;const value:AnsiString);stdcall;
begin

 N0086422C_Void_Pointer_Integer_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index,value);
end;

{ Script:  function GetGUIIntValueInd(index: Integer): Integer }
function GetGUIIntValueInd(index:Integer):Integer;stdcall;
begin

 Result:=N008642F8_Integer_Pointer_Integer(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{ Script: procedure SetGUIIntValueInd(index: Integer; value: Integer) }
procedure SetGUIIntValueInd(index:Integer;value:Integer);stdcall;
begin

 N00864350_Void_Pointer_Integer_Integer(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index,value);
end;

{ Script:  function GetGUIBoolValueInd(index: Integer): Boolean }
function GetGUIBoolValueInd(index:Integer):Boolean;stdcall;
begin

 Result:=N008643A8_Boolean_Pointer_Integer(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{ Script: procedure SetGUIBoolValueInd(index: Integer; value: Boolean) }
procedure SetGUIBoolValueInd(index:Integer;value:Boolean);stdcall;
begin

 N0086444C_Void_Pointer_Integer_Boolean(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index,value);
end;

{ Script: procedure GUIExecuteState(const state: String) }
procedure GUIExecuteState(const state:AnsiString);stdcall;
begin

 N008638E0_Void_Pointer_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,state);
end;

{ Script:  function GetGUIBaseControlVisible(): Boolean }
function GetGUIBaseControlVisible():Boolean;stdcall;
begin

 Result:=PField64_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure SetGUIBaseControlVisible(visible: Boolean) }
procedure SetGUIBaseControlVisible(visible:Boolean);stdcall;
begin

 TDispatch38_Void_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)).Invoke(visible);
end;

{ Script: procedure GUIClearElements() }
procedure GUIClearElements();stdcall;
begin

 N0076FD10_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure GUIDelayClearElements() }
procedure GUIDelayClearElements();stdcall;
begin

 N0076FD50_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GetGUIElementParentByIndex(aindex: Integer): Integer }
function GetGUIElementParentByIndex(aindex:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex);
 if Obj<>nil then Result:=PField58_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGUIElementChildrenCount(ahandle: Integer): Integer }
function GetGUIElementChildrenCount(ahandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,ahandle);
 if Obj<>nil then Result:=N004C9D90_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGUIElementPositionX(index: Integer): Integer }
function GetGUIElementPositionX(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldB8_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGUIElementPositionY(index: Integer): Integer }
function GetGUIElementPositionY(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldBC_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGUIElementPositionX(index: Integer; x: Integer) }
procedure SetGUIElementPositionX(index:Integer;x:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldB8_Integer(Obj)^.Value:=x;
end;

{ Script: procedure SetGUIElementPositionY(index: Integer; y: Integer) }
procedure SetGUIElementPositionY(index:Integer;y:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldBC_Integer(Obj)^.Value:=y;
end;

{ Script: procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer) }
procedure SetGUIElementPosition(index:Integer;x:Integer;y:Integer);stdcall;
var Obj:PBorrowed006744D0;
begin
 Obj:=PBorrowed006744D0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Obj<>nil then begin Obj^.AtB8:=x;Obj^.AtBC:=y; end;
end;

{ Script:  function GetGUIMiniMapVisible(): Boolean }
function GetGUIMiniMapVisible():Boolean;stdcall;
begin

 Result:=PField64_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetGUIMiniMapVisible(visible: Boolean) }
procedure SetGUIMiniMapVisible(visible:Boolean);stdcall;
begin

 TDispatch38_Void_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value).Invoke(visible);
end;

{ Script:  function GetGUIElementVisible(index: Integer): Boolean }
function GetGUIElementVisible(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PField64_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGUIElementVisible(index: Integer; visible: Boolean) }
procedure SetGUIElementVisible(index:Integer;visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then TDispatch38_Void_Boolean(Obj).Invoke(visible);
end;

{ Script:  function GetGUIElementInstanced(index: Integer): Boolean }
function GetGUIElementInstanced(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PField100_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGUIElementInstanced(index: Integer; instanced: Boolean) }
procedure SetGUIElementInstanced(index:Integer;instanced:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PField100_Boolean(Obj)^.Value:=instanced;
end;

{ Script:  function GetGUIElementAbsScaled(index: Integer): Boolean }
function GetGUIElementAbsScaled(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PField101_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean) }
procedure SetGUIElementAbsScaled(index:Integer;absscaled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PField101_Boolean(Obj)^.Value:=absscaled;
end;

{ Script: procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer) }
procedure SetGUIElementBlink(index:Integer;interval:Single;count:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin N008690C8_Void_Pointer_Single(Obj,interval);N0086911C_Void_Pointer_Integer(Obj,count); end;
end;

{ Script:  function GetGUIElementBlink(index: Integer): Boolean }
function GetGUIElementBlink(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=N0086914C_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure SetGUIElementBlinkMode(index: Integer; mode: Integer) }
procedure SetGUIElementBlinkMode(index:Integer;mode:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N00868768_Void_Pointer_Byte(Obj,Byte(mode));
end;

{ Script: procedure GUIMiniMapUpdate() }
procedure GUIMiniMapUpdate();stdcall;
begin

 PField190_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=False;
end;

{ Script: procedure SetGUIMiniMapTextureSize(width, height: Integer) }
procedure SetGUIMiniMapTextureSize(width:Integer;height:Integer);stdcall;
begin

 begin N00774020_Void_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,width);N0077402C_Void_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,height); end;
end;

{ Script:  function GetGUIMiniMapTextureWidth(): Integer }
function GetGUIMiniMapTextureWidth():Integer;stdcall;
begin

 Result:=PField194_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script:  function GetGUIMiniMapTextureHeight(): Integer }
function GetGUIMiniMapTextureHeight():Integer;stdcall;
begin

 Result:=PField198_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure GUIMiniMapSaveToBitmap(const filename: String) }
procedure GUIMiniMapSaveToBitmap(const filename:AnsiString);stdcall;
begin

 N00773FD0_Void_Pointer_AnsiString(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,filename);
end;

{ Script:  function GetGUIMiniMapUseCustomMaterial: Boolean }
function GetGUIMiniMapUseCustomMaterial():Boolean;stdcall;
begin

 Result:=PField234_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean) }
procedure SetGUIMiniMapUseCustomMaterial(val:Boolean);stdcall;
begin

 PField234_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script: procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String) }
procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename:AnsiString);stdcall;
begin

 N00775CB0_Void_Pointer_AnsiString(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,filename);
end;

{ Script: procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String) }
procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename:AnsiString);stdcall;
begin

 N00775D28_Void_Pointer_AnsiString(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,filename);
end;

{ Script:  function GetMiniMapFrustumVisible(): Boolean }
function GetMiniMapFrustumVisible():Boolean;stdcall;
begin

 Result:=PField1FC_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure SetMiniMapFrustumVisible(frustumvisible: Boolean) }
procedure SetMiniMapFrustumVisible(frustumvisible:Boolean);stdcall;
begin

 PField1FC_Boolean(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=frustumvisible;
end;

{ Script:  function GetGUIElementWidth(index: Integer): Integer }
function GetGUIElementWidth(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldA0_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGUIElementHeight(index: Integer): Integer }
function GetGUIElementHeight(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldA4_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGUIElementWidth(index: Integer; width: Integer) }
procedure SetGUIElementWidth(index:Integer;width:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldA0_Integer(Obj)^.Value:=width;
end;

{ Script: procedure SetGUIElementHeight(index: Integer; height: Integer) }
procedure SetGUIElementHeight(index:Integer;height:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldA4_Integer(Obj)^.Value:=height;
end;

{ Script:  function GetGUIElementLogicWidth(index: Integer): Integer }
function GetGUIElementLogicWidth(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldA8_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGUIElementLogicHeight(index: Integer): Integer }
function GetGUIElementLogicHeight(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldAC_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGUIElementLogicWidth(index: Integer; width: Integer) }
procedure SetGUIElementLogicWidth(index:Integer;width:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then TDispatchB0_Void_Integer(Obj).Invoke(width);
end;

{ Script: procedure SetGUIElementLogicHeight(index: Integer; height: Integer) }
procedure SetGUIElementLogicHeight(index:Integer;height:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then TDispatchB4_Void_Integer(Obj).Invoke(height);
end;

{ Script: procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer) }
procedure SetGUIElementRect(index:Integer;width:Integer;height:Integer);stdcall;
var Obj:PBorrowed00675098;
begin
 Obj:=PBorrowed00675098(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Obj<>nil then begin Obj^.AtA0:=width;Obj^.AtA4:=height; end;
end;

{ Script: procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer) }
procedure SetGUIElementPositionRect(index:Integer;x:Integer;y:Integer;width:Integer;height:Integer);stdcall;
var Obj:PBorrowed0067514C;
begin
 Obj:=PBorrowed0067514C(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Obj<>nil then begin Obj^.AtB8:=x;Obj^.AtBC:=y;Obj^.AtA0:=width;Obj^.AtA4:=height; end;
end;

{ Script: procedure GUIProgressShortcuts }
procedure GUIProgressShortcuts();stdcall;
begin

 N007704C8_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer) }
procedure SetGUIElementCursorByIndex(index:Integer;cursor:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldB0_Integer(Obj)^.Value:=cursor;
end;

{ Script:  function GetGUIElementCursorByIndex(index: Integer): Integer }
function GetGUIElementCursorByIndex(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldB0_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGUICursorByIndex(cursor: Integer) }
procedure SetGUICursorByIndex(cursor:Integer);stdcall;
begin

 PFieldB0_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=cursor;
end;

{ Script:  function GetGUICursorByIndex(): Integer }
function GetGUICursorByIndex():Integer;stdcall;
begin

 Result:=PFieldB0_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function GetGUIDirectCursorByIndex(): Integer }
function GetGUIDirectCursorByIndex():Integer;stdcall;
begin

 Result:=PField188_Integer(N007174B4_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure GUIDirectCursorUpdate }
procedure GUIDirectCursorUpdate();stdcall;
begin

 N005A6BA0_Void_Pointer(N007174B4_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure GUIElementEmulatePress(index: Integer) }
procedure GUIElementEmulatePress(index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N0076DACC_Void_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj);
end;

{ Script: procedure SetGUIElementText(index: Integer; const text: String) }
procedure SetGUIElementText(index:Integer;const text:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin if Obj<>nil then begin TDispatch140_Void_AnsiString(Obj).Invoke(text); end; end;
end;

{ Script: procedure SetGUIElementUserBlend(index: Integer; aalpha: Float) }
procedure SetGUIElementUserBlend(index:Integer;aalpha:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin if Obj<>nil then begin N00869174_Void_Pointer_Single(Obj,aalpha); end; end;
end;

{ Script: procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float) }
procedure SetGUIMiniMapPrimitivePosition(index:Integer;x:Single;y:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 if Obj<>nil then N00776464_Void_Pointer_Single_Single(Obj,x,y);
end;

{ Script: procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float) }
procedure SetGUIMiniMapPrimitiveDirection(index:Integer;x:Single;y:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 if Obj<>nil then N00776478_Void_Pointer_Single_Single(Obj,x,y);
end;

{ Script: procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer) }
procedure SetGUIMiniMapPrimitiveTag(index:Integer;tag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 if Obj<>nil then PField3C_Integer(Obj)^.Value:=tag;
end;

{ Script: procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean) }
procedure SetGUIMiniMapPrimitiveVisible(index:Integer;vis:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 if Obj<>nil then PField4_Boolean(Obj)^.Value:=vis;
end;

{ Script: procedure GUIMiniMapPrimitivesClear() }
procedure GUIMiniMapPrimitivesClear();stdcall;
begin

 N00774594_Void_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script:  function GetGUIMiniMapPrimitiveTag(index: Integer): Integer }
function GetGUIMiniMapPrimitiveTag(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 if Obj<>nil then Result:=PField3C_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean }
function GetGUIMiniMapPrimitiveVisible(index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 if Obj<>nil then Result:=PField4_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GetGUIMiniMapPrimitivesCount(): Integer }
function GetGUIMiniMapPrimitivesCount():Integer;stdcall;
begin

 Result:=N007745D0_Integer_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script: procedure SetGUIMinimapZoom(zoom: Float) }
procedure SetGUIMinimapZoom(zoom:Single);stdcall;
begin

 PField210_Single(PField11C_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=zoom;
end;

{ Script: procedure SetGUILoadProgressBarActiveIndex(index: Integer) }
procedure SetGUILoadProgressBarActiveIndex(index:Integer);stdcall;
begin

 PField5C_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=index;
end;

{ Script: procedure SetGUISaveProgressBarActiveIndex(index: Integer) }
procedure SetGUISaveProgressBarActiveIndex(index:Integer);stdcall;
begin

 PField60_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=index;
end;

{ Script:  function GetGUISaveProgressBarActiveIndex(): Integer }
function GetGUISaveProgressBarActiveIndex():Integer;stdcall;
begin

 Result:=PField60_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function GetGUILoadProgressBarActiveIndex(): Integer }
function GetGUILoadProgressBarActiveIndex():Integer;stdcall;
begin

 Result:=PField5C_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script:  function GetGUIProgressBarElementHandle(): Integer }
function GetGUIProgressBarElementHandle():Integer;stdcall;
begin

 Result:=PField13C_Integer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure SetGUPProgressBarFullScreen(value: Boolean) }
procedure SetGUPProgressBarFullScreen(value:Boolean);stdcall;
begin

 PField28C_Boolean(PField13C_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=value;
end;

{ Script:  function GetGUPProgressBarFullScreen(): Boolean }
function GetGUPProgressBarFullScreen():Boolean;stdcall;
begin

 Result:=PField28C_Boolean(PField13C_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script:  function IsGUIShortcutPressed(const name: String): Boolean }
function IsGUIShortcutPressed(const name:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00770440_Pointer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),name);
 if Obj<>nil then Result:=(PField20_Byte(Obj)^.Value=1) else Result:=False;
end;

{ Script: procedure UnregisterGUIShortcut(const name: String) }
procedure UnregisterGUIShortcut(const name:AnsiString);stdcall;
begin

 N00770330_Void_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),name);
end;

{ Script: procedure UnregisterGUIAllShortcuts() }
procedure UnregisterGUIAllShortcuts();stdcall;
begin

 N007703D4_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script: procedure EmulateGUIShortcut(const name: String) }
procedure EmulateGUIShortcut(const name:AnsiString);stdcall;
begin

 N007703E8_Void_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),name);
end;

{ Script: procedure GUIStoreElementToFile(index: Integer; const filename: String) }
procedure GUIStoreElementToFile(index:Integer;const filename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin if Obj<>nil then begin N007707D0_Void_Pointer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj,filename); end; end;
end;

{ Script: procedure GUISetupElementFromFile(index: Integer; const filename: String) }
procedure GUISetupElementFromFile(index:Integer;const filename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin if Obj<>nil then begin N00770834_Void_Pointer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj,filename); end; end;
end;

{ Script: procedure GUISetupElementFromCollection(index: Integer; const itemname: String) }
procedure GUISetupElementFromCollection(index:Integer;const itemname:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin if Obj<>nil then begin N0057E844_Void_Pointer_Pointer_AnsiString(PField268_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,Obj,itemname); end; end;
end;

{ Script:  function GetGUIVisibleStretchBrushVisualizer(): Boolean }
function GetGUIVisibleStretchBrushVisualizer():Boolean;stdcall;
begin

 Result:=PField64_Boolean(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure SetGUIVisibleStretchBrushRender(brender: Boolean) }
procedure SetGUIVisibleStretchBrushRender(brender:Boolean);stdcall;
begin

 PField136_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=brender;
end;

{ Script: procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean) }
procedure SetGUIStretchBrushRenderAddMode(bvalue:Boolean);stdcall;
begin

 PField10C_Boolean(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=bvalue;
end;

{ Script: procedure SetGUIElementTag(index: Integer; tag: Integer) }
procedure SetGUIElementTag(index:Integer;tag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldC_Integer(Obj)^.Value:=tag;
end;

{ Script:  function GetGUIElementTag(index: Integer): Integer }
function GetGUIElementTag(index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then Result:=PFieldC_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGUIElementStringTag(index: Integer; const tag: String) }
procedure SetGUIElementStringTag(index:Integer;const tag:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PFieldFC_AnsiString(Obj)^.Value:=tag;
end;

{ Script: procedure SetGUIElementHint(index: Integer; const hint: String) }
procedure SetGUIElementHint(index:Integer;const hint:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PField17C_AnsiString(Obj)^.Value:=hint;
end;

{ Script:  function GetGUICmdCount(): Integer }
function GetGUICmdCount():Integer;stdcall;
begin

 Result:=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function GetGUICmdIndexByCmdName(const cmdname: String): Integer }
function GetGUICmdIndexByCmdName(const cmdname:AnsiString):Integer;stdcall;
begin

 Result:=N008493C8_Integer_Pointer_AnsiString(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,cmdname);
end;

{ Script: procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer) }
procedure SetGUIFontCharWidth(const fontname:AnsiString;ch:Integer;val:Integer);stdcall;
var Obj:PBorrowed00677A0C;
begin
 Obj:=PBorrowed00677A0C(N005A4734_Pointer_Pointer_AnsiString(PField26C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,fontname));
 if Obj<>nil then Obj^.AtC.Invoke(ch,val);
end;

{ Script: procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean) }
procedure SetGUIElementAllowScroll(index:Integer;allow:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then begin if Obj<>nil then begin PFieldC5_Boolean(Obj)^.Value:=allow; end; end;
end;

{ Script: procedure SetGUIElementName(index: Integer; const name: String) }
procedure SetGUIElementName(index:Integer;const name:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then PField174_AnsiString(Obj)^.Value:=name;
end;

{ Script: procedure GUIElementBringToFront(index: Integer) }
procedure GUIElementBringToFront(index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N00869CD4_Void_Pointer(Obj);
end;

{ Script: procedure GUIElementSendToBack(index: Integer) }
procedure GUIElementSendToBack(index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if Obj<>nil then N00869CF8_Void_Pointer(Obj);
end;

{ Script:  function GetGUIElementUnderMouse:Integer }
function GetGUIElementUnderMouse():Integer;stdcall;
begin

 Result:=N0076FE78_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GetGUIFocusedElementHandle: Integer }
function GetGUIFocusedElementHandle():Integer;stdcall;
begin
 Result:=N00867F24_Integer_NoArgs;
end;

{ Script:  function GetGUIElementFocusedByHandle(aindex: Integer): Boolean }
function GetGUIElementFocusedByHandle(aindex:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex);
 if Obj<>nil then Result:=N0086A1CC_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure GUIInvalidateParentPositions(aindex: Integer) }
procedure GUIInvalidateParentPositions(aindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex);
 if Obj<>nil then N008699DC_Void_Pointer(Obj);
end;

{ Script: procedure GUISetGroupDataViewerBlinked(avalue:boolean) }
procedure GUISetGroupDataViewerBlinked(avalue:Boolean);stdcall;
begin

 PFieldCC_Boolean(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerBlinkingCount(avalue:integer) }
procedure GUISetGroupDataViewerBlinkingCount(avalue:Integer);stdcall;
begin

 PFieldD0_Integer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float) }
procedure GUISetGroupDataViewerBlinkingFreq(avalue:Single);stdcall;
begin

 PFieldD4_Single(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerFade(avalue:boolean) }
procedure GUISetGroupDataViewerFade(avalue:Boolean);stdcall;
begin

 PFieldD8_Boolean(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerFadeCount(avalue:integer) }
procedure GUISetGroupDataViewerFadeCount(avalue:Integer);stdcall;
begin

 PFieldDC_Integer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerFadeFreq(avalue:Float) }
procedure GUISetGroupDataViewerFadeFreq(avalue:Single);stdcall;
begin

 PFieldE0_Single(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerSize(avalue:Float) }
procedure GUISetGroupDataViewerSize(avalue:Single);stdcall;
begin

 PFieldE4_Single(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerMinDistance(avalue:Float) }
procedure GUISetGroupDataViewerMinDistance(avalue:Single);stdcall;
begin

 PFieldE8_Single(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerMidDistance(avalue:Float) }
procedure GUISetGroupDataViewerMidDistance(avalue:Single);stdcall;
begin

 PFieldEC_Single(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerMaxDistance(avalue:Float) }
procedure GUISetGroupDataViewerMaxDistance(avalue:Single);stdcall;
begin

 PFieldF0_Single(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean) }
procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean);stdcall;
begin

 PFieldF4_Boolean(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=avalue;
end;

{ Script: procedure GUIDeleteGroupDataViewer(agrhandle:integer) }
procedure GUIDeleteGroupDataViewer(agrhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle);
 if Obj<>nil then N005D70D0_Void_Pointer_Pointer(PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj);
end;

{ Script:  function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean }
function GUIGetGroupDataViewerExist(agrhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle);
 if Obj<>nil then Result:=(Integer(N005D715C_Pointer_Pointer_Pointer(PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj))>=0) else Result:=False;
end;

{ Script:  function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean }
function GUIGetGroupDataViewerFixedExist(agrhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle);
 if Obj<>nil then Result:=(Integer(N005D715C_Pointer_Pointer_Pointer(PFieldAC_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj))>=0) else Result:=False;
end;

{ Script: procedure GUIClearGroupDataViewerFixed }
procedure GUIClearGroupDataViewerFixed();stdcall;
begin

 N00425D38_Void_Pointer(PFieldAC_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUIClearGroupDataViewer() }
procedure GUIClearGroupDataViewer();stdcall;
begin

 N00425D38_Void_Pointer(PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUIFullClearGroupDataViewer }
procedure GUIFullClearGroupDataViewer();stdcall;
begin

 N005D8460_Void_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script: procedure GUIAddGroupDataViewerZone(agrhandle:integer) }
procedure GUIAddGroupDataViewerZone(agrhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle);
 if Obj<>nil then N005D77D0_Void_Pointer_Pointer(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj);
end;

{ Script: procedure GUIDeleteGroupDataViewerZone(agrhandle:integer) }
procedure GUIDeleteGroupDataViewerZone(agrhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle);
 if Obj<>nil then N00404574_Void_Pointer(N005D7808_Pointer_Pointer_Pointer(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj));
end;

{ Script:  function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean }
function GUIGetGroupDataViewerZoneExist(agrhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle);
 if Obj<>nil then Result:=(N005D7808_Pointer_Pointer_Pointer(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Obj)<>nil) else Result:=False;
end;

{ Script: procedure GUIClearGroupDataViewerZones }
procedure GUIClearGroupDataViewerZones();stdcall;
begin

 N00425D38_Void_Pointer(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer) }
procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:Integer);stdcall;
var Target0:Pointer;
begin

 begin Target0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aplhandle);N005D84B4_Void_Pointer_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,Target0); end;
end;

{ Script: procedure GUIClearAllPlayersGroupDataViewerSelection }
procedure GUIClearAllPlayersGroupDataViewerSelection();stdcall;
begin

 N005D84A8_Void_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{ Script: procedure GUIClearGroupDataViewerCurrentSelection }
procedure GUIClearGroupDataViewerCurrentSelection();stdcall;
begin

 if PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then N005D89B8_Void_Pointer(PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionApplyProperties }
procedure GUICurrentGroupDataViewerSelectionApplyProperties();stdcall;
begin

 if PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then N005D89C4_Void_Pointer(PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
end;

{ Script: procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean) }
procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue:Boolean);stdcall;
begin

 if PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField10_Boolean(PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=avalue;
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: boolean) }
procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled:Boolean);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField1C_Boolean(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=araycastenabled;
end;

{ Script: procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float) }
procedure GUICurrentGroupDataViewerSelectionBorderSize(asize:Single);stdcall;
begin

 if PFieldA4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value<>nil then PField40_Single(PFieldB4_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=asize;
end;

end.
