unit ScriptGUI;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
var NativeSlot_005A8E28:Pointer=Pointer($53590008);
var NativeSlot_0057D4EC:Pointer=Pointer($53590009);
var NativeSlot_008FC930:Pointer=Pointer($5359000A);
var NativeSlot_00867434:Pointer=Pointer($5359000B);
var NativeSlot_00867804:Pointer=Pointer($5359000C);
var NativeSlot_005A2184:Pointer=Pointer($5359000D);
var NativeSlot_008FC6D8:Pointer=Pointer($5359000E);
var NativeSlot_005A6CB4:Pointer=Pointer($5359000F);
var NativeSlot_005A7CC0:Pointer=Pointer($53590010);
var NativeSlot_005F6E24:Pointer=Pointer($53590011);
var NativeSlot_005F4650:Pointer=Pointer($53590012);
var NativeSlot_005F4458:Pointer=Pointer($53590013);
var NativeSlot_005F67AC:Pointer=Pointer($53590014);
var NativeSlot_005F659C:Pointer=Pointer($53590015);
var NativeSlot_005F2F54:Pointer=Pointer($53590016);
var NativeSlot_005F2D94:Pointer=Pointer($53590017);
var NativeSlot_008FA3B0:Pointer=Pointer($53590018);
var NativeData_0067CAA0_Byte:Byte=$53;
var NativeData_0067CAF4_Byte:Byte=$53;
function GetGUIValue(const key:AnsiString):AnsiString;stdcall;
procedure SetGUIFloatValue(const key:AnsiString;value:Single);stdcall;
function GetGUIValueInd(index:Integer):AnsiString;stdcall;
procedure SetGUIFloatValueInd(index:Integer;value:Single);stdcall;
procedure GUIBaseControlClear();stdcall;
function AddNewElementTop(const buttonname:AnsiString;const elementname:AnsiString;tag:Integer):Integer;stdcall;
function AddNewElementParent(const buttonname:AnsiString;const elementname:AnsiString;tag:Integer;parent:Integer):Integer;stdcall;
function AddNewElementContainer(const elementname:AnsiString;parent:Integer):Integer;stdcall;
function AddNewElementTopByClassName(const elementname:AnsiString;const classname:AnsiString;tag:Integer):Integer;stdcall;
function AddNewElementByClassNameParent(const elementname:AnsiString;const classname:AnsiString;tag:Integer;parent:Integer):Integer;stdcall;
function GetGUIElementNameByIndex(index:Integer):AnsiString;stdcall;
procedure SetGUIElementScaleX(index:Integer;x:Single);stdcall;
procedure SetGUIElementScaleY(index:Integer;y:Single);stdcall;
function GetGUIElementVAlign(index:Integer):AnsiString;stdcall;
function GetGUIElementHAlign(index:Integer):AnsiString;stdcall;
procedure RemoveGUIElement(index:Integer);stdcall;
procedure SetGUIMiniMapWidth(width:Single);stdcall;
procedure SetGUIMiniMapHeight(height:Single);stdcall;
function GetGUIMiniMapVAlign():AnsiString;stdcall;
function GetGUIMiniMapHAlign():AnsiString;stdcall;
procedure SetGUIMiniMapVAlign(const valign:AnsiString);stdcall;
procedure SetGUIMiniMapHAlign(const halign:AnsiString);stdcall;
procedure SetGUIMiniMapPosition(x:Single;y:Single;z:Single);stdcall;
procedure SetGUIElementTileScales(index:Integer;x:Single;y:Single);stdcall;
procedure GetGUIElementTileScales(index:Integer;var x:Single;var y:Single);stdcall;
function GetGUIShiftStateLeft():Boolean;stdcall;
function GetGUIShiftStateRight():Boolean;stdcall;
function GetGUIShiftStateMiddle():Boolean;stdcall;
function GetGUIShiftStateDouble():Boolean;stdcall;
function GetGUIShiftStateShift():Boolean;stdcall;
function GetGUIShiftStateAlt():Boolean;stdcall;
function GetGUIShiftStateCtrl():Boolean;stdcall;
function IsKeyDown(vk:Integer):Boolean;stdcall;
function IsKeyDownByName(const sname:AnsiString):Boolean;stdcall;
function GetKeyNameByCode(code:Integer):AnsiString;stdcall;
procedure GUIUpdateKeys();stdcall;
function GUIUpdateKeysUpState():Boolean;stdcall;
procedure SetGUIElementCursorByName(index:Integer;const cursor:AnsiString);stdcall;
function GetGUIElementCursorByName(index:Integer):AnsiString;stdcall;
function GetGUICursorByName():AnsiString;stdcall;
procedure SetGUIDirectCursorByName(const value:AnsiString);stdcall;
procedure SetGUIDirectCursorByIndex(value:Integer);stdcall;
function GetGUIDirectCursorByName():AnsiString;stdcall;
procedure SetGUIElementPressState(index:Integer;const statename:AnsiString);stdcall;
function GetGUIElementPressState(index:Integer):AnsiString;stdcall;
function GetGUIElementFont(index:Integer):AnsiString;stdcall;
function GetGUIElementText(index:Integer):AnsiString;stdcall;
procedure SetGUIElementWideText(index:Integer;afromwidearg:Integer);stdcall;
procedure SetGUIElementUseUserColor(index:Integer;useusercolor:Boolean);stdcall;
function GetGUIElementUseUserColor(index:Integer):Boolean;stdcall;
procedure GetGUIElementUserColor(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
procedure SetGUIElementFadeRecursiveEnabled(index:Integer;enabled:Boolean);stdcall;
procedure SetGUIElementFadeCount(index:Integer;acount:Integer);stdcall;
procedure SetGUIElementFadeAutoDestroy(index:Integer;enabled:Boolean);stdcall;
procedure SetGUIElementFadeStart(index:Integer;enabled:Boolean);stdcall;
function CreateGUIMiniMapPrimitive(const name:AnsiString):Integer;stdcall;
procedure RemoveGUIMiniMapPrimitive(index:Integer);stdcall;
procedure SetGUILoadProgressBarActiveName(const name:AnsiString);stdcall;
procedure SetGUISaveProgressBarActiveName(const name:AnsiString);stdcall;
function GetGUISaveProgressBarActiveName():AnsiString;stdcall;
function GetGUILoadProgressBarActiveName():AnsiString;stdcall;
procedure SetGUIElementSelStart(index:Integer;selstart:Integer);stdcall;
procedure SetGUIElementEditChar(index:Integer;const editchar:AnsiString);stdcall;
procedure SetGUIElementEditFilter(index:Integer;const editchar:AnsiString);stdcall;
procedure SetGUIElementEditMultiLineMode(index:Integer;amode:Boolean);stdcall;
function GetGUIElementEditMultiLineMode(index:Integer):Boolean;stdcall;
procedure SetGUIElementMaxTextLength(index:Integer;maxlen:Integer);stdcall;
procedure RegisterGUIShortcut(bignorefocus:Boolean;const name:AnsiString;const shortcut:AnsiString;const presstype:AnsiString;const executestate:AnsiString;tag:Integer);stdcall;
function GetRegisterGUIShortcut(const name:AnsiString):AnsiString;stdcall;
procedure RegisterGUIShortcutIgnoreShift(bignorefocus:Boolean;const name:AnsiString;const shortcut:AnsiString;const signoreshift:AnsiString;const presstype:AnsiString;const executestate:AnsiString;tag:Integer);stdcall;
procedure SetGUIVisibleStretchBrushVisualizer(plhandle:Integer;busetarget:Boolean);stdcall;
function GetGUIElementStringTag(index:Integer):AnsiString;stdcall;
function GetGUIElementMaterial(index:Integer):AnsiString;stdcall;
procedure SetGUIElementStateMaterial(index:Integer;const anormalmat:AnsiString;const ahovermat:AnsiString);stdcall;
function GetGUIElementStateNormalMaterial(index:Integer):AnsiString;stdcall;
function GetGUIElementStateHoverMaterial(index:Integer):AnsiString;stdcall;
procedure SetGUIElementMaterialOffset(index:Integer;offsx:Integer;offsy:Integer);stdcall;
function GetGUICmdButtonHandleByCmdIndex(cmdindex:Integer):Integer;stdcall;
function GetGUICmdNameByCmdIndex(cmdindex:Integer):AnsiString;stdcall;
function GetGUICmdButtonNameByCmdIndex(cmdindex:Integer):AnsiString;stdcall;
function GetGUICmdVisibleByCmdIndex(cmdindex:Integer):Boolean;stdcall;
function GetGUICmdEnabledByCmdIndex(cmdindex:Integer):Boolean;stdcall;
function GetGUICmdStateNameByCmdIndex(cmdindex:Integer):AnsiString;stdcall;
function GetGUICmdStateRunByCmdIndex(cmdindex:Integer):Boolean;stdcall;
procedure SetGUICmdStateNameByCmdIndex(cmdindex:Integer;const value:AnsiString);stdcall;
function GetGUIElementEnabled(index:Integer):Boolean;stdcall;
procedure SetGUIElementHoverEnabled(index:Integer;value:Boolean);stdcall;
function GetGUIElementHoverEnabled(index:Integer):Boolean;stdcall;
function GetGUIElementButtonStyle(index:Integer):AnsiString;stdcall;
procedure SetGUIElementChecked(index:Integer;avalue:Boolean);stdcall;
function GetGUIElementChecked(index:Integer):Boolean;stdcall;
procedure SetGUIScrollBarPosition(index:Integer;apos:Single);stdcall;
function GetGUIScrollBarPosition(index:Integer):Single;stdcall;
procedure SetGUIScrollBarAutoScrollSpeed(index:Integer;aspeed:Single);stdcall;
function GetGUIScrollBarAutoScrollSpeed(index:Integer):Single;stdcall;
function GetGUIElementVScroll(index:Integer):Integer;stdcall;
function GetGUIElementHScroll(index:Integer):Integer;stdcall;
function GetGUIElementAllowScroll(index:Integer):Boolean;stdcall;
procedure SetGUIScrollEnabled(index:Integer;enabled:Boolean);stdcall;
function GetGUIScrollEnabled(index:Integer):Boolean;stdcall;
function GetGUIElementZOrder(index:Integer):Integer;stdcall;
function GetGUIElementFadeStarted(index:Integer):Boolean;stdcall;
procedure GetCurrentMouseWorldCoord(var arayx:Single;var arayy:Single;var arayz:Single);stdcall;
function GetGUIMinimapUnderMouse():Boolean;stdcall;
procedure GUIInvalidateChildrenPositions(aindex:Integer);stdcall;
procedure SetGUIElementBackgroundSideOffset(aindex:Integer;offset:Integer);stdcall;
procedure SetGUIElementBackgroundCornerOffset(aindex:Integer;offset:Integer);stdcall;
procedure GetGUIElementBackgroundTextureOffset(aindex:Integer;var left:Single;var right:Single;var top:Single;var bottom:Single;var tilex:Single;var tiley:Single);stdcall;
procedure GUISetGroupDataViewerMatName(const matname:AnsiString);stdcall;
procedure GUIDeleteGroupDataViewerFixed(agrhandle:Integer);stdcall;
procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:Integer);stdcall;
procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:Integer);stdcall;
procedure SetGUIListBoxWideMode(index:Integer;amode:Boolean);stdcall;
function GetGUIListBoxWideMode(index:Integer):Boolean;stdcall;
procedure SetGUIListBoxSelectedMaterialName(index:Integer;const amaterial:AnsiString);stdcall;
procedure SetGUIListBoxScrollerMaterialName(index:Integer;const amaterial:AnsiString);stdcall;
procedure SetGUIListBoxMouseTrackMaterialName(index:Integer;const amaterial:AnsiString);stdcall;
function GetGUIListBoxItemsCount(index:Integer):Integer;stdcall;
procedure GUIListBoxClear(index:Integer);stdcall;
procedure GUIListBoxAddItem(index:Integer;const avalue:AnsiString;atag:Integer);stdcall;
procedure GUIListBoxDeleteItem(index:Integer;aitemindex:Integer);stdcall;
procedure SetGUIListBoxItemValue(index:Integer;aitemindex:Integer;const aitemvalue:AnsiString);stdcall;
function GetGUIListBoxItemValue(index:Integer;aitemindex:Integer):AnsiString;stdcall;
procedure SetGUIListBoxItemTag(index:Integer;aitemindex:Integer;aitemtag:Integer);stdcall;
function GetGUIListBoxItemTag(index:Integer;aitemindex:Integer):Integer;stdcall;
procedure SetGUIListBoxTopIndex(index:Integer;aitemindex:Integer);stdcall;
function GetGUIListBoxTopIndex(index:Integer):Integer;stdcall;
function GetGUIListBoxItemIndex(index:Integer):Integer;stdcall;
function GetGUIListBoxItemIndexOfValue(index:Integer;const avalue:AnsiString):Integer;stdcall;
function GetGUIListBoxItemIndexOfWideValue(index:Integer;arg:Integer):Integer;stdcall;
function GetGUIListBoxItemIndexOfTag(index:Integer;atag:Integer):Integer;stdcall;
procedure SetGUIComboBoxDropDown(index:Integer;adropdown:Boolean);stdcall;
function GetGUIComboBoxDropDown(index:Integer):Boolean;stdcall;
procedure SetGUIListBoxRowHeight(index:Integer;arowheight:Integer);stdcall;
function GetGUIListBoxRowHeight(index:Integer):Integer;stdcall;
procedure SetGUIListBoxVisibleRows(index:Integer;avisiblerows:Integer);stdcall;
function GetGUIListBoxVisibleRows(index:Integer):Integer;stdcall;
function GetGUIComboBoxListBoxHandle(index:Integer):Integer;stdcall;
function GetGUIListBoxComboBoxHandle(index:Integer):Integer;stdcall;
function GetGUIListBoxScrollerHandle(index:Integer):Integer;stdcall;
procedure SetGUIListBoxMouseTrack(index:Integer;atrack:Integer);stdcall;
function GetGUIListBoxTabsCount(index:Integer):Integer;stdcall;
procedure DeleteGUIListBoxTab(index:Integer;atabindex:Integer);stdcall;
procedure GUIPageControlRemovePage(aindex:Integer;const sname:AnsiString);stdcall;
function GetGUIPageControlActivePage(aindex:Integer):Integer;stdcall;
procedure SetGUIPageControlActivePageByName(aindex:Integer;const spagename:AnsiString);stdcall;
procedure SetGUIPageControlActivePage(aindex:Integer;apageindex:Integer);stdcall;
procedure SetGUIGroupHUDReset(aindex:Integer);stdcall;
procedure SetGUIGroupHUDMinDistance(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDMidDistance(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDMaxDistance(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDMaxScaleDistance(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDMinScaleDistance(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDMinScale(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDMaxScale(aindex:Integer;avalue:Single);stdcall;
procedure SetGUIGroupHUDTerrainOffset(aindex:Integer;avalue:Single);stdcall;
function GetGUIGroupHUDCollectionItemByGroup(aindex:Integer;agroup:Integer):Integer;stdcall;
function GUIGroupHUDCollectionAddGroup(aindex:Integer;agroup:Integer):Integer;stdcall;
procedure GUIGroupHUDCollectionDeleteGroup(aindex:Integer;agroup:Integer);stdcall;
procedure GUIGroupHUDCollectionDeletePlayer(aindex:Integer;aplayer:Integer);stdcall;
function GetGUIGroupHUDCollectionItemByGameObject(aindex:Integer;agameobject:Integer):Integer;stdcall;
function GUIGroupHUDCollectionAddGameObject(aindex:Integer;agameobject:Integer):Integer;stdcall;
procedure GUIGroupHUDCollectionDeleteGameObject(aindex:Integer;agameobject:Integer);stdcall;
procedure SetGUIGroupHUDEnabled(aindex:Integer;avalue:Boolean);stdcall;
procedure GUIGroupHUDRestrictLinesClear(aindex:Integer);stdcall;
procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex:Integer;x1:Integer;x2:Integer;y:Integer);stdcall;
procedure SetGUIGroupHUDRestrictLinesAddTop(aindex:Integer;x1:Integer;x2:Integer;y:Integer);stdcall;
procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex:Integer;y1:Integer;y2:Integer;x:Integer);stdcall;
procedure SetGUIGroupHUDRestrictLinesAddRight(aindex:Integer;y1:Integer;y2:Integer;x:Integer);stdcall;
function GetGUIDeltaTime():Single;stdcall;
function GetLastCreateSnapShotFileName():AnsiString;stdcall;
procedure GUISetupDataViewerZone(raycastenabled:Boolean;size:Single;offset:Single;step:Single);stdcall;
procedure GUIPrepareLoad();stdcall;
function GetGUICursorIndexByName(const cursor:AnsiString):Integer;stdcall;
procedure GUIDelayExecuteState(const state:AnsiString;time:Single);stdcall;
function GetGUIDelayExecuteState():AnsiString;stdcall;
procedure GUIAddDelayState(const state:AnsiString;unique:Boolean;first:Boolean);stdcall;
procedure GUIElementInternalMouseMove(index:Integer);stdcall;
procedure GUIInternalMouseEnter(index:Integer);stdcall;
procedure GetGUIElementColorAttention(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
procedure GetGUIElementColorInfo(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
procedure GetGUIElementColorExtraInfo(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
procedure GetGUIElementColorWarning(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
procedure GetGUIElementColor(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
procedure SetGUIElementTextFormatted(index:Integer;formatted:Boolean);stdcall;
function GetGUIElementTextFormatted(index:Integer):Boolean;stdcall;
function GetFormatFontFamilyIndexByStyle(const fontname:AnsiString;const style:AnsiString):Integer;stdcall;
function FormatTagCount(const val:AnsiString;tag:AnsiString):Integer;stdcall;
function FormatGetJustTextWithoutTags(const val:AnsiString;tag:AnsiString):AnsiString;stdcall;
function FormatIsHexString(hex:AnsiString):Boolean;stdcall;
function GUIElementIsDelayTimeFree(index:Integer):Boolean;stdcall;
function GUIDelayTimeExecAdd(const state:AnsiString;time:Single;uniq:Boolean):Integer;stdcall;
procedure GUIResetFonts();stdcall;
procedure GUIGetCursorPos(var screenx:Integer;var screeny:Integer);stdcall;
function GetGUIClipboardAsText():AnsiString;stdcall;
procedure SetGUIClipboardAsText(const v:AnsiString);stdcall;
implementation
{  function GetGUIValue(const key: String): String }
function GetGUIValue(const key:AnsiString):AnsiString;stdcall;
begin
 Result:=N00863FB4_AnsiString_Pointer_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key);
 ;
end;

{ procedure SetGUIFloatValue(const key: String; value: Float) }
procedure SetGUIFloatValue(const key:AnsiString;value:Single);stdcall;
begin
 N00864040_Void_Pointer_AnsiString_Single(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key,value);
 ;
end;

{  function GetGUIValueInd(index: Integer): String }
function GetGUIValueInd(index:Integer):AnsiString;stdcall;
begin
 Result:=N00864210_AnsiString_Pointer_Integer(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
 ;
end;

{ procedure SetGUIFloatValueInd(index: Integer; value: Float) }
procedure SetGUIFloatValueInd(index:Integer;value:Single);stdcall;
begin
 N0086429C_Void_Pointer_Integer_Single(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index,value);
 ;
end;

{ procedure GUIBaseControlClear() }
procedure GUIBaseControlClear();stdcall;
begin
 TDispatch78_Void_NoArgs(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)).Invoke;
 N0076FD10_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
 ;
end;

{  function AddNewElementTop(const buttonname: String; const elementname: String; tag: Integer): Integer }
function AddNewElementTop(const buttonname:AnsiString;const elementname:AnsiString;tag:Integer):Integer;stdcall;
begin
 Result:=N0076F8FC_Integer_Pointer_AnsiString_AnsiString_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),buttonname,elementname,tag);
 ;
end;

{  function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer }
function AddNewElementParent(const buttonname:AnsiString;const elementname:AnsiString;tag:Integer;parent:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_674274_Owner0;Selected1:Pointer;
begin
 Owner0:=PKeeper_674274_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,parent));
 if Owner0=nil then goto Missing;
 Selected1:=N0076F918_Pointer_Pointer_AnsiString_AnsiString_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),buttonname,elementname,tag,Owner0);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function AddNewElementContainer(const elementname: String; parent: Integer): Integer }
function AddNewElementContainer(const elementname:AnsiString;parent:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6742B4_Owner0;Selected1:Pointer;
begin
 Owner0:=PKeeper_6742B4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,parent));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_6742B4_Owner0(TDispatch6C_Pointer_Pointer(Owner0).Invoke(NativeSlot_005A8E28));
 PField174_AnsiString(Owner0)^.Value:=elementname;
 Selected1:=Owner0;
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer }
function AddNewElementTopByClassName(const elementname:AnsiString;const classname:AnsiString;tag:Integer):Integer;stdcall;
begin
 Result:=N0076F9FC_Integer_Pointer_AnsiString_AnsiString_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),elementname,classname,tag);
 ;
end;

{  function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer }
function AddNewElementByClassNameParent(const elementname:AnsiString;const classname:AnsiString;tag:Integer;parent:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_674318_Owner0;Selected1:Pointer;
begin
 Owner0:=PKeeper_674318_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,parent));
 if Owner0=nil then goto Missing;
 Selected1:=N0076FA18_Pointer_Pointer_AnsiString_AnsiString_Integer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),elementname,classname,tag,Owner0);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function GetGUIElementNameByIndex(index: Integer): String }
function GetGUIElementNameByIndex(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_674400_Owner0;
begin
 Owner0:=TBorrowed_Keeper_674400_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Result:=Owner0.Field174;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure SetGUIElementScaleX(index: Integer; x: Float) }
procedure SetGUIElementScaleX(index:Integer;x:Single);stdcall;
label Missing;
var Value0:TBorrowed_6745CC_Value0;
begin
 Value0:=TBorrowed_6745CC_Value0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if (Value0=nil) then goto Missing;
 N00890D34_Void_Pointer_Integer_Single(Value0.Field50,0,x);
 Missing:
 ;
end;

{ procedure SetGUIElementScaleY(index: Integer; y: Float) }
procedure SetGUIElementScaleY(index:Integer;y:Single);stdcall;
label Missing;
var Value0:TBorrowed_6745F4_Value0;
begin
 Value0:=TBorrowed_6745F4_Value0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if (Value0=nil) then goto Missing;
 N00890D34_Void_Pointer_Integer_Single(Value0.Field50,1,y);
 Missing:
 ;
end;

{  function GetGUIElementVAlign(index: Integer): String }
function GetGUIElementVAlign(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67461C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_67461C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Result:=N00846ECC_AnsiString_Byte(Owner0.FieldB4);
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUIElementHAlign(index: Integer): String }
function GetGUIElementHAlign(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67465C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_67465C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Result:=N00846F04_AnsiString_Byte(Owner0.FieldB5);
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure RemoveGUIElement(index: Integer) }
procedure RemoveGUIElement(index:Integer);stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:PKeeper_6748A4_Owner1;
begin
 Input0:=index;
 if (Input0>=65535) then goto Missing;
 if (Input0>-10) then goto Branch1;
 Missing:
 Owner1:=PKeeper_6748A4_Owner1(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Input0));
 if Owner1=nil then goto Branch1;
 N00770BB8_Void_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Owner1);
 Branch1:
 ;
end;

{ procedure SetGUIMiniMapWidth(width: Float) }
procedure SetGUIMiniMapWidth(width:Single);stdcall;
begin
 N00876B7C_Void_Pointer_Single(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,width);
 ;
end;

{ procedure SetGUIMiniMapHeight(height: Float) }
procedure SetGUIMiniMapHeight(height:Single);stdcall;
begin
 N00876B9C_Void_Pointer_Single(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,height);
 ;
end;

{  function GetGUIMiniMapVAlign(): String }
function GetGUIMiniMapVAlign():AnsiString;stdcall;
begin
 Result:=N00846ECC_AnsiString_Byte(PField20C_Byte(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
 ;
end;

{  function GetGUIMiniMapHAlign(): String }
function GetGUIMiniMapHAlign():AnsiString;stdcall;
begin
 Result:=N00846F04_AnsiString_Byte(PField20D_Byte(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
 ;
end;

{ procedure SetGUIMiniMapVAlign(const valign: String) }
procedure SetGUIMiniMapVAlign(const valign:AnsiString);stdcall;
var Owner0:PKeeper_674E04_Owner0;
begin
 Owner0:=PKeeper_674E04_Owner0(N00846EEC_Pointer_AnsiString(valign));
 PField20C_Byte(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Byte(Cardinal(Owner0));
 ;
end;

{ procedure SetGUIMiniMapHAlign(const halign: String) }
procedure SetGUIMiniMapHAlign(const halign:AnsiString);stdcall;
var Owner0:PKeeper_674E30_Owner0;
begin
 Owner0:=PKeeper_674E30_Owner0(N00846F24_Pointer_AnsiString(halign));
 PField20D_Byte(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Byte(Cardinal(Owner0));
 ;
end;

{ procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float) }
procedure SetGUIMiniMapPosition(x:Single;y:Single;z:Single);stdcall;
begin
 N00890D34_Void_Pointer_Integer_Single(PField44_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,0,x);
 N00890D34_Void_Pointer_Integer_Single(PField44_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,1,y);
 N00890D34_Void_Pointer_Integer_Single(PField44_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,2,z);
 ;
end;

{ procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float) }
procedure SetGUIElementTileScales(index:Integer;x:Single;y:Single);stdcall;
label Missing;
var Owner0:PKeeper_6752E8_Owner0;Value1:Boolean;Bits1:Integer absolute x;Bits2:Integer absolute y;
begin
 Owner0:=PKeeper_6752E8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 PField254_Integer(Owner0)^.Value:=Bits1;
 PField258_Integer(Owner0)^.Value:=Bits2;
 end;
 Missing:
 ;
end;

{ procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float) }
procedure GetGUIElementTileScales(index:Integer;var x:Single;var y:Single);stdcall;
label Missing;
var Owner0:PKeeper_67532C_Owner0;Value1:Boolean;Bits1:Integer absolute x;Bits2:Integer absolute y;
begin
 Owner0:=PKeeper_67532C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Bits1:=PField254_Integer(Owner0)^.Value;
 Bits2:=PField258_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{  function GetGUIShiftStateLeft(): Boolean }
function GetGUIShiftStateLeft():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 8)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGUIShiftStateRight(): Boolean }
function GetGUIShiftStateRight():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 16)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGUIShiftStateMiddle(): Boolean }
function GetGUIShiftStateMiddle():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 32)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGUIShiftStateDouble(): Boolean }
function GetGUIShiftStateDouble():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 64)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGUIShiftStateShift(): Boolean }
function GetGUIShiftStateShift():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 1)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGUIShiftStateAlt(): Boolean }
function GetGUIShiftStateAlt():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 2)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGUIShiftStateCtrl(): Boolean }
function GetGUIShiftStateCtrl():Boolean;stdcall;
label Missing;
begin
 if ((PField114_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value and 4)=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function IsKeyDown(vk: Integer): Boolean }
function IsKeyDown(vk:Integer):Boolean;stdcall;
begin
 Result:=N005A22A4_Boolean_Pointer_Word(NativeSlot_005A2184,vk);
 ;
end;

{  function IsKeyDownByName(const sname: String): Boolean }
function IsKeyDownByName(const sname:AnsiString):Boolean;stdcall;
begin
 Result:=N005A22A4_Boolean_Pointer_Pointer(NativeSlot_005A2184,N00675484_Pointer_AnsiString_Stdcall(sname));
 ;
end;

{  function GetKeyNameByCode(code: Integer): String }
function GetKeyNameByCode(code:Integer):AnsiString;stdcall;
begin
 Result:=N005A2544_AnsiString_Pointer_Word(NativeSlot_005A2184,code);
 ;
end;

{ procedure GUIUpdateKeys }
procedure GUIUpdateKeys();stdcall;
begin
 N005A23B4_Void_Pointer(NativeSlot_005A2184);
 ;
end;

{  function GUIUpdateKeysUpState: Boolean }
function GUIUpdateKeysUpState():Boolean;stdcall;
begin
 Result:=N005A23CC_Boolean_Pointer(NativeSlot_005A2184);
 ;
end;

{ procedure SetGUIElementCursorByName(index: Integer; const cursor: String) }
procedure SetGUIElementCursorByName(index:Integer;const cursor:AnsiString);stdcall;
label Missing,Branch1,Branch2,Branch3;
var Owner0:TBorrowed_Keeper_6754E0_Owner0;Value1:Pointer;Owner2:PKeeper_6754E0_Owner2;Value3:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6754E0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0 do begin
 Value1:=N005A6908_Pointer_Pointer_AnsiString(PFieldF0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,cursor);
 if (Value1=nil) then goto Missing;
 Owner2:=PKeeper_6754E0_Owner2(PFieldC_Pointer(Value1)^.Value);
 goto Branch1;
 Missing:
 Owner2:=PKeeper_6754E0_Owner2(nil);
 Branch1:
 Value3:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value3) then goto Branch2;
 PField1C_Pointer(Owner0.Field27C)^.Value:=Owner2;
 Branch2:
 Owner0.FieldB0:=Owner2;
 end;
 Branch3:
 ;
end;

{  function GetGUIElementCursorByName(index: Integer): String }
function GetGUIElementCursorByName(index:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_675568_Owner0;
begin
 Owner0:=TBorrowed_Keeper_675568_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0 do begin
 Owner0:=TBorrowed_Keeper_675568_Owner0(N005A68C0_Pointer_Pointer_Pointer(PFieldF0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0.FieldB0));
 if (Owner0=nil) then goto Missing;
 Result:=Owner0.Field10;
 goto Branch2;
 Missing:
 Result:='crDefault';
 goto Branch2;
 end;
 Branch1:
 Result:='crDefault';
 Branch2:
 ;
end;

{  function GetGUICursorByName(): String }
function GetGUICursorByName():AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_675684_Owner0;
begin
 Owner0:=TBorrowed_Keeper_675684_Owner0(N005A68C0_Pointer_Pointer_Pointer(PFieldF0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,PFieldB0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value));
 if Owner0=nil then goto Missing;
 Result:=Owner0.Field10;
 goto Branch1;
 Missing:
 Result:='crDefault';
 Branch1:
 ;
end;

{ procedure SetGUIDirectCursorByName(const value: String) }
procedure SetGUIDirectCursorByName(const value:AnsiString);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_675704_Owner0;
begin
 Owner0:=TBorrowed_Keeper_675704_Owner0(N005A6908_Pointer_Pointer_AnsiString(PFieldF0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,value));
 if Owner0=nil then goto Missing;
 PFieldB0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=Owner0.FieldC;
 goto Branch1;
 Missing:
 PFieldB0_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=0;
 Branch1:
 N005A6B60_Void_Pointer_Pointer(N007174B4_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),PFieldB0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 ;
end;

{ procedure SetGUIDirectCursorByIndex(value: Integer) }
procedure SetGUIDirectCursorByIndex(value:Integer);stdcall;
var Input0:Integer;
begin
 Input0:=value;
 PFieldB0_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value:=Input0;
 N005A6B60_Void_Pointer_Integer(N007174B4_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Input0);
 ;
end;

{  function GetGUIDirectCursorByName(): String }
function GetGUIDirectCursorByName():AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6757B4_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6757B4_Owner0(N005A68C0_Pointer_Pointer_Pointer(PFieldF0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,PField188_Pointer(N007174B4_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value));
 if Owner0=nil then goto Missing;
 Result:=Owner0.Field10;
 goto Branch1;
 Missing:
 Result:='crDefault';
 Branch1:
 ;
end;

{ procedure SetGUIElementPressState(index: Integer; const statename: String) }
procedure SetGUIElementPressState(index:Integer;const statename:AnsiString);stdcall;
begin
 N007708B8_Void_Pointer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index),statename);
 ;
end;

{  function GetGUIElementPressState(index: Integer): String }
function GetGUIElementPressState(index:Integer):AnsiString;stdcall;
begin
 Result:=N007708E8_AnsiString_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 ;
end;

{  function GetGUIElementFont(index: Integer): String }
function GetGUIElementFont(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6758DC_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6758DC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Result:=Owner0.Field1BC;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUIElementText(index: Integer): String }
function GetGUIElementText(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_675A18_Owner0;
begin
 Owner0:=TBorrowed_Keeper_675A18_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 if (Owner0=nil) then goto Missing;
 Result:=Owner0.Field1C0;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer) }
procedure SetGUIElementWideText(index:Integer;afromwidearg:Integer);stdcall;
label Missing;
var Input0:Integer;Owner1:PKeeper_675A5C_Owner1;Value1:Pointer;
begin
 Input0:=afromwidearg;
 Owner1:=PKeeper_675A5C_Owner1(N004A6E54_Pointer_Integer_Integer_Integer(Input0,0,255));
 Value1:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if (Value1=nil) then goto Missing;
 if (Value1=nil) then goto Missing;
 TDispatch144_Void_Pointer(Value1).Invoke(PIndexPointer(NativeSlot_008FC6D8)^[Integer(Owner1)]);
 Missing:
 ;
end;

{ procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean) }
procedure SetGUIElementUseUserColor(index:Integer;useusercolor:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_675CEC_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_675CEC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Owner0.FieldE0:=Byte(useusercolor);
 Missing:
 ;
end;

{  function GetGUIElementUseUserColor(const index: Integer): Boolean }
function GetGUIElementUseUserColor(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_675D24_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_675D24_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.FieldE0;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{ procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float) }
procedure GetGUIElementUserColor(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
label Missing;
var Owner0:PKeeper_675DB4_Owner0;Value1:Boolean;Bits1:Integer absolute r;Bits2:Integer absolute g;Bits3:Integer absolute b;Bits4:Integer absolute a;
begin
 Owner0:=PKeeper_675DB4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Bits1:=PFieldE4_Integer(Owner0)^.Value;
 Bits2:=PFieldE8_Integer(Owner0)^.Value;
 Bits3:=PFieldEC_Integer(Owner0)^.Value;
 Bits4:=PFieldF0_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean) }
procedure SetGUIElementFadeRecursiveEnabled(index:Integer;enabled:Boolean);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_675F48_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_675F48_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0 do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Branch1;
 if (enabled<>True) then goto Missing;
 Owner0.Field224:=4294967295;
 goto Branch1;
 Missing:
 Owner0.Field224:=1;
 end;
 Branch1:
 ;
end;

{ procedure SetGUIElementFadeCount(index: Integer; acount: Integer) }
procedure SetGUIElementFadeCount(index:Integer;acount:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_675F94_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_675F94_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Owner0.Field224:=acount;
 Missing:
 ;
end;

{ procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean) }
procedure SetGUIElementFadeAutoDestroy(index:Integer;enabled:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_676030_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_676030_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Owner0.Field21C:=Byte(enabled);
 Missing:
 ;
end;

{ procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean) }
procedure SetGUIElementFadeStart(index:Integer;enabled:Boolean);stdcall;
label Missing;
var Owner0:PKeeper_676068_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_676068_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 N0086D31C_Void_Pointer_Boolean(Owner0,enabled);
 Missing:
 ;
end;

{  function CreateGUIMiniMapPrimitive(const name: String): Integer }
function CreateGUIMiniMapPrimitive(const name:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007744CC_Pointer_Pointer_AnsiString(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,name);
 if (Value0=nil) then goto Missing;
 Result:=PField44_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure RemoveGUIMiniMapPrimitive(index: Integer) }
procedure RemoveGUIMiniMapPrimitive(index:Integer);stdcall;
begin
 N007745DC_Void_Pointer_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,N007745B0_Pointer_Pointer_Integer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index));
 ;
end;

{ procedure SetGUILoadProgressBarActiveName(const name: String) }
procedure SetGUILoadProgressBarActiveName(const name:AnsiString);stdcall;
var Owner0:PKeeper_6763D8_Owner0;
begin
 Owner0:=PKeeper_6763D8_Owner0(N005DCC24_Pointer_Pointer_AnsiString(PField108_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,name));
 PField5C_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=Owner0;
 ;
end;

{ procedure SetGUISaveProgressBarActiveName(const name: String) }
procedure SetGUISaveProgressBarActiveName(const name:AnsiString);stdcall;
var Owner0:PKeeper_676424_Owner0;
begin
 Owner0:=PKeeper_676424_Owner0(N005DCC24_Pointer_Pointer_AnsiString(PField108_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,name));
 PField60_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=Owner0;
 ;
end;

{  function GetGUISaveProgressBarActiveName(): String }
function GetGUISaveProgressBarActiveName():AnsiString;stdcall;
begin
 Result:=N005DCC9C_AnsiString_Pointer_Pointer(PField108_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,PField60_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 ;
end;

{  function GetGUILoadProgressBarActiveName(): String }
function GetGUILoadProgressBarActiveName():AnsiString;stdcall;
begin
 Result:=N005DCC9C_AnsiString_Pointer_Pointer(PField108_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,PField5C_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 ;
end;

{ procedure SetGUIElementSelStart(index: Integer; selstart: Integer) }
procedure SetGUIElementSelStart(index:Integer;selstart:Integer);stdcall;
label Missing;
var Owner0:PKeeper_676624_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_676624_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 N005A7A04_Void_Pointer_Integer(Owner0,selstart);
 Missing:
 ;
end;

{ procedure SetGUIElementEditChar(index: Integer; const editchar: String) }
procedure SetGUIElementEditChar(index:Integer;const editchar:AnsiString);stdcall;
label Missing;
var Text1:AnsiString;Owner1:PKeeper_67665C_Owner1;Value1:Boolean;Value2:Pointer;
begin
 Owner1:=PKeeper_67665C_Owner1(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner1<>nil then with Owner1^ do begin
 Value1:=(TObject(Owner1) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Text1:=editchar;
 Value2:=N004056C0_Pointer_AnsiString(Text1);
 if (Integer(Value2)<=0) then goto Missing;
 PField27C_Byte(Owner1)^.Value:=PField0_Byte(Text1)^.Value;
 end;
 Missing:
 ;
end;

{ procedure SetGUIElementEditFilter(index: Integer; const editchar: String) }
procedure SetGUIElementEditFilter(index:Integer;const editchar:AnsiString);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6766DC_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6766DC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Owner0.Field284:=editchar;
 Missing:
 ;
end;

{ procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean) }
procedure SetGUIElementEditMultiLineMode(index:Integer;amode:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_676718_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_676718_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Owner0.Field28C:=Byte(amode);
 Missing:
 ;
end;

{  function GetGUIElementEditMultiLineMode(index: Integer): Boolean }
function GetGUIElementEditMultiLineMode(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_676750_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_676750_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field28C;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{ procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer) }
procedure SetGUIElementMaxTextLength(index:Integer;maxlen:Integer);stdcall;
label Missing;
var Owner0:PKeeper_676788_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_676788_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 N005A7ACC_Void_Pointer_Integer(Owner0,maxlen);
 Missing:
 ;
end;

{ procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integer) }
procedure RegisterGUIShortcut(bignorefocus:Boolean;const name:AnsiString;const shortcut:AnsiString;const presstype:AnsiString;const executestate:AnsiString;tag:Integer);stdcall;
begin
 N007701F0_Void_Pointer_AnsiString_AnsiString_Pointer_AnsiString_AnsiString_Integer_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),shortcut,'SHIFT+CTRL+ALT+LBUTTON+RBUTTON+MBUTTON',N0076B750_Pointer_AnsiString(presstype),name,executestate,tag,bignorefocus);
 ;
end;

{  function GetRegisterGUIShortcut(const name: String): String }
function GetRegisterGUIShortcut(const name:AnsiString):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67682C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_67682C_Owner0(N00770440_Pointer_Pointer_AnsiString(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),name));
 if Owner0=nil then goto Missing;
 Result:=Owner0.Field8;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String; const shortcut: String; const signoreshift: String; const presstype: String; const executestate: String; tag: Integer) }
procedure RegisterGUIShortcutIgnoreShift(bignorefocus:Boolean;const name:AnsiString;const shortcut:AnsiString;const signoreshift:AnsiString;const presstype:AnsiString;const executestate:AnsiString;tag:Integer);stdcall;
begin
 N007701F0_Void_Pointer_AnsiString_AnsiString_Pointer_AnsiString_AnsiString_Integer_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),shortcut,signoreshift,N0076B750_Pointer_AnsiString(presstype),name,executestate,tag,bignorefocus);
 ;
end;

{ procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean) }
procedure SetGUIVisibleStretchBrushVisualizer(plhandle:Integer;busetarget:Boolean);stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:TBorrowed_Keeper_6769D0_Owner1;
begin
 Value0:=N007415A0_Boolean_Pointer_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(2));
 if (Value0) then goto Branch2;
 Owner1:=TBorrowed_Keeper_6769D0_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if (Owner1<>nil) then goto Missing;
 N00795CCC_Void_Pointer_Integer(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),0);
 goto Branch1;
 Missing:
 N00795D20_Void_Pointer(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value));
 Branch1:
 N00742A2C_Void_Pointer_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,busetarget);
 if Owner1=nil then goto Branch2;
 N00795E18_Void_Pointer_Pointer(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),Owner1.Field48);
 Branch2:
 ;
end;

{  function GetGUIElementStringTag(index: Integer): String }
function GetGUIElementStringTag(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_676B1C_Owner0;
begin
 Owner0:=TBorrowed_Keeper_676B1C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Result:=Owner0.FieldFC;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUIElementMaterial(index: Integer): String }
function GetGUIElementMaterial(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_677138_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_677138_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Result:=N0086C89C_AnsiString_Pointer(Owner0);
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: String) }
procedure SetGUIElementStateMaterial(index:Integer;const anormalmat:AnsiString;const ahovermat:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_677184_Owner0;Value1:Boolean;Owner2:PKeeper_677184_Owner2;
begin
 Owner0:=PKeeper_677184_Owner0(TM007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs).Invoke(index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_677184_Owner2(Owner0);
 TM005A7C44_Void_Pointer_AnsiString(Owner2).Invoke(anormalmat);
 TM005A7C14_Void_Pointer_AnsiString(Owner2).Invoke(ahovermat);
 Missing:
 ;
end;

{  function GetGUIElementStateNormalMaterial(index: Integer): String }
function GetGUIElementStateNormalMaterial(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6771CC_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6771CC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Result:=Owner0.Field268;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUIElementStateHoverMaterial(index: Integer): String }
function GetGUIElementStateHoverMaterial(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67721C_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67721C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A6CB4));
 if not (Value1) then goto Missing;
 Result:=Owner0.Field26C;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer) }
procedure SetGUIElementMaterialOffset(index:Integer;offsx:Integer;offsy:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67726C_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67726C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 PField25C_Integer(Owner0)^.Value:=offsx;
 PField260_Integer(Owner0)^.Value:=offsy;
 end;
 Missing:
 ;
end;

{  function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer }
function GetGUICmdButtonHandleByCmdIndex(cmdindex:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:TBorrowed_Keeper_6772C8_Owner1;Selected2:Pointer;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Owner1:=TBorrowed_Keeper_6772C8_Owner1(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0));
 Selected2:=N00869C40_Pointer_Pointer_Pointer(PField2B8_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,Owner1.Field14);
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GetGUICmdNameByCmdIndex(cmdindex: Integer): String }
function GetGUICmdNameByCmdIndex(cmdindex:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Result:=PFieldC_AnsiString(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String }
function GetGUICmdButtonNameByCmdIndex(cmdindex:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Result:=PField14_AnsiString(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean }
function GetGUICmdVisibleByCmdIndex(cmdindex:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Boolean;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Selected1:=PField19_Boolean(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{  function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean }
function GetGUICmdEnabledByCmdIndex(cmdindex:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Boolean;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Selected1:=PField18_Boolean(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{  function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String }
function GetGUICmdStateNameByCmdIndex(cmdindex:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Result:=PField48_AnsiString(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{  function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean }
function GetGUICmdStateRunByCmdIndex(cmdindex:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Boolean;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Selected1:=PField4C_Boolean(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String) }
procedure SetGUICmdStateNameByCmdIndex(cmdindex:Integer;const value:AnsiString);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=cmdindex;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 PField48_AnsiString(N00849334_Pointer_Pointer_Integer(PFieldF4_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value:=value;
 Missing:
 ;
end;

{  function GetGUIElementEnabled(index: Integer): Boolean }
function GetGUIElementEnabled(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6775F4_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Owner0:=TBorrowed_Keeper_6775F4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field284;
 goto Branch1;
 Missing:
 Selected2:=False;
 Branch1:
 Result:=Selected2;
 ;
end;

{ procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean) }
procedure SetGUIElementHoverEnabled(index:Integer;value:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_677BFC_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_677BFC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value1) then goto Missing;
 Owner0.Field2A4:=Byte(value);
 Missing:
 ;
end;

{  function GetGUIElementHoverEnabled(index: Integer): Boolean }
function GetGUIElementHoverEnabled(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_677E64_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_677E64_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field2A4;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{  function GetGUIElementButtonStyle(index: Integer): String }
function GetGUIElementButtonStyle(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_677ED8_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_677ED8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value1) then goto Missing;
 Result:=N0057D968_AnsiString_Byte(Owner0.Field2A5);
 goto Branch1;
 Missing:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch1:
 ;
end;

{ procedure SetGUIElementChecked(index: Integer; const avalue: Boolean) }
procedure SetGUIElementChecked(index:Integer;avalue:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_677F28_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_677F28_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value1) then goto Missing;
 Owner0.Field2A6:=Byte(avalue);
 Missing:
 ;
end;

{  function GetGUIElementChecked(index: Integer): Boolean }
function GetGUIElementChecked(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_677F60_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_677F60_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_0057D4EC));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field2A6;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{ procedure SetGUIScrollBarPosition(index: Integer; apos: Float) }
procedure SetGUIScrollBarPosition(index:Integer;apos:Single);stdcall;
label Missing;
var Owner0:PKeeper_6782A0_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_6782A0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A7CC0));
 if not (Value1) then goto Missing;
 N005A8C70_Void_Pointer_Single(Owner0,apos);
 Missing:
 ;
end;

{  function GetGUIScrollBarPosition(index: Integer): Float }
function GetGUIScrollBarPosition(index:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6782D8_Owner0;Value1:Boolean;ResultBits:Integer absolute Result;
begin
 Owner0:=PKeeper_6782D8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A7CC0));
 if not (Value1) then goto Missing;
 Result:=N005A8C14_Single_Pointer(Owner0);
 goto Branch1;
 Missing:
 ResultBits:=0;
 Branch1:
 ;
end;

{ procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float) }
procedure SetGUIScrollBarAutoScrollSpeed(index:Integer;aspeed:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_67831C_Owner0;Value1:Boolean;Bits1:Integer absolute aspeed;
begin
 Owner0:=TBorrowed_Keeper_67831C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A7CC0));
 if not (Value1) then goto Missing;
 Owner0.Field294:=Bits1;
 Missing:
 ;
end;

{  function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float }
function GetGUIScrollBarAutoScrollSpeed(index:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_678354_Owner0;Value1:Boolean;ResultBits:Integer absolute Result;
begin
 Owner0:=TBorrowed_Keeper_678354_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A7CC0));
 if not (Value1) then goto Missing;
 ResultBits:=Owner0.Field294;
 goto Branch1;
 Missing:
 ResultBits:=0;
 Branch1:
 ;
end;

{  function GetGUIElementVScroll(index: Integer): Integer }
function GetGUIElementVScroll(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_678398_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_678398_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A8E28));
 if not (Value1) then goto Missing;
 Selected2:=N005A9D8C_Pointer_Pointer(Owner0);
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GetGUIElementHScroll(index: Integer): Integer }
function GetGUIElementHScroll(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6783D0_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_6783D0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A8E28));
 if not (Value1) then goto Missing;
 Selected2:=N005A9D1C_Pointer_Pointer(Owner0);
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GetGUIElementAllowScroll(index: Integer): Boolean }
function GetGUIElementAllowScroll(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if (Value0=nil) then goto Missing;
 if (Value0=nil) then goto Missing;
 Result:=PFieldC5_Boolean(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=Boolean(Byte(1));
 Branch1:
 ;
end;

{ procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean) }
procedure SetGUIScrollEnabled(index:Integer;enabled:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_678458_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_678458_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A8E28));
 if not (Value1) then goto Missing;
 Owner0.Field278:=Byte(enabled);
 Missing:
 ;
end;

{  function GetGUIScrollEnabled(index: Integer): Boolean }
function GetGUIScrollEnabled(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_678490_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_678490_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005A8E28));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field278;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{  function GetGUIElementZOrder(index: Integer): Integer }
function GetGUIElementZOrder(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index);
 if (Value0=nil) then goto Missing;
 if (PField58_Cardinal(Value0)^.Value=0) then goto Missing;
 Selected1:=N004CB730_Pointer_Pointer(Value0);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function GetGUIElementFadeStarted(index: Integer): Boolean }
function GetGUIElementFadeStarted(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_678728_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_678728_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867804));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field248;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{ procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float) }
procedure GetCurrentMouseWorldCoord(var arayx:Single;var arayy:Single;var arayz:Single);stdcall;
var Bits0:Integer absolute arayx;Bits1:Integer absolute arayy;
begin
 Bits0:=PFieldC4_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 Bits1:=PFieldCC_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 arayz:=-(PFieldC8_Single(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 ;
end;

{  function GetGUIMinimapUnderMouse:Boolean }
function GetGUIMinimapUnderMouse():Boolean;stdcall;
var Data0:TBorrowed_67883C_Data0;
begin
 Data0:=TBorrowed_67883C_Data0(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
 Result:=N0076C7F0_Boolean_Pointer_Pointer_Pointer(Data0,Data0.Field368,Data0.Field36C);
 ;
end;

{ procedure GUIInvalidateChildrenPositions(aindex: Integer) }
procedure GUIInvalidateChildrenPositions(aindex:Integer);stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex);
 if (Value0=nil) then goto Missing;
 N008698CC_Void_Pointer(Value0);
 goto Branch1;
 Missing:
 N008698CC_Void_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
 Branch1:
 ;
end;

{ procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer) }
procedure SetGUIElementBackgroundSideOffset(aindex:Integer;offset:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6789F0_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6789F0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F6E24));
 if not (Value1) then goto Missing;
 Owner0.Field1AC:=offset;
 Missing:
 ;
end;

{ procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer) }
procedure SetGUIElementBackgroundCornerOffset(aindex:Integer;offset:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_678A28_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_678A28_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F6E24));
 if not (Value1) then goto Missing;
 Owner0.Field1B0:=offset;
 Missing:
 ;
end;

{ procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float) }
procedure GetGUIElementBackgroundTextureOffset(aindex:Integer;var left:Single;var right:Single;var top:Single;var bottom:Single;var tilex:Single;var tiley:Single);stdcall;
label Missing;
var Owner0:PKeeper_678ADC_Owner0;Value1:Boolean;Bits1:Integer absolute left;Bits2:Integer absolute right;Bits3:Integer absolute top;Bits4:Integer absolute bottom;Bits5:Integer absolute tilex;Bits6:Integer absolute tiley;
begin
 Owner0:=PKeeper_678ADC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F6E24));
 if not (Value1) then goto Missing;
 Bits1:=PField1B4_Integer(Owner0)^.Value;
 Bits2:=PField1B8_Integer(Owner0)^.Value;
 Bits3:=PField1BC_Integer(Owner0)^.Value;
 Bits4:=PField1C0_Integer(Owner0)^.Value;
 Bits5:=PField1C4_Integer(Owner0)^.Value;
 Bits6:=PField1C8_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure GUISetGroupDataViewerMatName(const matname:String) }
procedure GUISetGroupDataViewerMatName(const matname:AnsiString);stdcall;
var Owner0:PKeeper_678B50_Owner0;
begin
 Owner0:=PKeeper_678B50_Owner0(N00870AE0_Pointer_Pointer_AnsiString(PFieldB0_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,matname));
 PFieldC8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Owner0;
 ;
end;

{ procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer) }
procedure GUIDeleteGroupDataViewerFixed(agrhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_678E28_Owner0;
begin
 Owner0:=PKeeper_678E28_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_678E28_Owner0(N005D715C_Pointer_Pointer_Pointer(PFieldAC_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Owner0));
 if (Integer(Owner0)<0) then goto Missing;
 N004260DC_Void_Pointer_Pointer(PFieldAC_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Owner0);
 Missing:
 ;
end;

{ procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer) }
procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6790A4_Owner0;
begin
 Owner0:=PKeeper_6790A4_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle));
 if (PFieldF8_Cardinal(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value=0) then goto Missing;
 N005D8970_Void_Pointer_Pointer(PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Owner0);
 Missing:
 ;
end;

{ procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer) }
procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6790F8_Owner0;
begin
 Owner0:=PKeeper_6790F8_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agrhandle));
 if (PFieldF8_Cardinal(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value=0) then goto Missing;
 N005D89A0_Void_Pointer_Pointer(PFieldF8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,Owner0);
 Missing:
 ;
end;

{ procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean) }
procedure SetGUIListBoxWideMode(index:Integer;amode:Boolean);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6794D0_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6794D0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_6794D0_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5F04_Void_Pointer_Boolean(Owner0,amode);
 Branch1:
 ;
end;

{  function GetGUIListBoxWideMode(index: Integer): Boolean }
function GetGUIListBoxWideMode(index:Integer):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_679524_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679524_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679524_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=Owner0.Field2B4;
 Result:=Selected3;
 goto Branch2;
 Branch1:
 Selected3:=False;
 Result:=Selected3;
 Branch2:
 ;
end;

{ procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String) }
procedure SetGUIListBoxSelectedMaterialName(index:Integer;const amaterial:AnsiString);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_679578_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679578_Owner0(TM007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs).Invoke(index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679578_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 PReceiver268_M004EF2C0_Void_Pointer_AnsiString(Owner0)^.Value.Invoke(amaterial);
 Branch1:
 ;
end;

{ procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String) }
procedure SetGUIListBoxScrollerMaterialName(index:Integer;const amaterial:AnsiString);stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6795D0_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=PKeeper_6795D0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=PKeeper_6795D0_Owner0(PField268_Pointer(Owner0)^.Value);
 end;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 TDispatch158_Void_AnsiString(PField2A8_Pointer(Owner0)^.Value).Invoke(amaterial);
 Branch1:
 ;
end;

{ procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String) }
procedure SetGUIListBoxMouseTrackMaterialName(index:Integer;const amaterial:AnsiString);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67962C_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67962C_Owner0(TM007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs).Invoke(index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67962C_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 PReceiver26C_M004EF2C0_Void_Pointer_AnsiString(Owner0)^.Value.Invoke(amaterial);
 Branch1:
 ;
end;

{  function GetGUIListBoxItemsCount(index: Integer): Integer }
function GetGUIListBoxItemsCount(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_6796F8_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=TBorrowed_Keeper_6796F8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_6796F8_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=N005F5AE4_Pointer_Pointer(Owner0);
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{ procedure GUIListBoxClear(index: Integer) }
procedure GUIListBoxClear(index:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67974C_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67974C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67974C_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5848_Void_Pointer(Owner0);
 Branch1:
 ;
end;

{ procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer) }
procedure GUIListBoxAddItem(index:Integer;const avalue:AnsiString;atag:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_679828_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679828_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679828_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5728_Void_Pointer_AnsiString_Integer(Owner0,avalue,atag);
 Branch1:
 ;
end;

{ procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer) }
procedure GUIListBoxDeleteItem(index:Integer;aitemindex:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6799C0_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6799C0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_6799C0_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5898_Void_Pointer_Integer(Owner0,aitemindex);
 Branch1:
 ;
end;

{ procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String) }
procedure SetGUIListBoxItemValue(index:Integer;aitemindex:Integer;const aitemvalue:AnsiString);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_679AA4_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679AA4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679AA4_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5DB4_Void_Pointer_Integer_AnsiString(Owner0,aitemindex,aitemvalue);
 Branch1:
 ;
end;

{  function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String }
function GetGUIListBoxItemValue(index:Integer;aitemindex:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_679B6C_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679B6C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679B6C_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Result:=N005F5968_AnsiString_Pointer_Integer(Owner0,aitemindex);
 goto Branch2;
 Branch1:
 Result:=PField0_AnsiString(NativeSlot_008FC930)^.Value;
 Branch2:
 ;
end;

{ procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer) }
procedure SetGUIListBoxItemTag(index:Integer;aitemindex:Integer;aitemtag:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_679C98_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679C98_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679C98_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5EBC_Void_Pointer_Integer_Integer(Owner0,aitemindex,aitemtag);
 Branch1:
 ;
end;

{  function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer }
function GetGUIListBoxItemTag(index:Integer;aitemindex:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_679CF0_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=TBorrowed_Keeper_679CF0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679CF0_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=N005F5AA0_Pointer_Pointer_Integer(Owner0,aitemindex);
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{ procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer) }
procedure SetGUIListBoxTopIndex(index:Integer;aitemindex:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_679D48_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679D48_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679D48_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5674_Void_Pointer_Integer(Owner0,aitemindex);
 Branch1:
 ;
end;

{  function GetGUIListBoxTopIndex(index: Integer): Integer }
function GetGUIListBoxTopIndex(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_679D9C_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=TBorrowed_Keeper_679D9C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679D9C_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=Owner0.Field278;
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{  function GetGUIListBoxItemIndex(index: Integer): Integer }
function GetGUIListBoxItemIndex(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_679EF0_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679EF0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679EF0_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Result:=Owner0.Field280;
 goto Branch2;
 Branch1:
 Result:=-1;
 Branch2:
 ;
end;

{  function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer }
function GetGUIListBoxItemIndexOfValue(index:Integer;const avalue:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_679F44_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_679F44_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_679F44_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Result:=N005F5CA8_Integer_Pointer_AnsiString(Owner0,avalue);
 goto Branch2;
 Branch1:
 Result:=-1;
 Branch2:
 ;
end;

{  function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer }
function GetGUIListBoxItemIndexOfWideValue(index:Integer;arg:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Input0:Integer;Owner1:TBorrowed_Keeper_679F9C_Owner1;Value1:Boolean;Owner3:PKeeper_679F9C_Owner3;Value3:Boolean;
begin
 Input0:=arg;
 Owner1:=TBorrowed_Keeper_679F9C_Owner1(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner1<>nil then with Owner1 do begin
 Value1:=(TObject(Owner1) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner1:=TBorrowed_Keeper_679F9C_Owner1(Owner1.Field268);
 end;
 Missing:
 Owner3:=PKeeper_679F9C_Owner3(N004A6E54_Pointer_Integer_Integer_Integer(Input0,0,255));
 if (Owner1=nil) then goto Branch1;
 Value3:=(TObject(Owner1) is TClass(NativeSlot_005F4458));
 if not (Value3) then goto Branch1;
 Result:=N005F5D1C_Integer_Pointer_Pointer(Owner1,PIndexPointer(NativeSlot_008FC6D8)^[Integer(Owner3)]);
 goto Branch2;
 Branch1:
 Result:=-1;
 Branch2:
 ;
end;

{  function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer }
function GetGUIListBoxItemIndexOfTag(index:Integer;atag:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_67A010_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A010_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A010_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Result:=N005F5D90_Integer_Pointer_Integer(Owner0,atag);
 goto Branch2;
 Branch1:
 Result:=-1;
 Branch2:
 ;
end;

{ procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean) }
procedure SetGUIComboBoxDropDown(index:Integer;adropdown:Boolean);stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67A068_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67A068_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Branch1;
 if (adropdown=False) then goto Missing;
 N005F62C0_Void_Pointer(Owner0);
 goto Branch1;
 Missing:
 N005F629C_Void_Pointer(Owner0);
 end;
 Branch1:
 ;
end;

{  function GetGUIComboBoxDropDown(index: Integer): Boolean }
function GetGUIComboBoxDropDown(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67A0AC_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_67A0AC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Selected2:=N005F6390_Pointer_Pointer(Owner0);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{ procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer) }
procedure SetGUIListBoxRowHeight(index:Integer;arowheight:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A0E4_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A0E4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A0E4_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F565C_Void_Pointer_Integer(Owner0,arowheight);
 Branch1:
 ;
end;

{  function GetGUIListBoxRowHeight(index: Integer): Integer }
function GetGUIListBoxRowHeight(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_67A138_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A138_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A138_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Result:=Owner0.Field27C;
 goto Branch2;
 Branch1:
 Result:=1;
 Branch2:
 ;
end;

{ procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer) }
procedure SetGUIListBoxVisibleRows(index:Integer;avisiblerows:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A190_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A190_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A190_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F5608_Void_Pointer_Integer(Owner0,avisiblerows);
 Branch1:
 ;
end;

{  function GetGUIListBoxVisibleRows(index: Integer): Integer }
function GetGUIListBoxVisibleRows(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_67A1E4_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A1E4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A1E4_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Result:=Owner0.Field274;
 goto Branch2;
 Branch1:
 Result:=1;
 Branch2:
 ;
end;

{  function GetGUIComboBoxListBoxHandle(index: Integer): Integer }
function GetGUIComboBoxListBoxHandle(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_67A23C_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=PKeeper_67A23C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=PKeeper_67A23C_Owner0(PField268_Pointer(Owner0)^.Value);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=Owner0;
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{  function GetGUIListBoxComboBoxHandle(index: Integer): Integer }
function GetGUIListBoxComboBoxHandle(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_67A28C_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=PKeeper_67A28C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value1) then goto Missing;
 Owner0:=PKeeper_67A28C_Owner0(PField2AC_Pointer(Owner0)^.Value);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value2) then goto Branch1;
 Selected3:=Owner0;
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{  function GetGUIListBoxScrollerHandle(index: Integer): Integer }
function GetGUIListBoxScrollerHandle(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_67A2DC_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=TBorrowed_Keeper_67A2DC_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A2DC_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=Owner0.Field2A8;
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{ procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer) }
procedure SetGUIListBoxMouseTrack(index:Integer;atrack:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A330_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A330_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A330_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Owner0.Field290:=atrack;
 Branch1:
 ;
end;

{  function GetGUIListBoxTabsCount(index: Integer): Integer }
function GetGUIListBoxTabsCount(index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_67A558_Owner0;Value1:Boolean;Value2:Boolean;Selected3:Pointer;
begin
 Owner0:=TBorrowed_Keeper_67A558_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A558_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 Selected3:=N005F616C_Pointer_Pointer(Owner0);
 Result:=Integer(Selected3);
 goto Branch2;
 Branch1:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch2:
 ;
end;

{ procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer) }
procedure DeleteGUIListBoxTab(index:Integer;atabindex:Integer);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A6E4_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67A6E4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F4650));
 if not (Value1) then goto Missing;
 Owner0:=TBorrowed_Keeper_67A6E4_Owner0(Owner0.Field268);
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F4458));
 if not (Value2) then goto Branch1;
 N005F6134_Void_Pointer_Integer(Owner0,atabindex);
 Branch1:
 ;
end;

{ procedure GUIPageControlRemovePage(aindex: Integer; const sname: String) }
procedure GUIPageControlRemovePage(aindex:Integer;const sname:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_67A780_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67A780_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F67AC));
 if not (Value1) then goto Missing;
 N005F6AB0_Void_Pointer_AnsiString(Owner0,sname);
 Missing:
 ;
end;

{  function GetGUIPageControlActivePage(aindex: Integer): Integer }
function GetGUIPageControlActivePage(aindex:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67A7B8_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_67A7B8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F67AC));
 if not (Value1) then goto Missing;
 Selected2:=N005F6AE4_Pointer_Pointer(Owner0);
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{ procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String) }
procedure SetGUIPageControlActivePageByName(aindex:Integer;const spagename:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_67A7F0_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67A7F0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F67AC));
 if not (Value1) then goto Missing;
 N005F6B10_Void_Pointer_AnsiString(Owner0,spagename);
 Missing:
 ;
end;

{ procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer) }
procedure SetGUIPageControlActivePage(aindex:Integer;apageindex:Integer);stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67A828_Owner0;Owner1:PKeeper_67A828_Owner1;Value2:Boolean;Value3:Boolean;
begin
 Owner0:=PKeeper_67A828_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 Owner1:=PKeeper_67A828_Owner1(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,apageindex));
 if Owner0<>nil then with Owner0^ do begin
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F67AC));
 if not (Value2) then goto Branch1;
 if Owner1<>nil then with Owner1^ do begin
 Value3:=(TObject(Owner1) is TClass(NativeSlot_005F659C));
 if not (Value3) then goto Branch1;
 end;
 Missing:
 N005F6AF0_Void_Pointer_Pointer(Owner0,Owner1);
 end;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDReset(aindex: Integer) }
procedure SetGUIGroupHUDReset(aindex:Integer);stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67A884_Owner0;Value1:Boolean;Value2:Boolean;
begin
 Owner0:=PKeeper_67A884_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3BF8_Void_Pointer(Owner0);
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 N005F3178_Void_Pointer(Owner0);
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMinDistance(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A930_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67A930_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field190:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field198:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMidDistance(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A988_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67A988_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field18C:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field194:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMaxDistance(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67A9E0_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67A9E0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field198:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field1A0:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMaxScaleDistance(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67AA38_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67AA38_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field1A0:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field1A8:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMinScaleDistance(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67AA90_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67AA90_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field19C:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field1A4:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMinScale(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67AAE8_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67AAE8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field1AC:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field1B4:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDMaxScale(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67AB40_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67AB40_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field1A8:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field1B0:=Bits1;
 Branch1:
 ;
end;

{ procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float) }
procedure SetGUIGroupHUDTerrainOffset(aindex:Integer;avalue:Single);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67ABF0_Owner0;Value1:Boolean;Value2:Boolean;Bits1:Integer absolute avalue;
begin
 Owner0:=TBorrowed_Keeper_67ABF0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Owner0.Field194:=Bits1;
 goto Branch1;
 Missing:
 if (Owner0=nil) then goto Branch1;
 Value2:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value2) then goto Branch1;
 Owner0.Field19C:=Bits1;
 Branch1:
 ;
end;

{  function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer }
function GetGUIGroupHUDCollectionItemByGroup(aindex:Integer;agroup:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67AC48_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_67AC48_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Selected2:=N005F3B58_Pointer_Pointer_Pointer(Owner0,N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agroup));
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer }
function GUIGroupHUDCollectionAddGroup(aindex:Integer;agroup:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67AC90_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_67AC90_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Selected2:=N005F391C_Pointer_Pointer_Pointer(Owner0,N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agroup));
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{ procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer) }
procedure GUIGroupHUDCollectionDeleteGroup(aindex:Integer;agroup:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67ACD8_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67ACD8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3A94_Void_Pointer_Pointer(Owner0,N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,agroup));
 Missing:
 ;
end;

{ procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer) }
procedure GUIGroupHUDCollectionDeletePlayer(aindex:Integer;aplayer:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AD1C_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AD1C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3AAC_Void_Pointer_Pointer(Owner0,N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aplayer));
 Missing:
 ;
end;

{  function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer }
function GetGUIGroupHUDCollectionItemByGameObject(aindex:Integer;agameobject:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_67AD94_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=PKeeper_67AD94_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Selected2:=N005F3BA8_Pointer_Pointer_Integer(Owner0,agameobject);
 Result:=Integer(Selected2);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{  function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer }
function GUIGroupHUDCollectionAddGameObject(aindex:Integer;agameobject:Integer):Integer;stdcall;
label Missing;
var Owner0:PKeeper_67ADD0_Owner0;Value1:Boolean;Value2:Integer;
begin
 Owner0:=PKeeper_67ADD0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 Value2:=N005F39D8_Integer_Pointer_Integer(Owner0,agameobject);
 Missing:
 Result:=Value2;
 ;
end;

{ procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer) }
procedure GUIGroupHUDCollectionDeleteGameObject(aindex:Integer;agameobject:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AE10_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AE10_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3B40_Void_Pointer_Integer(Owner0,agameobject);
 Missing:
 ;
end;

{ procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean) }
procedure SetGUIGroupHUDEnabled(aindex:Integer;avalue:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_67AE48_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67AE48_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2D94));
 if not (Value1) then goto Missing;
 Owner0.Field1B8:=Byte(avalue);
 Missing:
 ;
end;

{ procedure GUIGroupHUDRestrictLinesClear(aindex: Integer) }
procedure GUIGroupHUDRestrictLinesClear(aindex:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AE80_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AE80_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3D64_Void_Pointer(Owner0);
 Missing:
 ;
end;

{ procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer) }
procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex:Integer;x1:Integer;x2:Integer;y:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AEB4_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AEB4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3C54_Void_Pointer_Integer_Integer_Integer(Owner0,x1,x2,y);
 Missing:
 ;
end;

{ procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer) }
procedure SetGUIGroupHUDRestrictLinesAddTop(aindex:Integer;x1:Integer;x2:Integer;y:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AEF4_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AEF4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3D20_Void_Pointer_Integer_Integer_Integer(Owner0,x1,x2,y);
 Missing:
 ;
end;

{ procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer) }
procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex:Integer;y1:Integer;y2:Integer;x:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AF34_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AF34_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3C98_Void_Pointer_Integer_Integer_Integer(Owner0,y1,y2,x);
 Missing:
 ;
end;

{ procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer) }
procedure SetGUIGroupHUDRestrictLinesAddRight(aindex:Integer;y1:Integer;y2:Integer;x:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67AF74_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67AF74_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,aindex));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_005F2F54));
 if not (Value1) then goto Missing;
 N005F3CDC_Void_Pointer_Integer_Integer_Integer(Owner0,y1,y2,x);
 Missing:
 ;
end;

{ function  GetGUIDeltaTime:Float }
function GetGUIDeltaTime():Single;stdcall;
begin
 Result:=PFieldD8_Double(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 ;
end;

{  function GetLastCreateSnapShotFileName: String }
function GetLastCreateSnapShotFileName():AnsiString;stdcall;
begin
 Result:=AnsiString(NativeSlot_008FA3B0);
 ;
end;

{ procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float) }
procedure GUISetupDataViewerZone(raycastenabled:Boolean;size:Single;offset:Single;step:Single);stdcall;
var Bits1:Integer absolute size;Bits2:Integer absolute offset;Bits3:Integer absolute step;
begin
 PField1C_Byte(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=Byte(raycastenabled);
 PField20_Integer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=Bits1;
 PField24_Integer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=Bits2;
 PField28_Integer(PFieldB8_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=Bits3;
 ;
end;

{ procedure GUIPrepareLoad }
procedure GUIPrepareLoad();stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N004BFA1C_Pointer_NoArgs;
 if (Value0=nil) then goto Missing;
 TDispatchE4_Void_NoArgs(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)).Invoke;
 Missing:
 ;
end;

{  function GetGUICursorIndexByName(const cursor: String): Integer }
function GetGUICursorIndexByName(const cursor:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N005A6908_Pointer_Pointer_AnsiString(PFieldF0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,cursor);
 if (Value0=nil) then goto Missing;
 Result:=PFieldC_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure GUIDelayExecuteState(const state: String; const time: Float) }
procedure GUIDelayExecuteState(const state:AnsiString;time:Single);stdcall;
begin
 N00770FF8_Void_Pointer_AnsiString_Integer_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),state,0,time);
 ;
end;

{  function GetGUIDelayExecuteState: String }
function GetGUIDelayExecuteState():AnsiString;stdcall;
begin
 Result:=N007712AC_AnsiString_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
 ;
end;

{ procedure GUIAddDelayState(const state: String; unique, first: Boolean) }
procedure GUIAddDelayState(const state:AnsiString;unique:Boolean;first:Boolean);stdcall;
begin
 N00770D44_Void_Pointer_AnsiString_Boolean_Boolean(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),state,unique,first);
 ;
end;

{ procedure GUIElementInternalMouseMove(index: Integer) }
procedure GUIElementInternalMouseMove(index:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67CA44_Owner0;
begin
 Owner0:=PKeeper_67CA44_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 TDispatch124_Void_Pointer_Byte_Pointer_Pointer(Owner0).Invoke(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value,NativeData_0067CAA0_Byte,PField368_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,PField36C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 Missing:
 ;
end;

{ procedure GUIInternalMouseEnter(index: Integer) }
procedure GUIInternalMouseEnter(index:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67CAA4_Owner0;
begin
 Owner0:=PKeeper_67CAA4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 N0086AA58_Void_Pointer_Byte_Pointer_Pointer(Owner0,NativeData_0067CAF4_Byte,PField368_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,PField36C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 Missing:
 ;
end;

{ procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float) }
procedure GetGUIElementColorAttention(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
label Missing;
var Owner0:PKeeper_67CFE4_Owner0;Value1:Boolean;Bits1:Integer absolute r;Bits2:Integer absolute g;Bits3:Integer absolute b;Bits4:Integer absolute a;
begin
 Owner0:=PKeeper_67CFE4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Bits1:=PField1CC_Integer(Owner0)^.Value;
 Bits2:=PField1D0_Integer(Owner0)^.Value;
 Bits3:=PField1D4_Integer(Owner0)^.Value;
 Bits4:=PField1D8_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float) }
procedure GetGUIElementColorInfo(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
label Missing;
var Owner0:PKeeper_67D040_Owner0;Value1:Boolean;Bits1:Integer absolute r;Bits2:Integer absolute g;Bits3:Integer absolute b;Bits4:Integer absolute a;
begin
 Owner0:=PKeeper_67D040_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Bits1:=PField1DC_Integer(Owner0)^.Value;
 Bits2:=PField1E0_Integer(Owner0)^.Value;
 Bits3:=PField1E4_Integer(Owner0)^.Value;
 Bits4:=PField1E8_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float) }
procedure GetGUIElementColorExtraInfo(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
label Missing;
var Owner0:PKeeper_67D09C_Owner0;Value1:Boolean;Bits1:Integer absolute r;Bits2:Integer absolute g;Bits3:Integer absolute b;Bits4:Integer absolute a;
begin
 Owner0:=PKeeper_67D09C_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Bits1:=PField1EC_Integer(Owner0)^.Value;
 Bits2:=PField1F0_Integer(Owner0)^.Value;
 Bits3:=PField1F4_Integer(Owner0)^.Value;
 Bits4:=PField1F8_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float) }
procedure GetGUIElementColorWarning(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
label Missing;
var Owner0:PKeeper_67D0F8_Owner0;Value1:Boolean;Bits1:Integer absolute r;Bits2:Integer absolute g;Bits3:Integer absolute b;Bits4:Integer absolute a;
begin
 Owner0:=PKeeper_67D0F8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Bits1:=PField1FC_Integer(Owner0)^.Value;
 Bits2:=PField200_Integer(Owner0)^.Value;
 Bits3:=PField204_Integer(Owner0)^.Value;
 Bits4:=PField208_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float) }
procedure GetGUIElementColor(index:Integer;var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
label Missing;
var Owner0:PKeeper_67D154_Owner0;Value1:Boolean;Bits1:Integer absolute r;Bits2:Integer absolute g;Bits3:Integer absolute b;Bits4:Integer absolute a;
begin
 Owner0:=PKeeper_67D154_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Bits1:=PField19C_Integer(Owner0)^.Value;
 Bits2:=PField1A0_Integer(Owner0)^.Value;
 Bits3:=PField1A4_Integer(Owner0)^.Value;
 Bits4:=PField1A8_Integer(Owner0)^.Value;
 end;
 Missing:
 ;
end;

{ procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean) }
procedure SetGUIElementTextFormatted(index:Integer;formatted:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_67D1B0_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67D1B0_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Owner0.Field1C9:=Byte(formatted);
 Missing:
 ;
end;

{  function GetGUIElementTextFormatted(index: Integer): Boolean }
function GetGUIElementTextFormatted(index:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_67D1E8_Owner0;Value1:Boolean;Selected2:Boolean;
begin
 Owner0:=TBorrowed_Keeper_67D1E8_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00867434));
 if not (Value1) then goto Missing;
 Selected2:=Owner0.Field1C9;
 Result:=Selected2;
 goto Branch1;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{  function GetFormatFontFamilyIndexByStyle(const fontname: String; const style: String): Integer }
function GetFormatFontFamilyIndexByStyle(const fontname:AnsiString;const style:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:TBorrowed_67D2E8_Value0;
begin
 Value0:=TBorrowed_67D2E8_Value0(N005A4734_Pointer_Pointer_AnsiString(PField26C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,fontname));
 if (Value0=nil) then goto Missing;
 Result:=N0053D0F0_Integer_Pointer_AnsiString(Value0.FieldC,style);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function FormatTagCount(const val: String; tag: String): Integer }
function FormatTagCount(const val:AnsiString;tag:AnsiString):Integer;stdcall;
var Value0:Integer;
begin
 Value0:=N0053BAAC_Integer_AnsiString_AnsiString(val,tag);
 Result:=Value0;
 ;
end;

{  function FormatGetJustTextWithoutTags(const val: String; tag: String): String }
function FormatGetJustTextWithoutTags(const val:AnsiString;tag:AnsiString):AnsiString;stdcall;
begin
 Result:=N0053BD6C_AnsiString_AnsiString_AnsiString(val,tag);
 ;
end;

{  function FormatIsHexString(hex: String): Boolean }
function FormatIsHexString(hex:AnsiString):Boolean;stdcall;
var Value0:Boolean;
begin
 Value0:=N0089A8E8_Boolean_AnsiString(hex);
 Result:=Value0;
 ;
end;

{  function GUIElementIsDelayTimeFree(index: Integer): Boolean }
function GUIElementIsDelayTimeFree(index:Integer):Boolean;stdcall;
label Missing;
var Owner0:PKeeper_67DB38_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_67DB38_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 Value1:=N00770CB4_Boolean_Pointer_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Owner0);
 Missing:
 Result:=Value1;
 ;
end;

{  function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq: Boolean): Integer }
function GUIDelayTimeExecAdd(const state:AnsiString;time:Single;uniq:Boolean):Integer;stdcall;
begin
 Result:=N00770FF8_Integer_Pointer_AnsiString_Boolean_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),state,uniq,time);
 ;
end;

{ procedure GUIResetFonts }
procedure GUIResetFonts();stdcall;
begin
 N0076C728_Void_Pointer_Integer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),0);
 ;
end;

{ procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer) }
procedure GUIGetCursorPos(var screenx:Integer;var screeny:Integer);stdcall;
var Vector0:TVector2;Vector0Bits:TVector3Bits absolute Vector0;
begin
 N0057A980_Void_Pointer(@Vector0);
 screenx:=Vector0Bits.X;
 screeny:=Vector0Bits.Y;
 ;
end;

{  function GetGUIClipboardAsText: String }
function GetGUIClipboardAsText():AnsiString;stdcall;
begin
 Result:=N004462E8_AnsiString_Pointer(N004467D4_Pointer_NoArgs);
 ;
end;

{ procedure SetGUIClipboardAsText(const v: String) }
procedure SetGUIClipboardAsText(const v:AnsiString);stdcall;
begin
 N00446368_Void_Pointer_AnsiString(N004467D4_Pointer_NoArgs,v);
 ;
end;
end.
