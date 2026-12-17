unit XDScriptGUI;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, OSWGui, XDMScript, XGui, XManager, XMap, XRenderer, XResource, OSWMisc, OSWScene, XButton, XEditControl, XGroupDataViewer, XGroupGUI, XGuiBackground, XGuiLayer, XGuiPageControl, XGuiScroll, XMiniMap, XProject, XStateMachine, OSWGeometry, XCmd, XGuiComboBox, XProgressBarCollection, Classes, OSWBitmapFont, OSWSpaceText, SysUtils, XDScriptMisc, XFont, XWideFont;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $665CC8

procedure DScriptSetGUIValue(const key: AnsiString; const value: AnsiString); stdcall; // @addr $673EA0
function DScriptGetGUIValue(const key: AnsiString): AnsiString; stdcall; // @addr $673EC8 @ida "void __stdcall $name(char **a_Result, char * a_key);"
procedure DScriptSetGUIIntValue(const key: AnsiString; value: Integer); stdcall; // @addr $673EF0
function DScriptGetGUIIntValue(const key: AnsiString): Integer; stdcall; // @addr $673F18
procedure DScriptSetGUIFloatValue(const key: AnsiString; value: Single); stdcall; // @addr $673F3C
function DScriptGetGUIFloatValue(const key: AnsiString): Single; stdcall; // @addr $673F64
function DScriptGetGUIBoolValue(const key: AnsiString): Boolean; stdcall; // @addr $673F90
procedure DScriptSetGUIBoolValue(const key: AnsiString; value: Boolean); stdcall; // @addr $673FB4
procedure DScriptSetGUIValueInd(index: Integer; const value: AnsiString); stdcall; // @addr $673FDC
function DScriptGetGUIValueInd(index: Integer): AnsiString; stdcall; // @addr $674004 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGUIIntValueInd(index: Integer): Integer; stdcall; // @addr $67402C
procedure DScriptSetGUIIntValueInd(index: Integer; value: Integer); stdcall; // @addr $674050
function DScriptGetGUIFloatValueInd(index: Integer): Single; stdcall; // @addr $674078
procedure DScriptSetGUIFloatValueInd(index: Integer; value: Single); stdcall; // @addr $6740A4
function DScriptGetGUIBoolValueInd(index: Integer): Boolean; stdcall; // @addr $6740CC
procedure DScriptSetGUIBoolValueInd(index: Integer; value: Boolean); stdcall; // @addr $6740F0
procedure DScriptGUIExecuteState(const state: AnsiString); stdcall; // @addr $674118
function DScriptGetGUIBaseControlVisible: Boolean; stdcall; // @addr $67413C
procedure DScriptSetGUIBaseControlVisible(visible: Boolean); stdcall; // @addr $674150
procedure DScriptGUIBaseControlClear; stdcall; // @addr $67416C
procedure DScriptGUIClearElements; stdcall; // @addr $674194
procedure DScriptGUIDelayClearElements; stdcall; // @addr $6741A8
function DScriptGetGUIElementParentByIndex(aindex: Integer): Integer; stdcall; // @addr $6741BC
function DScriptGetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer; stdcall; // @addr $674200
function DScriptGetGUIElementChildrenCount(ahandle: Integer): Integer; stdcall; // @addr $6741DC
function DScriptAddNewElementTop(const buttonname: AnsiString; const elementname: AnsiString; tag: Integer): Integer; stdcall; // @addr $674250
function DScriptAddNewElementParent(const buttonname: AnsiString; const elementname: AnsiString; tag: Integer; parent: Integer): Integer; stdcall; // @addr $674274
function DScriptAddNewElementContainer(const elementname: AnsiString; parent: Integer): Integer; stdcall; // @addr $6742B4
function DScriptAddNewElementTopByClassName(const elementname: AnsiString; const classname: AnsiString; tag: Integer): Integer; stdcall; // @addr $6742F4
function DScriptAddNewElementByClassNameParent(const elementname: AnsiString; const classname: AnsiString; tag: Integer; parent: Integer): Integer; stdcall; // @addr $674318
function DScriptAddNewElementLayer(index: Integer; const buttonname: AnsiString): Integer; stdcall; // @addr $674358
function DScriptGetGUIElementIndexByNameParent(const elementname: AnsiString; parent: Integer): Integer; stdcall; // @addr $6743AC
function DScriptGetGUIElementTopIndexByName(const elementname: AnsiString): Integer; stdcall; // @addr $6743D8
function DScriptGetGUIElementNameByIndex(index: Integer): AnsiString; stdcall; // @addr $674400 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGUIElementPositionX(index: Integer): Integer; stdcall; // @addr $674440
function DScriptGetGUIElementPositionY(index: Integer): Integer; stdcall; // @addr $674464
procedure DScriptSetGUIElementPositionX(index: Integer; x: Integer); stdcall; // @addr $674488
procedure DScriptSetGUIElementPositionY(index: Integer; y: Integer); stdcall; // @addr $6744AC
procedure DScriptSetGUIElementPosition(index: Integer; x: Integer; y: Integer); stdcall; // @addr $6744D0
procedure DScriptSetGUIElementScale(index: Integer; x: Single; y: Single); stdcall; // @addr $6744FC
procedure DScriptGetGUIElementScale(index: Integer; var x: Single; var y: Single); stdcall; // @addr $67452C
function DScriptGetGUIElementScaleX(index: Integer): Single; stdcall; // @addr $67456C
function DScriptGetGUIElementScaleY(index: Integer): Single; stdcall; // @addr $67459C
procedure DScriptSetGUIElementScaleX(index: Integer; x: Single); stdcall; // @addr $6745CC
procedure DScriptSetGUIElementScaleY(index: Integer; y: Single); stdcall; // @addr $6745F4
function DScriptGetGUIElementVAlign(index: Integer): AnsiString; stdcall; // @addr $67461C @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGUIElementHAlign(index: Integer): AnsiString; stdcall; // @addr $67465C @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementVAlign(index: Integer; const valign: AnsiString); stdcall; // @addr $67469C
procedure DScriptSetGUIElementHAlign(index: Integer; const halign: AnsiString); stdcall; // @addr $6746C8
procedure DScriptSetGUIElementAlign(index: Integer; const halign: AnsiString; const valign: AnsiString); stdcall; // @addr $6746F4
procedure DScriptSetGUIElementTextAlign(index: Integer; const halign: AnsiString; const valign: AnsiString; xoffset: Integer; yoffset: Integer); stdcall; // @addr $67472C
procedure DScriptGetGUIElementTextAlign(index: Integer; var halign: AnsiString; var valign: AnsiString; var xoffset: Integer; var yoffset: Integer); stdcall; // @addr $67478C
procedure DScriptGetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer); stdcall; // @addr $674870
procedure DScriptRemoveGUIElement(index: Integer); stdcall; // @addr $6748A4
procedure DScriptRemoveGUIChildren(index: Integer); stdcall; // @addr $6748E4
procedure DScriptDestroyGUIElement(index: Integer); stdcall; // @addr $67495C
procedure DScriptDestroyGUIChildren(index: Integer); stdcall; // @addr $67498C
procedure DScriptAttachGUIElementToElement(aindex: Integer; aattachto: Integer); stdcall; // @addr $6749F8
function DScriptGetGUIMiniMapVisible: Boolean; stdcall; // @addr $674A38
procedure DScriptSetGUIMiniMapVisible(visible: Boolean); stdcall; // @addr $674A50
function DScriptGetGUIElementVisible(index: Integer): Boolean; stdcall; // @addr $674A74
procedure DScriptSetGUIElementVisible(index: Integer; visible: Boolean); stdcall; // @addr $674A94
function DScriptGetGUIElementInstanced(index: Integer): Boolean; stdcall; // @addr $674AB4
procedure DScriptSetGUIElementInstanced(index: Integer; instanced: Boolean); stdcall; // @addr $674AD8
function DScriptGetGUIElementAbsScaled(index: Integer): Boolean; stdcall; // @addr $674AFC
procedure DScriptSetGUIElementAbsScaled(index: Integer; absscaled: Boolean); stdcall; // @addr $674B20
procedure DScriptSetGUIElementBlink(index: Integer; interval: Single; count: Integer); stdcall; // @addr $674B44
function DScriptGetGUIElementBlink(index: Integer): Boolean; stdcall; // @addr $674B74
procedure DScriptSetGUIElementBlinkMode(index: Integer; mode: Integer); stdcall; // @addr $674B98
function DScriptGetGUIElementBlinkMode(index: Integer): Integer; stdcall; // @addr $674BB8
procedure DScriptGUIMiniMapUpdate; stdcall; // @addr $674BE4
function DScriptGetGUIMiniMapWidth: Single; stdcall; // @addr $674C00
function DScriptGetGUIMiniMapHeight: Single; stdcall; // @addr $674C24
procedure DScriptSetGUIMiniMapWidth(width: Single); stdcall; // @addr $674C48
procedure DScriptSetGUIMiniMapHeight(height: Single); stdcall; // @addr $674C6C
procedure DScriptSetGUIMiniMapTextureSize(width, height: Integer); stdcall; // @addr $674C90
function DScriptGetGUIMiniMapTextureWidth: Integer; stdcall; // @addr $674CD0
function DScriptGetGUIMiniMapTextureHeight: Integer; stdcall; // @addr $674CEC
procedure DScriptGUIMiniMapSaveToBitmap(const filename: AnsiString); stdcall; // @addr $674D08
function DScriptGetGUIMiniMapUseCustomMaterial: Boolean; stdcall; // @addr $674D2C
procedure DScriptSetGUIMiniMapUseCustomMaterial(const val: Boolean); stdcall; // @addr $674D48
procedure DScriptGUIMiniMapLoadCustomMaterialFromTextFile(const filename: AnsiString); stdcall; // @addr $674D6C
procedure DScriptGUIMiniMapLoadCustomTextureFromImageFile(const filename: AnsiString); stdcall; // @addr $674D90
function DScriptGetGUIMiniMapVAlign: AnsiString; stdcall; // @addr $674DB4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIMiniMapHAlign: AnsiString; stdcall; // @addr $674DDC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGUIMiniMapVAlign(const valign: AnsiString); stdcall; // @addr $674E04
procedure DScriptSetGUIMiniMapHAlign(const halign: AnsiString); stdcall; // @addr $674E30
function DScriptGetGUIMiniMapPositionX: Single; stdcall; // @addr $674E5C
function DScriptGetGUIMiniMapPositionY: Single; stdcall; // @addr $674E80
function DScriptGetGUIMiniMapPositionZ: Single; stdcall; // @addr $674EA4
procedure DScriptSetGUIMiniMapPosition(x: Single; y: Single; z: Single); stdcall; // @addr $674EC8
function DScriptGetMiniMapFrustumVisible: Boolean; stdcall; // @addr $674F38
procedure DScriptSetMiniMapFrustumVisible(frustumvisible: Boolean); stdcall; // @addr $674F54
function DScriptGetGUIElementWidth(index: Integer): Integer; stdcall; // @addr $674F78
function DScriptGetGUIElementHeight(index: Integer): Integer; stdcall; // @addr $674F9C
procedure DScriptSetGUIElementWidth(index: Integer; width: Integer); stdcall; // @addr $674FC0
procedure DScriptSetGUIElementHeight(index: Integer; height: Integer); stdcall; // @addr $674FE4
function DScriptGetGUIElementLogicWidth(index: Integer): Integer; stdcall; // @addr $675008
function DScriptGetGUIElementLogicHeight(index: Integer): Integer; stdcall; // @addr $67502C
procedure DScriptSetGUIElementLogicWidth(index: Integer; width: Integer); stdcall; // @addr $675050
procedure DScriptSetGUIElementLogicHeight(index: Integer; height: Integer); stdcall; // @addr $675074
procedure DScriptSetGUIElementRect(index: Integer; width: Integer; height: Integer); stdcall; // @addr $675098
procedure DScriptSetGUIElementLogicRect(index: Integer; width: Integer; height: Integer); stdcall; // @addr $6750C4
procedure DScriptSetGUIElementAllRect(index: Integer; width: Integer; height: Integer); stdcall; // @addr $6750FC
procedure DScriptSetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall; // @addr $67514C
procedure DScriptSetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall; // @addr $675188
procedure DScriptSetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall; // @addr $6751D0
procedure DScriptGetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer); stdcall; // @addr $675230
procedure DScriptGetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer); stdcall; // @addr $67528C
procedure DScriptSetGUIElementTileScales(index: Integer; x: Single; y: Single); stdcall; // @addr $6752E8
procedure DScriptGetGUIElementTileScales(index: Integer; var x: Single; var y: Single); stdcall; // @addr $67532C
function DScriptGetGUIShiftStateLeft: Boolean; stdcall; // @addr $675374
function DScriptGetGUIShiftStateRight: Boolean; stdcall; // @addr $675390
function DScriptGetGUIShiftStateMiddle: Boolean; stdcall; // @addr $6753AC
function DScriptGetGUIShiftStateDouble: Boolean; stdcall; // @addr $6753C8
function DScriptGetGUIShiftStateShift: Boolean; stdcall; // @addr $6753E4
function DScriptGetGUIShiftStateAlt: Boolean; stdcall; // @addr $675400
function DScriptGetGUIShiftStateCtrl: Boolean; stdcall; // @addr $67541C
function DScriptIsKeyDown(vk: Integer): Boolean; stdcall; // @addr $675438
function DScriptKeyPressed(minvkcode: Integer): Integer; stdcall; // @addr $675450
function DScriptIsKeyDownByName(const sname: AnsiString): Boolean; stdcall; // @addr $675468
function DScriptGetKeyCodeByName(const sname: AnsiString): Integer; stdcall; // @addr $675484
function DScriptGetKeyNameByCode(code: Integer): AnsiString; stdcall; // @addr $67549C @ida "void __stdcall $name(char **a_Result, int a_code);"
procedure DScriptGUIUpdateKeys; stdcall; // @addr $6754B4
function DScriptGUIUpdateKeysUpState: Boolean; stdcall; // @addr $6754C0
procedure DScriptGUIProgressShortcuts; stdcall; // @addr $6754CC
procedure DScriptSetGUIElementCursorByName(index: Integer; const cursor: AnsiString); stdcall; // @addr $6754E0
procedure DScriptSetGUIElementCursorByIndex(index: Integer; cursor: Integer); stdcall; // @addr $675544
function DScriptGetGUIElementCursorByName(index: Integer): AnsiString; stdcall; // @addr $675568 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGUIElementCursorByIndex(index: Integer): Integer; stdcall; // @addr $6755E8
procedure DScriptSetGUICursorByName(const cursor: AnsiString); stdcall; // @addr $67560C
procedure DScriptSetGUICursorByIndex(cursor: Integer); stdcall; // @addr $675664
function DScriptGetGUICursorByName: AnsiString; stdcall; // @addr $675684 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUICursorByIndex: Integer; stdcall; // @addr $6756F0
procedure DScriptSetGUIDirectCursorByName(const value: AnsiString); stdcall; // @addr $675704
procedure DScriptSetGUIDirectCursorByIndex(value: Integer); stdcall; // @addr $675780
function DScriptGetGUIDirectCursorByName: AnsiString; stdcall; // @addr $6757B4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIDirectCursorByIndex: Integer; stdcall; // @addr $675820
procedure DScriptGUIDirectCursorUpdate; stdcall; // @addr $675834
procedure DScriptSetGUISelectionEnable(enable: Boolean); stdcall; // @addr $675848
function DScriptGetGUISelectionEnable: Boolean; stdcall; // @addr $675850
procedure DScriptSetGUIElementPressState(index: Integer; const statename: AnsiString); stdcall; // @addr $675854
function DScriptGetGUIElementPressState(index: Integer): AnsiString; stdcall; // @addr $675880 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptGUIElementEmulatePress(index: Integer); stdcall; // @addr $6758AC
function DScriptGetGUIElementFont(index: Integer): AnsiString; stdcall; // @addr $6758DC @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementFont(index: Integer; const font: AnsiString); stdcall; // @addr $67592C
procedure DScriptSetGUIElementText(index: Integer; const text: AnsiString); stdcall; // @addr $6759F0
function DScriptGetGUIElementText(index: Integer): AnsiString; stdcall; // @addr $675A18 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementWideText(index: Integer; afromwidearg: Integer); stdcall; // @addr $675A5C
procedure DScriptGetGUIElementWideText(index: Integer; atowidearg: Integer); stdcall; // @addr $675AA0
function DScriptGetGUIElementTextRect(index: Integer; const text: AnsiString; var width: Integer; var height: Integer): Boolean; stdcall; // @addr $675B00
function DScriptGetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean; stdcall; // @addr $675B44
procedure DScriptSetGUIElementColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall; // @addr $675BE4
procedure DScriptSetGUIElementBlinkColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall; // @addr $675C3C
procedure DScriptSetGUIElementUserBlend(index: Integer; aalpha: Single); stdcall; // @addr $675C94
function DScriptGetGUIElementUserBlend(index: Integer): Single; stdcall; // @addr $675CB8
procedure DScriptSetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean); stdcall; // @addr $675CEC
function DScriptGetGUIElementUseUserColor(const index: Integer): Boolean; stdcall; // @addr $675D24
procedure DScriptSetGUIElementUserColor(const index: Integer; const r, g, b, a: Single); stdcall; // @addr $675D5C
procedure DScriptGetGUIElementUserColor(const index: Integer; var r, g, b, a: Single); stdcall; // @addr $675DB4
procedure DScriptSetGUIElementFadingTimes(index: Integer; fadetime: Single; freezetime: Single); stdcall; // @addr $675E10
procedure DScriptSetGUIElementFadeInEnabled(index: Integer; enabled: Boolean); stdcall; // @addr $675E80
procedure DScriptSetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean); stdcall; // @addr $675EE4
procedure DScriptSetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean); stdcall; // @addr $675F48
procedure DScriptSetGUIElementFadeCount(index: Integer; acount: Integer); stdcall; // @addr $675F94
procedure DScriptSetGUIElementFreezeEnabled(index: Integer; enabled: Boolean); stdcall; // @addr $675FCC
procedure DScriptSetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean); stdcall; // @addr $676030
procedure DScriptSetGUIElementFadeStart(index: Integer; enabled: Boolean); stdcall; // @addr $676068
function DScriptCreateGUIMiniMapPrimitive(const name: AnsiString): Integer; stdcall; // @addr $6760A0
procedure DScriptSetGUIMiniMapPrimitivePosition(index: Integer; x: Single; y: Single); stdcall; // @addr $6760D0
procedure DScriptSetGUIMiniMapPrimitiveDirection(index: Integer; x: Single; y: Single); stdcall; // @addr $676104
procedure DScriptSetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer); stdcall; // @addr $676138
procedure DScriptSetGUIMiniMapPrimitiveName(index: Integer; const aname: AnsiString); stdcall; // @addr $676164
procedure DScriptSetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Single; acount: Integer); stdcall; // @addr $6761C4
procedure DScriptSetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean); stdcall; // @addr $67621C
procedure DScriptGUIMiniMapPrimitivesClear; stdcall; // @addr $676248
procedure DScriptRemoveGUIMiniMapPrimitive(index: Integer); stdcall; // @addr $676264
function DScriptGetGUIMiniMapPrimitiveTag(index: Integer): Integer; stdcall; // @addr $6762A0
function DScriptGetGUIMiniMapPrimitiveVisible(index: Integer): Boolean; stdcall; // @addr $6762D0
function DScriptGetGUIMiniMapPrimitivesCount: Integer; stdcall; // @addr $676300
function DScriptGetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer; stdcall; // @addr $67631C
procedure DScriptSetGUIMinimapZoom(zoom: Single); stdcall; // @addr $676378
function DScriptGetGUIMinimapZoom: Single; stdcall; // @addr $67639C
procedure DScriptSetGUILoadProgressBarActiveIndex(index: Integer); stdcall; // @addr $6763C0
procedure DScriptSetGUILoadProgressBarActiveName(const name: AnsiString); stdcall; // @addr $6763D8
procedure DScriptSetGUISaveProgressBarActiveIndex(index: Integer); stdcall; // @addr $67640C
procedure DScriptSetGUISaveProgressBarActiveName(const name: AnsiString); stdcall; // @addr $676424
function DScriptGetGUISaveProgressBarActiveIndex: Integer; stdcall; // @addr $676458
function DScriptGetGUISaveProgressBarActiveName: AnsiString; stdcall; // @addr $676468 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUILoadProgressBarActiveIndex: Integer; stdcall; // @addr $676498
function DScriptGetGUILoadProgressBarActiveName: AnsiString; stdcall; // @addr $6764A8 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIProgressBarElementHandle: Integer; stdcall; // @addr $6764D8
procedure DScriptSetGUPProgressBarFullScreen(value: Boolean); stdcall; // @addr $6764EC
function DScriptGetGUPProgressBarFullScreen: Boolean; stdcall; // @addr $676510
procedure DScriptReloadGUILoadProgressBar; stdcall; // @addr $67652C
procedure DScriptReloadGUISaveProgressBar; stdcall; // @addr $6765A8
procedure DScriptSetGUIElementSelStart(index: Integer; selstart: Integer); stdcall; // @addr $676624
procedure DScriptSetGUIElementEditChar(index: Integer; const editchar: AnsiString); stdcall; // @addr $67665C
procedure DScriptSetGUIElementEditFilter(index: Integer; const editchar: AnsiString); stdcall; // @addr $6766DC
procedure DScriptSetGUIElementEditMultiLineMode(index: Integer; amode: Boolean); stdcall; // @addr $676718
function DScriptGetGUIElementEditMultiLineMode(index: Integer): Boolean; stdcall; // @addr $676750
procedure DScriptSetGUIElementMaxTextLength(index: Integer; maxlen: Integer); stdcall; // @addr $676788
procedure DScriptRegisterGUIShortcut(bignorefocus: Boolean; const name: AnsiString; const shortcut: AnsiString; const presstype: AnsiString; const executestate: AnsiString; tag: Integer); stdcall; // @addr $6767C0
function DScriptGetRegisterGUIShortcut(const name: AnsiString): AnsiString; stdcall; // @addr $67682C @ida "void __stdcall $name(char **a_Result, char * a_name);"
function DScriptIsGUIShortcutPressed(const name: AnsiString): Boolean; stdcall; // @addr $676870
procedure DScriptRegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: AnsiString; const shortcut: AnsiString; const signoreshift: AnsiString; const presstype: AnsiString; const executestate: AnsiString; tag: Integer); stdcall; // @addr $67689C
procedure DScriptUnregisterGUIShortcut(const name: AnsiString); stdcall; // @addr $6768D4
procedure DScriptUnregisterGUIAllShortcuts; stdcall; // @addr $6768F0
procedure DScriptEmulateGUIShortcut(const name: AnsiString); stdcall; // @addr $676904
procedure DScriptGUIStoreElementToFile(index: Integer; const filename: AnsiString); stdcall; // @addr $676920
procedure DScriptGUISetupElementFromFile(index: Integer; const filename: AnsiString); stdcall; // @addr $676958
procedure DScriptGUISetupElementFromCollection(index: Integer; const itemname: AnsiString); stdcall; // @addr $676990
procedure DScriptSetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean); stdcall; // @addr $6769D0
function DScriptGetGUIVisibleStretchBrushVisualizer: Boolean; stdcall; // @addr $676A60
procedure DScriptSetGUIVisibleStretchBrushRender(brender: Boolean); stdcall; // @addr $676A74
procedure DScriptSetGUIStretchBrushRenderAddMode(bvalue: Boolean); stdcall; // @addr $676A90
procedure DScriptSetGUIElementTag(index: Integer; tag: Integer); stdcall; // @addr $676AB0
function DScriptGetGUIElementTag(index: Integer): Integer; stdcall; // @addr $676AD0
procedure DScriptSetGUIElementStringTag(index: Integer; const tag: AnsiString); stdcall; // @addr $676AF0
function DScriptGetGUIElementStringTag(index: Integer): AnsiString; stdcall; // @addr $676B1C @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGUIElementHint(index: Integer): AnsiString; stdcall; // @addr $676B5C @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementHint(index: Integer; const hint: AnsiString); stdcall; // @addr $676BC0
procedure DScriptSetGUIClickStretchLogicByIndex(logicindex: Integer); stdcall; // @addr $676BEC
function DScriptGetGUIClickStretchLogicIndex: Integer; stdcall; // @addr $676DD8
procedure DScriptSetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean); stdcall; // @addr $676F78
procedure DScriptSetGUIAllowDrag(index: Integer; drag: Boolean); stdcall; // @addr $676F2C
procedure DScriptGetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean); stdcall; // @addr $677028
procedure DScriptSetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean); stdcall; // @addr $677080
procedure DScriptSetGUIElementMaterial(index: Integer; const material: AnsiString); stdcall; // @addr $6770FC
function DScriptGetGUIElementMaterial(index: Integer): AnsiString; stdcall; // @addr $677138 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: AnsiString); stdcall; // @addr $677184
function DScriptGetGUIElementStateNormalMaterial(index: Integer): AnsiString; stdcall; // @addr $6771CC @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGUIElementStateHoverMaterial(index: Integer): AnsiString; stdcall; // @addr $67721C @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer); stdcall; // @addr $67726C
function DScriptGetGUICmdCount: Integer; stdcall; // @addr $6772B0
function DScriptGetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer; stdcall; // @addr $6772C8
function DScriptGetGUICmdIndexByCmdName(const cmdname: AnsiString): Integer; stdcall; // @addr $67732C
function DScriptGetGUICmdNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall; // @addr $67734C @ida "void __stdcall $name(char **a_Result, int a_cmdindex);"
function DScriptGetGUICmdButtonNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall; // @addr $6773B0 @ida "void __stdcall $name(char **a_Result, int a_cmdindex);"
function DScriptGetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean; stdcall; // @addr $677414
function DScriptGetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean; stdcall; // @addr $677460
function DScriptGetGUICmdStateNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall; // @addr $6774AC @ida "void __stdcall $name(char **a_Result, int a_cmdindex);"
function DScriptGetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean; stdcall; // @addr $677510
procedure DScriptSetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: AnsiString); stdcall; // @addr $67755C
procedure DScriptSetGUIElementEnabled(index: Integer; value: Boolean); stdcall; // @addr $6775AC
function DScriptGetGUIElementEnabled(index: Integer): Boolean; stdcall; // @addr $6775F4
procedure DScriptGetGUIElementFontTextRect(const fontname: AnsiString; const text: AnsiString; var width: Integer; var height: Integer); stdcall; // @addr $677638
procedure DScriptGetGUIElementFontWideTextRect(const fontname: AnsiString; arg: Integer; var width: Integer; var height: Integer); stdcall; // @addr $6776DC
function DScriptGetGUIElementFontHeight(const fontname: AnsiString): Integer; stdcall; // @addr $6777E0
procedure DScriptSetGUIElementFontHeight(const fontname: AnsiString; const val: Integer); stdcall; // @addr $67784C
function DScriptGetGUIFontCharOffsetX(const fontname: AnsiString; const ch: Integer): Integer; stdcall; // @addr $6778B8
procedure DScriptSetGUIFontCharOffsetX(const fontname: AnsiString; const ch, val: Integer); stdcall; // @addr $677928
function DScriptGetGUIFontCharWidth(const fontname: AnsiString; const ch: Integer): Integer; stdcall; // @addr $677994
procedure DScriptSetGUIFontCharWidth(const fontname: AnsiString; const ch, val: Integer); stdcall; // @addr $677A0C
function DScriptGetGUIWrappedTextByFont(const fontname: AnsiString; const text: AnsiString; width: Integer): AnsiString; stdcall; // @addr $677A40 @ida "void __stdcall $name(char **a_Result, char * a_fontname, char * a_text, int a_width);"
procedure DScriptGetGUIWrappedWideTextByFont(const fontname: AnsiString; arg: Integer; width: Integer); stdcall; // @addr $677AE0
procedure DScriptSetGUIElementHoverEnabled(index: Integer; value: Boolean); stdcall; // @addr $677BFC
function DScriptGetGUIElementHoverEnabled(index: Integer): Boolean; stdcall; // @addr $677E64
procedure DScriptSetGUIElementButtonStyle(index: Integer; const astyle: AnsiString); stdcall; // @addr $677E9C
function DScriptGetGUIElementButtonStyle(index: Integer): AnsiString; stdcall; // @addr $677ED8 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGUIElementChecked(index: Integer; const avalue: Boolean); stdcall; // @addr $677F28
function DScriptGetGUIElementChecked(index: Integer): Boolean; stdcall; // @addr $677F60
procedure DScriptSetGUIElementCurrentProperty(index: Integer; const sprop: AnsiString); stdcall; // @addr $677C34
procedure DScriptSetGUIElementVisibleProperties(index: Integer; const visprop, matname: AnsiString; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Single); stdcall; // @addr $677D14
procedure DScriptSetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: AnsiString; autoalign: Boolean); stdcall; // @addr $677F98
procedure DScriptSetGUIScrollBarPosition(index: Integer; apos: Single); stdcall; // @addr $6782A0
function DScriptGetGUIScrollBarPosition(index: Integer): Single; stdcall; // @addr $6782D8
procedure DScriptSetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Single); stdcall; // @addr $67831C
function DScriptGetGUIScrollBarAutoScrollSpeed(index: Integer): Single; stdcall; // @addr $678354
function DScriptGetGUIElementVScroll(index: Integer): Integer; stdcall; // @addr $678398
function DScriptGetGUIElementHScroll(index: Integer): Integer; stdcall; // @addr $6783D0
procedure DScriptSetGUIElementAllowScroll(index: Integer; allow: Boolean); stdcall; // @addr $678408
function DScriptGetGUIElementAllowScroll(index: Integer): Boolean; stdcall; // @addr $678430
procedure DScriptSetGUIScrollEnabled(index: Integer; enabled: Boolean); stdcall; // @addr $678458
function DScriptGetGUIScrollEnabled(index: Integer): Boolean; stdcall; // @addr $678490
procedure DScriptSetGUIElementName(index: Integer; const name: AnsiString); stdcall; // @addr $6784C8
procedure DScriptSetGUIElementZOrder(index: Integer; z: Integer); stdcall; // @addr $6784F4
function DScriptGetGUIElementZOrder(index: Integer): Integer; stdcall; // @addr $678544
function DScriptGetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer; stdcall; // @addr $67856C
procedure DScriptGUIElementBringToFront(index: Integer); stdcall; // @addr $678670
procedure DScriptGUIElementSendToBack(index: Integer); stdcall; // @addr $678690
function DScriptGetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean; stdcall; // @addr $6786B0
function DScriptGetGUIElementFadeStarted(index: Integer): Boolean; stdcall; // @addr $678728
procedure DScriptSetGUICameraControl(index: Integer); stdcall; // @addr $678760
procedure DScriptGetGUIPreviousMouseCoord(var ax, ay: Integer); stdcall; // @addr $67878C
procedure DScriptGetGUICurrentMouseCoord(var ax, ay: Integer); stdcall; // @addr $6787B8
procedure DScriptGetCurrentMouseWorldCoord(var arayx, arayy, arayz: Single); stdcall; // @addr $6787E4
function DScriptGetGUIElementUnderMouse: Integer; stdcall; // @addr $678828
function DScriptGetGUIMinimapUnderMouse: Boolean; stdcall; // @addr $67883C
procedure DScriptSetGUIElementFocusedHandle(aindex: Integer); stdcall; // @addr $67885C
function DScriptGetGUIElementFocusedByHandle(aindex: Integer): Boolean; stdcall; // @addr $67889C
function DScriptGetGUIFocusedElementHandle: Integer; stdcall; // @addr $678894
procedure DScriptGUIInvalidateChildrenPositions(aindex: Integer); stdcall; // @addr $6788C0
procedure DScriptGUIInvalidateParentPositions(aindex: Integer); stdcall; // @addr $6788F4
procedure DScriptSetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: AnsiString); stdcall; // @addr $678914
procedure DScriptSetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer); stdcall; // @addr $6789F0
procedure DScriptSetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer); stdcall; // @addr $678A28
procedure DScriptSetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Single); stdcall; // @addr $678A60
procedure DScriptGetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Single); stdcall; // @addr $678ADC
procedure DScriptGUISetGroupDataViewerMatName(const matname: AnsiString); stdcall; // @addr $678B50
procedure DScriptGUISetGroupDataViewerBlinked(avalue: Boolean); stdcall; // @addr $678B98
procedure DScriptGUISetGroupDataViewerBlinkingCount(avalue: Integer); stdcall; // @addr $678BBC
procedure DScriptGUISetGroupDataViewerBlinkingFreq(avalue: Single); stdcall; // @addr $678BE0
procedure DScriptGUISetGroupDataViewerFade(avalue: Boolean); stdcall; // @addr $678C04
procedure DScriptGUISetGroupDataViewerFadeCount(avalue: Integer); stdcall; // @addr $678C28
procedure DScriptGUISetGroupDataViewerFadeFreq(avalue: Single); stdcall; // @addr $678C4C
procedure DScriptGUISetGroupDataViewerSize(avalue: Single); stdcall; // @addr $678C70
procedure DScriptGUISetGroupDataViewerMinDistance(avalue: Single); stdcall; // @addr $678C94
procedure DScriptGUISetGroupDataViewerMidDistance(avalue: Single); stdcall; // @addr $678CB8
procedure DScriptGUISetGroupDataViewerMaxDistance(avalue: Single); stdcall; // @addr $678CDC
procedure DScriptGUISetGroupDataViewerAutoDestroy(avalue: Boolean); stdcall; // @addr $678D00
procedure DScriptGUIAddGroupDataViewer(agrhandle: Integer); stdcall; // @addr $678D24
procedure DScriptGUIDeleteGroupDataViewer(agrhandle: Integer); stdcall; // @addr $678D64
function DScriptGUIGetGroupDataViewerExist(agrhandle: Integer): Boolean; stdcall; // @addr $678DA0
procedure DScriptGUIClearGroupDataViewer; stdcall; // @addr $678EF4
procedure DScriptGUIFullClearGroupDataViewer; stdcall; // @addr $678F14
procedure DScriptGUIAddGroupDataViewerFixed(agrhandle: Integer); stdcall; // @addr $678DE8
procedure DScriptGUIDeleteGroupDataViewerFixed(agrhandle: Integer); stdcall; // @addr $678E28
function DScriptGUIGetGroupDataViewerFixedExist(agrhandle: Integer): Boolean; stdcall; // @addr $678E8C
procedure DScriptGUIClearGroupDataViewerFixed; stdcall; // @addr $678ED4
procedure DScriptGUIAddGroupDataViewerZone(agrhandle: Integer); stdcall; // @addr $678F30
procedure DScriptGUIDeleteGroupDataViewerZone(agrhandle: Integer); stdcall; // @addr $678F6C
function DScriptGUIGetGroupDataViewerZoneExist(agrhandle: Integer): Boolean; stdcall; // @addr $678FB0
procedure DScriptGUIClearGroupDataViewerZones; stdcall; // @addr $678FF8
procedure DScriptGUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle: Integer); stdcall; // @addr $679018
procedure DScriptGUIClearAllPlayersGroupDataViewerSelection; stdcall; // @addr $67904C
procedure DScriptGUIClearGroupDataViewerCurrentSelection; stdcall; // @addr $679068
procedure DScriptGUIAddGroupDataViewerCurrentSelection(agrhandle: Integer); stdcall; // @addr $6790A4
procedure DScriptGUIDeleteGroupDataViewerCurrentSelection(agrhandle: Integer); stdcall; // @addr $6790F8
function DScriptGUIGetGroupDataViewerCurrentSelectionExist(agrhandle: Integer): Boolean; stdcall; // @addr $67914C
procedure DScriptGUICurrentGroupDataViewerSelectionApplyProperties; stdcall; // @addr $6791AC
procedure DScriptGUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean); stdcall; // @addr $6791E8
procedure DScriptGUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: Boolean); stdcall; // @addr $67922C
procedure DScriptGUICurrentGroupDataViewerSelectionBorderColorInside(r: Single; g: Single; b: Single; a: Single); stdcall; // @addr $679270
procedure DScriptGUICurrentGroupDataViewerSelectionBorderColorOutside(r: Single; g: Single; b: Single; a: Single); stdcall; // @addr $6792D4
procedure DScriptGUICurrentGroupDataViewerSelectionBorderSize(asize: Single); stdcall; // @addr $679338
procedure DScriptGUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Single); stdcall; // @addr $67937C
procedure DScriptGUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Single); stdcall; // @addr $679404
procedure DScriptGUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Single); stdcall; // @addr $679448
procedure DScriptGUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: Boolean); stdcall; // @addr $67948C
procedure DScriptGUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Single); stdcall; // @addr $6793C0
procedure DScriptSetGUIListBoxWideMode(index: Integer; amode: Boolean); stdcall; // @addr $6794D0
function DScriptGetGUIListBoxWideMode(index: Integer): Boolean; stdcall; // @addr $679524
procedure DScriptSetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: AnsiString); stdcall; // @addr $679578
procedure DScriptSetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: AnsiString); stdcall; // @addr $6795D0
procedure DScriptSetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: AnsiString); stdcall; // @addr $67962C
procedure DScriptSetGUIListBoxMouseTrackFontColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall; // @addr $679684
function DScriptGetGUIListBoxItemsCount(index: Integer): Integer; stdcall; // @addr $6796F8
procedure DScriptGUIListBoxClear(index: Integer); stdcall; // @addr $67974C
procedure DScriptGUIListBoxClearSilent(index: Integer); stdcall; // @addr $67979C
procedure DScriptGUIListBoxAddItem(index: Integer; const avalue: AnsiString; atag: Integer); stdcall; // @addr $679828
procedure DScriptGUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer); stdcall; // @addr $679880
procedure DScriptGUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: AnsiString; atag: Integer); stdcall; // @addr $6798F0
procedure DScriptGUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer); stdcall; // @addr $67994C
procedure DScriptGUIListBoxDeleteItem(index: Integer; aitemindex: Integer); stdcall; // @addr $6799C0
procedure DScriptGUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer); stdcall; // @addr $679A14
procedure DScriptSetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: AnsiString); stdcall; // @addr $679AA4
procedure DScriptSetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer); stdcall; // @addr $679AFC
function DScriptGetGUIListBoxItemValue(index: Integer; aitemindex: Integer): AnsiString; stdcall; // @addr $679B6C @ida "void __stdcall $name(char **a_Result, int a_index, int a_aitemindex);"
procedure DScriptGetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer); stdcall; // @addr $679BD8
procedure DScriptSetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer); stdcall; // @addr $679C98
function DScriptGetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer; stdcall; // @addr $679CF0
procedure DScriptSetGUIListBoxTopIndex(index: Integer; aitemindex: Integer); stdcall; // @addr $679D48
function DScriptGetGUIListBoxTopIndex(index: Integer): Integer; stdcall; // @addr $679D9C
procedure DScriptSetGUIListBoxItemIndex(index: Integer; aitemindex: Integer); stdcall; // @addr $679DF0
procedure DScriptSetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer); stdcall; // @addr $679E60
function DScriptGetGUIListBoxItemIndex(index: Integer): Integer; stdcall; // @addr $679EF0
function DScriptGetGUIListBoxItemIndexOfValue(index: Integer; const avalue: AnsiString): Integer; stdcall; // @addr $679F44
function DScriptGetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer; stdcall; // @addr $679F9C
function DScriptGetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer; stdcall; // @addr $67A010
procedure DScriptSetGUIListBoxRowHeight(index: Integer; arowheight: Integer); stdcall; // @addr $67A0E4
function DScriptGetGUIListBoxRowHeight(index: Integer): Integer; stdcall; // @addr $67A138
procedure DScriptSetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer); stdcall; // @addr $67A190
function DScriptGetGUIListBoxVisibleRows(index: Integer): Integer; stdcall; // @addr $67A1E4
procedure DScriptSetGUIListBoxMouseTrack(index: Integer; atrack: Integer); stdcall; // @addr $67A330
function DScriptGetGUIComboBoxListBoxHandle(index: Integer): Integer; stdcall; // @addr $67A23C
function DScriptGetGUIListBoxComboBoxHandle(index: Integer): Integer; stdcall; // @addr $67A28C
function DScriptGetGUIListBoxScrollerHandle(index: Integer): Integer; stdcall; // @addr $67A2DC
procedure DScriptSetGUIComboBoxDropDown(index: Integer; adropdown: Boolean); stdcall; // @addr $67A068
function DScriptGetGUIComboBoxDropDown(index: Integer): Boolean; stdcall; // @addr $67A0AC
function DScriptGetGUIComboBoxCurrent: Integer; stdcall; // @addr $67A384
procedure DScriptSetGUIListBoxItemsFromActiveParser(index: Integer); stdcall; // @addr $67A38C
procedure DScriptGetGUIListBoxItemsToActiveParser(index: Integer); stdcall; // @addr $67A448
function DScriptGetGUIListBoxTabsCount(index: Integer): Integer; stdcall; // @addr $67A558
procedure DScriptGetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Single; var width: Integer); stdcall; // @addr $67A5AC
procedure DScriptAddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Single; width: Integer; const atabstyle: AnsiString); stdcall; // @addr $67A65C
procedure DScriptDeleteGUIListBoxTab(index: Integer; atabindex: Integer); stdcall; // @addr $67A6E4
function DScriptGetGUIPageControlAddNewPage(aindex: Integer; const sname: AnsiString; atag: Integer): Integer; stdcall; // @addr $67A738
procedure DScriptGUIPageControlRemovePage(aindex: Integer; const sname: AnsiString); stdcall; // @addr $67A780
function DScriptGetGUIPageControlActivePage(aindex: Integer): Integer; stdcall; // @addr $67A7B8
procedure DScriptSetGUIPageControlActivePageByName(aindex: Integer; const spagename: AnsiString); stdcall; // @addr $67A7F0
procedure DScriptSetGUIPageControlActivePage(aindex: Integer; apageindex: Integer); stdcall; // @addr $67A828
procedure DScriptSetGUIGroupHUDReset(aindex: Integer); stdcall; // @addr $67A884
procedure DScriptSetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean); stdcall; // @addr $67A8D8
procedure DScriptSetGUIGroupHUDMinDistance(aindex: Integer; avalue: Single); stdcall; // @addr $67A930
procedure DScriptSetGUIGroupHUDMidDistance(aindex: Integer; avalue: Single); stdcall; // @addr $67A988
procedure DScriptSetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Single); stdcall; // @addr $67A9E0
procedure DScriptSetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Single); stdcall; // @addr $67AA38
procedure DScriptSetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Single); stdcall; // @addr $67AA90
procedure DScriptSetGUIGroupHUDMinScale(aindex: Integer; avalue: Single); stdcall; // @addr $67AAE8
procedure DScriptSetGUIGroupHUDMaxScale(aindex: Integer; avalue: Single); stdcall; // @addr $67AB40
procedure DScriptSetGUIGroupHUDAlwaysShow(aindex: Integer; avalue: Boolean); stdcall; // @addr $67AB98
procedure DScriptSetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Single); stdcall; // @addr $67ABF0
function DScriptGetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer): Integer; stdcall; // @addr $67AC48
function DScriptGUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer): Integer; stdcall; // @addr $67AC90
procedure DScriptGUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer); stdcall; // @addr $67ACD8
procedure DScriptGUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer); stdcall; // @addr $67AD1C
procedure DScriptGUIGroupHUDCollectionClear(aindex: Integer); stdcall; // @addr $67AD60
function DScriptGetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer): Integer; stdcall; // @addr $67AD94
function DScriptGUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer): Integer; stdcall; // @addr $67ADD0
procedure DScriptGUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer); stdcall; // @addr $67AE10
procedure DScriptSetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean); stdcall; // @addr $67AE48
procedure DScriptGUIGroupHUDRestrictLinesClear(aindex: Integer); stdcall; // @addr $67AE80
procedure DScriptSetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer); stdcall; // @addr $67AEB4
procedure DScriptSetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer); stdcall; // @addr $67AEF4
procedure DScriptSetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer); stdcall; // @addr $67AF34
procedure DScriptSetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer); stdcall; // @addr $67AF74
function DScriptGetGUIDeltaTime: Single; stdcall; // @addr $67AFB4
procedure DScriptCreateSnapShot(ashowgui: Boolean); stdcall; // @addr $67AFCC
procedure DScriptCreateSnapShotExt(const showgui: Boolean; const filename: AnsiString; const w, h: Integer); stdcall; // @addr $67B298
function DScriptGetLastCreateSnapShotFileName: AnsiString; stdcall; // @addr $67B5A0 @ida "void __stdcall $name(char **a_Result);"
function DScriptLoadMapSnapShotToMaterial(const smapfile: AnsiString; const smaterial: AnsiString): Boolean; stdcall; // @addr $67B5B8
function DScriptLoadImageToMaterial(const simagefile: AnsiString; const smaterial: AnsiString): Boolean; stdcall; // @addr $67B66C
function DScriptSetMinimapTextureToMaterial(const material: AnsiString): Boolean; stdcall; // @addr $67B6F4
procedure DScriptSetGUIPlayerByHandle(plhandle: Integer); stdcall; // @addr $67B714
procedure DScriptNeedRestartGUI; stdcall; // @addr $67B730
procedure DScriptSetStateOnCameraRotate(const state: AnsiString); stdcall; // @addr $67B744
procedure DScriptSetStateOnCameraDistance(const state: AnsiString); stdcall; // @addr $67B768
procedure DScriptGUIAddPlayerDataViewerZone(cplhandle: Integer); stdcall; // @addr $67B78C
procedure DScriptGUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single); stdcall; // @addr $67B7C8
procedure DScriptGUIDeletePlayerDataViewerZone(cplhandle: Integer); stdcall; // @addr $67B84C
function DScriptGUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean; stdcall; // @addr $67B8B4
procedure DScriptGUIClearPlayerDataViewerZones; stdcall; // @addr $67B8FC
procedure DScriptGUIBuildRestrictPlayerDataViewerZones; stdcall; // @addr $67B91C
function DScriptGUIAddDataViewerZone: Integer; stdcall; // @addr $67B93C
function DScriptGUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single): Integer; stdcall; // @addr $67B960
procedure DScriptGUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single); stdcall; // @addr $67B9D8
function DScriptGUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single): Integer; stdcall; // @addr $67BA50
procedure DScriptGUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single); stdcall; // @addr $67BACC
procedure DScriptGUIDeleteDataViewerZone(cindex: Integer); stdcall; // @addr $67BB48
function DScriptGUIGetDataViewerZoneCount: Integer; stdcall; // @addr $67BB7C
procedure DScriptGUIClearDataViewerZones; stdcall; // @addr $67BB9C
procedure DScriptGUIDataViewerZonePointListClear(cindex: Integer); stdcall; // @addr $67BBBC
procedure DScriptGUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Single); stdcall; // @addr $67BBF0
procedure DScriptGUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Single); stdcall; // @addr $67BC30
function DScriptGetGUIEventStateOnCreateGUI: AnsiString; stdcall; // @addr $67BCB4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnDestroyGUI: AnsiString; stdcall; // @addr $67BCD8 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnUpdateGUI: AnsiString; stdcall; // @addr $67BCFC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnPressGUI: AnsiString; stdcall; // @addr $67BD20 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnUnPressGUI: AnsiString; stdcall; // @addr $67BD44 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnClickGUI: AnsiString; stdcall; // @addr $67BD68 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnMouseEnterGUI: AnsiString; stdcall; // @addr $67BD8C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnMouseLeaveGUI: AnsiString; stdcall; // @addr $67BDB0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnMouseMove: AnsiString; stdcall; // @addr $67BDD4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnMouseDown: AnsiString; stdcall; // @addr $67BDF8 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnMouseUp: AnsiString; stdcall; // @addr $67BE1C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnHintGUI: AnsiString; stdcall; // @addr $67BE40 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnProcessSelection: AnsiString; stdcall; // @addr $67BE64 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnBeginSelection: AnsiString; stdcall; // @addr $67BE88 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnEndSelection: AnsiString; stdcall; // @addr $67BEAC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnCameraRotate: AnsiString; stdcall; // @addr $67BED0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnCameraDistance: AnsiString; stdcall; // @addr $67BEF4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnCmdExecute: AnsiString; stdcall; // @addr $67BF18 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnBeforeCmdExecute: AnsiString; stdcall; // @addr $67BF3C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnProgressGUI: AnsiString; stdcall; // @addr $67BF60 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnPressMiniMap: AnsiString; stdcall; // @addr $67BF84 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnResizeGUI: AnsiString; stdcall; // @addr $67BFA8 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnKeyDown: AnsiString; stdcall; // @addr $67BFCC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnChange: AnsiString; stdcall; // @addr $67BFF0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnLanChange: AnsiString; stdcall; // @addr $67C014 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnGUIHookEvent: AnsiString; stdcall; // @addr $67C038 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnBeforeLoadMap: AnsiString; stdcall; // @addr $67C05C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnAfterLoadMap: AnsiString; stdcall; // @addr $67C080 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnAfterFullLoadMap: AnsiString; stdcall; // @addr $67C0A4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnBeforeSaveMap: AnsiString; stdcall; // @addr $67C0C8 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIEventStateOnAfterSaveMap: AnsiString; stdcall; // @addr $67C0EC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGUIEventStateOnCreateGUI(const aname: AnsiString); stdcall; // @addr $67C110
procedure DScriptSetGUIEventStateOnDestroyGUI(const aname: AnsiString); stdcall; // @addr $67C134
procedure DScriptSetGUIEventStateOnUpdateGUI(const aname: AnsiString); stdcall; // @addr $67C158
procedure DScriptSetGUIEventStateOnPressGUI(const aname: AnsiString); stdcall; // @addr $67C17C
procedure DScriptSetGUIEventStateOnUnPressGUI(const aname: AnsiString); stdcall; // @addr $67C1A0
procedure DScriptSetGUIEventStateOnClickGUI(const aname: AnsiString); stdcall; // @addr $67C1C4
procedure DScriptSetGUIEventStateOnMouseEnterGUI(const aname: AnsiString); stdcall; // @addr $67C1E8
procedure DScriptSetGUIEventStateOnMouseLeaveGUI(const aname: AnsiString); stdcall; // @addr $67C20C
procedure DScriptSetGUIEventStateOnMouseMove(const aname: AnsiString); stdcall; // @addr $67C230
procedure DScriptSetGUIEventStateOnMouseDown(const aname: AnsiString); stdcall; // @addr $67C254
procedure DScriptSetGUIEventStateOnMouseUp(const aname: AnsiString); stdcall; // @addr $67C278
procedure DScriptSetGUIEventStateOnHintGUI(const aname: AnsiString); stdcall; // @addr $67C29C
procedure DScriptSetGUIEventStateOnProcessSelection(const aname: AnsiString); stdcall; // @addr $67C2C0
procedure DScriptSetGUIEventStateOnBeginSelection(const aname: AnsiString); stdcall; // @addr $67C2E4
procedure DScriptSetGUIEventStateOnEndSelection(const aname: AnsiString); stdcall; // @addr $67C308
procedure DScriptSetGUIEventStateOnCameraRotate(const aname: AnsiString); stdcall; // @addr $67C32C
procedure DScriptSetGUIEventStateOnCameraDistance(const aname: AnsiString); stdcall; // @addr $67C350
procedure DScriptSetGUIEventStateOnCmdExecute(const aname: AnsiString); stdcall; // @addr $67C374
procedure DScriptSetGUIEventStateOnBeforeCmdExecute(const aname: AnsiString); stdcall; // @addr $67C398
procedure DScriptSetGUIEventStateOnProgressGUI(const aname: AnsiString); stdcall; // @addr $67C3BC
procedure DScriptSetGUIEventStateOnPressMiniMap(const aname: AnsiString); stdcall; // @addr $67C3E0
procedure DScriptSetGUIEventStateOnResizeGUI(const aname: AnsiString); stdcall; // @addr $67C404
procedure DScriptSetGUIEventStateOnKeyDown(const aname: AnsiString); stdcall; // @addr $67C428
procedure DScriptSetGUIEventStateOnChange(const aname: AnsiString); stdcall; // @addr $67C44C
procedure DScriptSetGUIEventStateOnLanChange(const aname: AnsiString); stdcall; // @addr $67C470
procedure DScriptSetGUIEventStateOnGUIHookEvent(const aname: AnsiString); stdcall; // @addr $67C494
procedure DScriptSetGUIEventStateOnBeforeLoadMap(const aname: AnsiString); stdcall; // @addr $67C4B8
procedure DScriptSetGUIEventStateOnAfterLoadMap(const aname: AnsiString); stdcall; // @addr $67C4DC
procedure DScriptSetGUIEventStateOnAfterFullLoadMap(const aname: AnsiString); stdcall; // @addr $67C500
procedure DScriptSetGUIEventStateOnBeforeSaveMap(const aname: AnsiString); stdcall; // @addr $67C524
procedure DScriptSetGUIEventStateOnAfterSaveMap(const aname: AnsiString); stdcall; // @addr $67C548
procedure DScriptGUIPrepareLoad; stdcall; // @addr $67C56C
function DScriptGetGUICursorIndexByName(const cursor: AnsiString): Integer; stdcall; // @addr $67C58C
procedure DScriptSetGUIKeyRepeatDelay(const val: Single); stdcall; // @addr $67C5B8
function DScriptGetGUIKeyRepeatDelay: Single; stdcall; // @addr $67C5D8
procedure DScriptSetGUIKeyDoubleDelay(const val: Single); stdcall; // @addr $67C5F4
function DScriptGetGUIKeyDoubleDelay: Single; stdcall; // @addr $67C614
procedure DScriptSetGUIHintWaitDelay(const val: Single); stdcall; // @addr $67C630
function DScriptGetGUIHintWaitDelay: Single; stdcall; // @addr $67C650
function DScriptGetGUIProgressInterval: Integer; stdcall; // @addr $67C66C
procedure DScriptSetGUIProgressInterval(const val: Integer); stdcall; // @addr $67C680
procedure DScriptGUILoadTextures; stdcall; // @addr $67C6A0
procedure DScriptGUIUnloadTextures; stdcall; // @addr $67C6B8
procedure DScriptGUIReloadTextures; stdcall; // @addr $67C6D0
procedure DScriptGUIInvokeMouseMove; stdcall; // @addr $67C6EC
procedure DScriptGUIMouseMove(x, y: Integer); stdcall; // @addr $67C6FC
function DScriptGetGUITextureWidth(const libmaterialname: AnsiString): Integer; stdcall; // @addr $67C7D8
function DScriptGetGUITextureHeight(const libmaterialname: AnsiString): Integer; stdcall; // @addr $67C894
procedure DScriptGUIDelayExecuteState(const state: AnsiString; const time: Single); stdcall; // @addr $67C950
function DScriptGetGUIDelayExecuteState: AnsiString; stdcall; // @addr $67C974 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGUIDelayExecuteTime: Single; stdcall; // @addr $67C990
procedure DScriptGUIAddDelayState(const state: AnsiString; unique, first: Boolean); stdcall; // @addr $67C9AC
procedure DScriptGUIRemoveDelayState(const state: AnsiString); stdcall; // @addr $67C9D0
procedure DScriptGUIClearDelayStates; stdcall; // @addr $67C9EC
function DScriptGUICountDelayStates: Integer; stdcall; // @addr $67CA00
function DScriptGUIFindDelayState(const state: AnsiString): Integer; stdcall; // @addr $67CA14
procedure DScriptGUIEvaluateDelayStates; stdcall; // @addr $67CA30
procedure DScriptGUIElementInternalMouseMove(index: Integer); stdcall; // @addr $67CA44
procedure DScriptGUIInternalMouseEnter(index: Integer); stdcall; // @addr $67CAA4
function DScriptGUITestElementUnderMouse: Integer; stdcall; // @addr $67CAF8
function DScriptGUIUpdateElementUnderMouse: Integer; stdcall; // @addr $67CB0C
procedure DScriptGetGUIElementFontTextFormatRect(const fontname, text: AnsiString; var width: Integer; var height: Integer); stdcall; // @addr $67CB20
procedure DScriptGetGUIElementFontWideTextFormatRect(const fontname: AnsiString; arg: Integer; var width: Integer; var height: Integer); stdcall; // @addr $67CBC4
function DScriptGetGUIWrappedTextFormatByFont(const fontname, text: AnsiString; width: Integer): AnsiString; stdcall; // @addr $67CCC8 @ida "void __stdcall $name(char **a_Result, char * a_fontname, char * a_text, int a_width);"
procedure DScriptGetGUIWrappedWideTextFormatByFont(const fontname: AnsiString; arg, width: Integer); stdcall; // @addr $67CD68
procedure DScriptSetGUIElementColorAttention(index: Integer; r, g, b, a: Single); stdcall; // @addr $67CE84
procedure DScriptSetGUIElementColorInfo(index: Integer; r, g, b, a: Single); stdcall; // @addr $67CEDC
procedure DScriptSetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Single); stdcall; // @addr $67CF34
procedure DScriptSetGUIElementColorWarning(index: Integer; r, g, b, a: Single); stdcall; // @addr $67CF8C
procedure DScriptGetGUIElementColorAttention(index: Integer; var r, g, b, a: Single); stdcall; // @addr $67CFE4
procedure DScriptGetGUIElementColorInfo(index: Integer; var r, g, b, a: Single); stdcall; // @addr $67D040
procedure DScriptGetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Single); stdcall; // @addr $67D09C
procedure DScriptGetGUIElementColorWarning(index: Integer; var r, g, b, a: Single); stdcall; // @addr $67D0F8
procedure DScriptGetGUIElementColor(index: Integer; var r, g, b, a: Single); stdcall; // @addr $67D154
procedure DScriptSetGUIElementTextFormatted(index: Integer; formatted: Boolean); stdcall; // @addr $67D1B0
function DScriptGetGUIElementTextFormatted(index: Integer): Boolean; stdcall; // @addr $67D1E8
function DScriptGetFormatFontFamilyCount(const fontname: AnsiString): Integer; stdcall; // @addr $67D220
function DScriptGetFormatFontFamilyNameByIndex(const fontname: AnsiString; const idx: Integer): AnsiString; stdcall; // @addr $67D258 @ida "void __stdcall $name(char **a_Result, char * a_fontname, int a_idx);"
function DScriptGetFormatFontFamilyStyleByIndex(const fontname: AnsiString; const idx: Integer): AnsiString; stdcall; // @addr $67D2A0 @ida "void __stdcall $name(char **a_Result, char * a_fontname, int a_idx);"
function DScriptGetFormatFontFamilyIndexByStyle(const fontname: AnsiString; const style: AnsiString): Integer; stdcall; // @addr $67D2E8
function DScriptGetFormatFontFamilyNameByStyle(const fontname: AnsiString; const style: AnsiString): AnsiString; stdcall; // @addr $67D320 @ida "void __stdcall $name(char **a_Result, char * a_fontname, char * a_style);"
function DScriptGetFormatSyntaxTagStyle: AnsiString; stdcall; // @addr $67D368 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxTagStyle(const val: AnsiString); stdcall; // @addr $67D378
function DScriptGetFormatSyntaxTagColor: AnsiString; stdcall; // @addr $67D388 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxTagColor(const val: AnsiString); stdcall; // @addr $67D398
function DScriptGetFormatSyntaxTagRefOpen: AnsiString; stdcall; // @addr $67D3A8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxTagRefOpen(const val: AnsiString); stdcall; // @addr $67D3B8
function DScriptGetFormatSyntaxTagRefClose: AnsiString; stdcall; // @addr $67D3C8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxTagRefClose(const val: AnsiString); stdcall; // @addr $67D3D8
function DScriptGetFormatSyntaxArgAttention: AnsiString; stdcall; // @addr $67D3E8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgAttention(const val: AnsiString); stdcall; // @addr $67D3F8
function DScriptGetFormatSyntaxArgInfo: AnsiString; stdcall; // @addr $67D408 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgInfo(const val: AnsiString); stdcall; // @addr $67D418
function DScriptGetFormatSyntaxArgExtraInfo: AnsiString; stdcall; // @addr $67D428 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgExtraInfo(const val: AnsiString); stdcall; // @addr $67D438
function DScriptGetFormatSyntaxArgWarning: AnsiString; stdcall; // @addr $67D448 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgWarning(const val: AnsiString); stdcall; // @addr $67D458
function DScriptGetFormatSyntaxArgDefault: AnsiString; stdcall; // @addr $67D468 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgDefault(const val: AnsiString); stdcall; // @addr $67D478
function DScriptGetFormatSyntaxArgIgnore: AnsiString; stdcall; // @addr $67D488 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgIgnore(const val: AnsiString); stdcall; // @addr $67D498
function DScriptGetFormatSyntaxArgRestore: AnsiString; stdcall; // @addr $67D4A8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFormatSyntaxArgRestore(const val: AnsiString); stdcall; // @addr $67D4B8
function DScriptFormatPosToTextPos(const val: AnsiString; const pos: Integer): Integer; stdcall; // @addr $67D4C8
procedure DScriptFormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single); stdcall; // @addr $67D4DC
function DScriptFormatRefCount(const val: AnsiString): Integer; stdcall; // @addr $67D5EC
function DScriptFormatRefData(const val: AnsiString; const refind: Integer; var refpos: Integer; var refarg, refval: AnsiString): Boolean; stdcall; // @addr $67D5FC
function DScriptFormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: AnsiString; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single): Boolean; stdcall; // @addr $67D61C
function DScriptFormatTagData(const val: AnsiString; const tagind: Integer; var tag: AnsiString; var tagpos, taglen: Integer; var tagarg: AnsiString): Boolean; stdcall; // @addr $67D740
function DScriptFormatGetGUIElementTextTagData(index, tagind: Integer; var tag: AnsiString; var tagpos, taglen: Integer; var tagarg: AnsiString; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single): Boolean; stdcall; // @addr $67D764
function DScriptFormatTagCount(const val: AnsiString; tag: AnsiString): Integer; stdcall; // @addr $67D88C
function DScriptFormatTagCountData(const val: AnsiString; var color, style, refer: Integer; var justtext: AnsiString): Integer; stdcall; // @addr $67D8D8
function DScriptFormatStyleTagCount(const val: AnsiString): Integer; stdcall; // @addr $67D8F8
function DScriptFormatColorTagCount(const val: AnsiString): Integer; stdcall; // @addr $67D908
function DScriptFormatGetJustTextWithoutTags(const val: AnsiString; tag: AnsiString): AnsiString; stdcall; // @addr $67D918 @ida "void __stdcall $name(char **a_Result, char * a_val, char * a_tag);"
function DScriptFormatIsHexString(hex: AnsiString): Boolean; stdcall; // @addr $67D960
function DScriptFormatColorToHex3(c0, c1, c2: Single): AnsiString; stdcall; // @addr $67D9A8 @ida "void __stdcall $name(char **a_Result, float a_c0, float a_c1, float a_c2);"
function DScriptFormatColorToHex4(c0, c1, c2, c3: Single): AnsiString; stdcall; // @addr $67D9D4 @ida "void __stdcall $name(char **a_Result, float a_c0, float a_c1, float a_c2, float a_c3);"
procedure DScriptFormatHexToColor3(hex: AnsiString; var c0, c1, c2: Single); stdcall; // @addr $67DA00
procedure DScriptFormatHexToColor4(hex: AnsiString; var c0, c1, c2, c3: Single); stdcall; // @addr $67DA7C
procedure DScriptGUIElementAddDelayTimeFree(index: Integer; time: Single); stdcall; // @addr $67DB04
function DScriptGUIElementIsDelayTimeFree(index: Integer): Boolean; stdcall; // @addr $67DB38
procedure DScriptGUIElementRemoveDelayTimeFree(index: Integer); stdcall; // @addr $67DB70
function DScriptGUIEventToParent(index: Integer): Boolean; stdcall; // @addr $67DBA0
function DScriptGUIEventToInherited(index: Integer): Boolean; stdcall; // @addr $67DBD4
procedure DScriptGUIEventAccepted(index: Integer); stdcall; // @addr $67DC08
function DScriptGUIIsEventAccepted(index: Integer): Boolean; stdcall; // @addr $67DC38
function DScriptGUIEventInfo: AnsiString; stdcall; // @addr $67DC6C @ida "void __stdcall $name(char **a_Result);"
function DScriptGUIEventSender: Integer; stdcall; // @addr $67DC98
function DScriptGUIDelayTimeExecAdd(const state: AnsiString; const time: Single; const uniq: Boolean): Integer; stdcall; // @addr $67DCAC
procedure DScriptGUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean); stdcall; // @addr $67DCD0
procedure DScriptGUIDelayTimeExecClear(const evaluate: Boolean); stdcall; // @addr $67DCF0
function DScriptGUIDelayTimeExecCount: Integer; stdcall; // @addr $67DD0C
function DScriptGUIDelayTimeExecFind(const state: AnsiString): Integer; stdcall; // @addr $67DD20
procedure DScriptGUIDelayTimeExecEvaluate(const ind: Integer); stdcall; // @addr $67DD3C
function DScriptGUIDelayTimeExecNextIndex: Integer; stdcall; // @addr $67DD58
procedure DScriptGUIDelayTimeExecGet(const ind: Integer; var state: AnsiString; var time: Single); stdcall; // @addr $67DD6C
function DScriptGetGUIEventStateOnMouseWheel: AnsiString; stdcall; // @addr $67DDB8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGUIEventStateOnMouseWheel(const state: AnsiString); stdcall; // @addr $67DDDC
function DScriptGetGUIEventMouseWheelDelta: Integer; stdcall; // @addr $67DE00
function DScriptGetGUIFontCollectionFileName: AnsiString; stdcall; // @addr $67DE14 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGUIFontCollectionFileName(const val: AnsiString); stdcall; // @addr $67DE34
procedure DScriptGUIResetFonts; stdcall; // @addr $67DE50
procedure DScriptGUIShowCursor(show: Boolean); stdcall; // @addr $67DE68
procedure DScriptGUISetCursorPos(screenx, screeny: Integer); stdcall; // @addr $67DE78
procedure DScriptGUIGetCursorPos(var screenx: Integer; var screeny: Integer); stdcall; // @addr $67DE8C
function DScriptGUIGetScreenWidth: Integer; stdcall; // @addr $67DEB0
function DScriptGUIGetScreenHeight: Integer; stdcall; // @addr $67DEB8
procedure DScriptGUIMiniMapExcludePlayersClear; stdcall; // @addr $67DEC0
procedure DScriptGUIMiniMapExcludePlayersAdd(const playername: AnsiString); stdcall; // @addr $67DEE0
procedure DScriptGUIMiniMapIncludePlayersClear; stdcall; // @addr $67DF98
procedure DScriptGUIMiniMapIncludePlayersAdd(const playername: AnsiString); stdcall; // @addr $67DFB8
function DScriptGetGUIMiniMapLayer: Integer; stdcall; // @addr $67E070
procedure DScriptSetGUIMiniMapLayer(i: Integer); stdcall; // @addr $67E08C
function DScriptGetGUIClipboardAsText: AnsiString; stdcall; // @addr $67E0B0 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGUIClipboardAsText(const v: AnsiString); stdcall; // @addr $67E0C4
function DScriptGetGUIProgressControlThread: Boolean; stdcall; // @addr $67E0D8
procedure DScriptSetGUIProgressControlThread(const v: Boolean); stdcall; // @addr $67E0EC
function DScriptGetGUIProgressControlPriority: Integer; stdcall; // @addr $67E108
procedure DScriptSetGUIProgressControlPriority(const v: Integer); stdcall; // @addr $67E120

implementation

uses XTypes, XGameObject, OSWCrossPlatform, OSWVectorTypes, Graphics, Forms, Controls, {$IFDEF LINUX}MouseAndKeyInput{$ELSE}Windows{$ENDIF}, OSWTexture, Clipbrd, OSWUtils, OSWScreen, Types, OSWSerializer, OSWKeyboard, XMMPrimitives, XProgressBar, XPlayer, XGroup, XMaterialLibraryInterface, XMisc, OSWContext, OSWFullScreenViewer, XCursor, OSWGraphicsFormats, OSWApplicationFileIO{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function GuiObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterGuiControlTree(Control: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if Control = nil then Exit;
  for I := Control.GetCount - 1 downto 0 do
    UnregisterGuiControlTree(Control.Get(I));
  ScriptUnregisterObj(Control);
end;
{$ENDIF}
{$ENDIF}

var
  LastSnapshotFileName: AnsiString = ''; // @addr $8FA3B0

{ @routine $665CC8 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure SetGUIValue(const key: String; const value: String)', @DScriptSetGUIValue);
  ScriptUnit.CreateFunction(' function GetGUIValue(const key: String): String', @DScriptGetGUIValue);
  ScriptUnit.CreateFunction('procedure SetGUIIntValue(const key: String; value: Integer)', @DScriptSetGUIIntValue);
  ScriptUnit.CreateFunction(' function GetGUIIntValue(const key: String): Integer', @DScriptGetGUIIntValue);
  ScriptUnit.CreateFunction('procedure SetGUIFloatValue(const key: String; value: Float)', @DScriptSetGUIFloatValue);
  ScriptUnit.CreateFunction(' function GetGUIFloatValue(const key: String): Float', @DScriptGetGUIFloatValue);
  ScriptUnit.CreateFunction(' function GetGUIBoolValue(const key: String): Boolean', @DScriptGetGUIBoolValue);
  ScriptUnit.CreateFunction('procedure SetGUIBoolValue(const key: String; value: Boolean)', @DScriptSetGUIBoolValue);
  ScriptUnit.CreateFunction('procedure SetGUIValueInd(index: Integer; const value: String)', @DScriptSetGUIValueInd);
  ScriptUnit.CreateFunction(' function GetGUIValueInd(index: Integer): String', @DScriptGetGUIValueInd);
  ScriptUnit.CreateFunction(' function GetGUIIntValueInd(index: Integer): Integer', @DScriptGetGUIIntValueInd);
  ScriptUnit.CreateFunction('procedure SetGUIIntValueInd(index: Integer; value: Integer)', @DScriptSetGUIIntValueInd);
  ScriptUnit.CreateFunction(' function GetGUIFloatValueInd(index: Integer): Float', @DScriptGetGUIFloatValueInd);
  ScriptUnit.CreateFunction('procedure SetGUIFloatValueInd(index: Integer; value: Float)', @DScriptSetGUIFloatValueInd);
  ScriptUnit.CreateFunction(' function GetGUIBoolValueInd(index: Integer): Boolean', @DScriptGetGUIBoolValueInd);
  ScriptUnit.CreateFunction('procedure SetGUIBoolValueInd(index: Integer; value: Boolean)', @DScriptSetGUIBoolValueInd);
  ScriptUnit.CreateFunction('procedure GUIExecuteState(const state: String)', @DScriptGUIExecuteState);
  ScriptUnit.CreateFunction(' function GetGUIBaseControlVisible(): Boolean', @DScriptGetGUIBaseControlVisible);
  ScriptUnit.CreateFunction('procedure SetGUIBaseControlVisible(visible: Boolean)', @DScriptSetGUIBaseControlVisible);
  ScriptUnit.CreateFunction('procedure GUIBaseControlClear()', @DScriptGUIBaseControlClear);
  ScriptUnit.CreateFunction('procedure GUIClearElements()', @DScriptGUIClearElements);
  ScriptUnit.CreateFunction('procedure GUIDelayClearElements()', @DScriptGUIDelayClearElements);
  ScriptUnit.CreateFunction(' function GetGUIElementParentByIndex(aindex: Integer): Integer', @DScriptGetGUIElementParentByIndex);
  ScriptUnit.CreateFunction(' function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer', @DScriptGetGUIElementChildrenByIndex);
  ScriptUnit.CreateFunction(' function GetGUIElementChildrenCount(ahandle: Integer): Integer', @DScriptGetGUIElementChildrenCount);
  ScriptUnit.CreateFunction(' function AddNewElementTop(const buttonname: String; const elementname: String; tag: Integer): Integer', @DScriptAddNewElementTop);
  ScriptUnit.CreateFunction(' function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer', @DScriptAddNewElementParent);
  ScriptUnit.CreateFunction(' function AddNewElementContainer(const elementname: String; parent: Integer): Integer', @DScriptAddNewElementContainer);
  ScriptUnit.CreateFunction(' function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer', @DScriptAddNewElementTopByClassName);
  ScriptUnit.CreateFunction(' function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer', @DScriptAddNewElementByClassNameParent);
  ScriptUnit.CreateFunction(' function AddNewElementLayer(index: Integer; const buttonname: String): Integer', @DScriptAddNewElementLayer);
  ScriptUnit.CreateFunction(' function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer): Integer', @DScriptGetGUIElementIndexByNameParent);
  ScriptUnit.CreateFunction(' function GetGUIElementTopIndexByName(const elementname: String): Integer', @DScriptGetGUIElementTopIndexByName);
  ScriptUnit.CreateFunction(' function GetGUIElementNameByIndex(index: Integer): String', @DScriptGetGUIElementNameByIndex);
  ScriptUnit.CreateFunction(' function GetGUIElementPositionX(index: Integer): Integer', @DScriptGetGUIElementPositionX);
  ScriptUnit.CreateFunction(' function GetGUIElementPositionY(index: Integer): Integer', @DScriptGetGUIElementPositionY);
  ScriptUnit.CreateFunction('procedure SetGUIElementPositionX(index: Integer; x: Integer)', @DScriptSetGUIElementPositionX);
  ScriptUnit.CreateFunction('procedure SetGUIElementPositionY(index: Integer; y: Integer)', @DScriptSetGUIElementPositionY);
  ScriptUnit.CreateFunction('procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer)', @DScriptSetGUIElementPosition);
  ScriptUnit.CreateFunction('procedure SetGUIElementScale(index: Integer; x: Float; y: Float)', @DScriptSetGUIElementScale);
  ScriptUnit.CreateFunction('procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float)', @DScriptGetGUIElementScale);
  ScriptUnit.CreateFunction(' function GetGUIElementScaleX(index: Integer): Float', @DScriptGetGUIElementScaleX);
  ScriptUnit.CreateFunction(' function GetGUIElementScaleY(index: Integer): Float', @DScriptGetGUIElementScaleY);
  ScriptUnit.CreateFunction('procedure SetGUIElementScaleX(index: Integer; x: Float)', @DScriptSetGUIElementScaleX);
  ScriptUnit.CreateFunction('procedure SetGUIElementScaleY(index: Integer; y: Float)', @DScriptSetGUIElementScaleY);
  ScriptUnit.CreateFunction(' function GetGUIElementVAlign(index: Integer): String', @DScriptGetGUIElementVAlign);
  ScriptUnit.CreateFunction(' function GetGUIElementHAlign(index: Integer): String', @DScriptGetGUIElementHAlign);
  ScriptUnit.CreateFunction('procedure SetGUIElementVAlign(index: Integer; const valign: String)', @DScriptSetGUIElementVAlign);
  ScriptUnit.CreateFunction('procedure SetGUIElementHAlign(index: Integer; const halign: String)', @DScriptSetGUIElementHAlign);
  ScriptUnit.CreateFunction('procedure SetGUIElementAlign(index: Integer; const halign: String; const valign: String)', @DScriptSetGUIElementAlign);
  ScriptUnit.CreateFunction('procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer)', @DScriptSetGUIElementTextAlign);
  ScriptUnit.CreateFunction('procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer)', @DScriptGetGUIElementTextAlign);
  ScriptUnit.CreateFunction('procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)', @DScriptGetGUIElementAlignPosition);
  ScriptUnit.CreateFunction('procedure RemoveGUIElement(index: Integer)', @DScriptRemoveGUIElement);
  ScriptUnit.CreateFunction('procedure RemoveGUIChildren(index: Integer)', @DScriptRemoveGUIChildren);
  ScriptUnit.CreateFunction('procedure DestroyGUIElement(index: Integer)', @DScriptDestroyGUIElement);
  ScriptUnit.CreateFunction('procedure DestroyGUIChildren(index: Integer)', @DScriptDestroyGUIChildren);
  ScriptUnit.CreateFunction('procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer)', @DScriptAttachGUIElementToElement);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapVisible(): Boolean', @DScriptGetGUIMiniMapVisible);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapVisible(visible: Boolean)', @DScriptSetGUIMiniMapVisible);
  ScriptUnit.CreateFunction(' function GetGUIElementVisible(index: Integer): Boolean', @DScriptGetGUIElementVisible);
  ScriptUnit.CreateFunction('procedure SetGUIElementVisible(index: Integer; visible: Boolean)', @DScriptSetGUIElementVisible);
  ScriptUnit.CreateFunction(' function GetGUIElementInstanced(index: Integer): Boolean', @DScriptGetGUIElementInstanced);
  ScriptUnit.CreateFunction('procedure SetGUIElementInstanced(index: Integer; instanced: Boolean)', @DScriptSetGUIElementInstanced);
  ScriptUnit.CreateFunction(' function GetGUIElementAbsScaled(index: Integer): Boolean', @DScriptGetGUIElementAbsScaled);
  ScriptUnit.CreateFunction('procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean)', @DScriptSetGUIElementAbsScaled);
  ScriptUnit.CreateFunction('procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer)', @DScriptSetGUIElementBlink);
  ScriptUnit.CreateFunction(' function GetGUIElementBlink(index: Integer): Boolean', @DScriptGetGUIElementBlink);
  ScriptUnit.CreateFunction('procedure SetGUIElementBlinkMode(index: Integer; mode: Integer)', @DScriptSetGUIElementBlinkMode);
  ScriptUnit.CreateFunction(' function GetGUIElementBlinkMode(index: Integer): Integer', @DScriptGetGUIElementBlinkMode);
  ScriptUnit.CreateFunction('procedure GUIMiniMapUpdate()', @DScriptGUIMiniMapUpdate);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapWidth(): Float', @DScriptGetGUIMiniMapWidth);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapHeight(): Float', @DScriptGetGUIMiniMapHeight);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapWidth(width: Float)', @DScriptSetGUIMiniMapWidth);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapHeight(height: Float)', @DScriptSetGUIMiniMapHeight);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapTextureSize(width, height: Integer)', @DScriptSetGUIMiniMapTextureSize);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapTextureWidth(): Integer', @DScriptGetGUIMiniMapTextureWidth);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapTextureHeight(): Integer', @DScriptGetGUIMiniMapTextureHeight);
  ScriptUnit.CreateFunction('procedure GUIMiniMapSaveToBitmap(const filename: String)', @DScriptGUIMiniMapSaveToBitmap);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapUseCustomMaterial: Boolean', @DScriptGetGUIMiniMapUseCustomMaterial);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean)', @DScriptSetGUIMiniMapUseCustomMaterial);
  ScriptUnit.CreateFunction('procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String)', @DScriptGUIMiniMapLoadCustomMaterialFromTextFile);
  ScriptUnit.CreateFunction('procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String)', @DScriptGUIMiniMapLoadCustomTextureFromImageFile);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapVAlign(): String', @DScriptGetGUIMiniMapVAlign);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapHAlign(): String', @DScriptGetGUIMiniMapHAlign);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapVAlign(const valign: String)', @DScriptSetGUIMiniMapVAlign);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapHAlign(const halign: String)', @DScriptSetGUIMiniMapHAlign);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPositionX(): Float', @DScriptGetGUIMiniMapPositionX);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPositionY(): Float', @DScriptGetGUIMiniMapPositionY);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPositionZ(): Float', @DScriptGetGUIMiniMapPositionZ);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float)', @DScriptSetGUIMiniMapPosition);
  ScriptUnit.CreateFunction(' function GetMiniMapFrustumVisible(): Boolean', @DScriptGetMiniMapFrustumVisible);
  ScriptUnit.CreateFunction('procedure SetMiniMapFrustumVisible(frustumvisible: Boolean)', @DScriptSetMiniMapFrustumVisible);
  ScriptUnit.CreateFunction(' function GetGUIElementWidth(index: Integer): Integer', @DScriptGetGUIElementWidth);
  ScriptUnit.CreateFunction(' function GetGUIElementHeight(index: Integer): Integer', @DScriptGetGUIElementHeight);
  ScriptUnit.CreateFunction('procedure SetGUIElementWidth(index: Integer; width: Integer)', @DScriptSetGUIElementWidth);
  ScriptUnit.CreateFunction('procedure SetGUIElementHeight(index: Integer; height: Integer)', @DScriptSetGUIElementHeight);
  ScriptUnit.CreateFunction(' function GetGUIElementLogicWidth(index: Integer): Integer', @DScriptGetGUIElementLogicWidth);
  ScriptUnit.CreateFunction(' function GetGUIElementLogicHeight(index: Integer): Integer', @DScriptGetGUIElementLogicHeight);
  ScriptUnit.CreateFunction('procedure SetGUIElementLogicWidth(index: Integer; width: Integer)', @DScriptSetGUIElementLogicWidth);
  ScriptUnit.CreateFunction('procedure SetGUIElementLogicHeight(index: Integer; height: Integer)', @DScriptSetGUIElementLogicHeight);
  ScriptUnit.CreateFunction('procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer)', @DScriptSetGUIElementRect);
  ScriptUnit.CreateFunction('procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer)', @DScriptSetGUIElementLogicRect);
  ScriptUnit.CreateFunction('procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer)', @DScriptSetGUIElementAllRect);
  ScriptUnit.CreateFunction('procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)', @DScriptSetGUIElementPositionRect);
  ScriptUnit.CreateFunction('procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)', @DScriptSetGUIElementLogicPositionRect);
  ScriptUnit.CreateFunction('procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)', @DScriptSetGUIElementAllPositionRect);
  ScriptUnit.CreateFunction('procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)', @DScriptGetGUIElementBoundingBox);
  ScriptUnit.CreateFunction('procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)', @DScriptGetGUIElementBoundingLogicBox);
  ScriptUnit.CreateFunction('procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float)', @DScriptSetGUIElementTileScales);
  ScriptUnit.CreateFunction('procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float)', @DScriptGetGUIElementTileScales);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateLeft(): Boolean', @DScriptGetGUIShiftStateLeft);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateRight(): Boolean', @DScriptGetGUIShiftStateRight);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateMiddle(): Boolean', @DScriptGetGUIShiftStateMiddle);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateDouble(): Boolean', @DScriptGetGUIShiftStateDouble);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateShift(): Boolean', @DScriptGetGUIShiftStateShift);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateAlt(): Boolean', @DScriptGetGUIShiftStateAlt);
  ScriptUnit.CreateFunction(' function GetGUIShiftStateCtrl(): Boolean', @DScriptGetGUIShiftStateCtrl);
  ScriptUnit.CreateFunction(' function IsKeyDown(vk: Integer): Boolean', @DScriptIsKeyDown);
  ScriptUnit.CreateFunction(' function KeyPressed(minvkcode: Integer): Integer', @DScriptKeyPressed);
  ScriptUnit.CreateFunction(' function IsKeyDownByName(const sname: String): Boolean', @DScriptIsKeyDownByName);
  ScriptUnit.CreateFunction(' function GetKeyCodeByName(const sname: String): Integer', @DScriptGetKeyCodeByName);
  ScriptUnit.CreateFunction(' function GetKeyNameByCode(code: Integer): String', @DScriptGetKeyNameByCode);
  ScriptUnit.CreateFunction('procedure GUIUpdateKeys', @DScriptGUIUpdateKeys);
  ScriptUnit.CreateFunction(' function GUIUpdateKeysUpState: Boolean', @DScriptGUIUpdateKeysUpState);
  ScriptUnit.CreateFunction('procedure GUIProgressShortcuts', @DScriptGUIProgressShortcuts);
  ScriptUnit.CreateFunction('procedure SetGUIElementCursorByName(index: Integer; const cursor: String)', @DScriptSetGUIElementCursorByName);
  ScriptUnit.CreateFunction('procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer)', @DScriptSetGUIElementCursorByIndex);
  ScriptUnit.CreateFunction(' function GetGUIElementCursorByName(index: Integer): String', @DScriptGetGUIElementCursorByName);
  ScriptUnit.CreateFunction(' function GetGUIElementCursorByIndex(index: Integer): Integer', @DScriptGetGUIElementCursorByIndex);
  ScriptUnit.CreateFunction('procedure SetGUICursorByName(const cursor: String)', @DScriptSetGUICursorByName);
  ScriptUnit.CreateFunction('procedure SetGUICursorByIndex(cursor: Integer)', @DScriptSetGUICursorByIndex);
  ScriptUnit.CreateFunction(' function GetGUICursorByName(): String', @DScriptGetGUICursorByName);
  ScriptUnit.CreateFunction(' function GetGUICursorByIndex(): Integer', @DScriptGetGUICursorByIndex);
  ScriptUnit.CreateFunction('procedure SetGUIDirectCursorByName(const value: String)', @DScriptSetGUIDirectCursorByName);
  ScriptUnit.CreateFunction('procedure SetGUIDirectCursorByIndex(value: Integer)', @DScriptSetGUIDirectCursorByIndex);
  ScriptUnit.CreateFunction(' function GetGUIDirectCursorByName(): String', @DScriptGetGUIDirectCursorByName);
  ScriptUnit.CreateFunction(' function GetGUIDirectCursorByIndex(): Integer', @DScriptGetGUIDirectCursorByIndex);
  ScriptUnit.CreateFunction('procedure GUIDirectCursorUpdate', @DScriptGUIDirectCursorUpdate);
  ScriptUnit.CreateFunction('procedure SetGUISelectionEnable(enable: Boolean)', @DScriptSetGUISelectionEnable);
  ScriptUnit.CreateFunction(' function GetGUISelectionEnable(): Boolean', @DScriptGetGUISelectionEnable);
  ScriptUnit.CreateFunction('procedure SetGUIElementPressState(index: Integer; const statename: String)', @DScriptSetGUIElementPressState);
  ScriptUnit.CreateFunction(' function GetGUIElementPressState(index: Integer): String', @DScriptGetGUIElementPressState);
  ScriptUnit.CreateFunction('procedure GUIElementEmulatePress(index: Integer)', @DScriptGUIElementEmulatePress);
  ScriptUnit.CreateFunction(' function GetGUIElementFont(index: Integer): String', @DScriptGetGUIElementFont);
  ScriptUnit.CreateFunction('procedure SetGUIElementFont(index: Integer; const font: String)', @DScriptSetGUIElementFont);
  ScriptUnit.CreateFunction('procedure SetGUIElementText(index: Integer; const text: String)', @DScriptSetGUIElementText);
  ScriptUnit.CreateFunction(' function GetGUIElementText(index: Integer): String', @DScriptGetGUIElementText);
  ScriptUnit.CreateFunction('procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer)', @DScriptSetGUIElementWideText);
  ScriptUnit.CreateFunction('procedure GetGUIElementWideText(index: Integer; atowidearg: Integer)', @DScriptGetGUIElementWideText);
  ScriptUnit.CreateFunction(' function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean', @DScriptGetGUIElementTextRect);
  ScriptUnit.CreateFunction(' function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean', @DScriptGetGUIElementWideTextRect);
  ScriptUnit.CreateFunction('procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)', @DScriptSetGUIElementColor);
  ScriptUnit.CreateFunction('procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float)', @DScriptSetGUIElementBlinkColor);
  ScriptUnit.CreateFunction('procedure SetGUIElementUserBlend(index: Integer; aalpha: Float)', @DScriptSetGUIElementUserBlend);
  ScriptUnit.CreateFunction(' function GetGUIElementUserBlend(index: Integer): Float', @DScriptGetGUIElementUserBlend);
  ScriptUnit.CreateFunction('procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean)', @DScriptSetGUIElementUseUserColor);
  ScriptUnit.CreateFunction(' function GetGUIElementUseUserColor(const index: Integer): Boolean', @DScriptGetGUIElementUseUserColor);
  ScriptUnit.CreateFunction('procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float)', @DScriptSetGUIElementUserColor);
  ScriptUnit.CreateFunction('procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float)', @DScriptGetGUIElementUserColor);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime: Float)', @DScriptSetGUIElementFadingTimes);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean)', @DScriptSetGUIElementFadeInEnabled);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean)', @DScriptSetGUIElementFadeOutEnabled);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean)', @DScriptSetGUIElementFadeRecursiveEnabled);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadeCount(index: Integer; acount: Integer)', @DScriptSetGUIElementFadeCount);
  ScriptUnit.CreateFunction('procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean)', @DScriptSetGUIElementFreezeEnabled);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean)', @DScriptSetGUIElementFadeAutoDestroy);
  ScriptUnit.CreateFunction('procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean)', @DScriptSetGUIElementFadeStart);
  ScriptUnit.CreateFunction(' function CreateGUIMiniMapPrimitive(const name: String): Integer', @DScriptCreateGUIMiniMapPrimitive);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float)', @DScriptSetGUIMiniMapPrimitivePosition);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float)', @DScriptSetGUIMiniMapPrimitiveDirection);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer)', @DScriptSetGUIMiniMapPrimitiveTag);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String)', @DScriptSetGUIMiniMapPrimitiveName);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount: Integer)', @DScriptSetGUIMiniMapPrimitiveBlink);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean)', @DScriptSetGUIMiniMapPrimitiveVisible);
  ScriptUnit.CreateFunction('procedure GUIMiniMapPrimitivesClear()', @DScriptGUIMiniMapPrimitivesClear);
  ScriptUnit.CreateFunction('procedure RemoveGUIMiniMapPrimitive(index: Integer)', @DScriptRemoveGUIMiniMapPrimitive);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPrimitiveTag(index: Integer): Integer', @DScriptGetGUIMiniMapPrimitiveTag);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean', @DScriptGetGUIMiniMapPrimitiveVisible);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPrimitivesCount(): Integer', @DScriptGetGUIMiniMapPrimitivesCount);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer', @DScriptGetGUIMiniMapPrimitiveIndexOfTag);
  ScriptUnit.CreateFunction('procedure SetGUIMinimapZoom(zoom: Float)', @DScriptSetGUIMinimapZoom);
  ScriptUnit.CreateFunction(' function GetGUIMinimapZoom(): Float', @DScriptGetGUIMinimapZoom);
  ScriptUnit.CreateFunction('procedure SetGUILoadProgressBarActiveIndex(index: Integer)', @DScriptSetGUILoadProgressBarActiveIndex);
  ScriptUnit.CreateFunction('procedure SetGUILoadProgressBarActiveName(const name: String)', @DScriptSetGUILoadProgressBarActiveName);
  ScriptUnit.CreateFunction('procedure SetGUISaveProgressBarActiveIndex(index: Integer)', @DScriptSetGUISaveProgressBarActiveIndex);
  ScriptUnit.CreateFunction('procedure SetGUISaveProgressBarActiveName(const name: String)', @DScriptSetGUISaveProgressBarActiveName);
  ScriptUnit.CreateFunction(' function GetGUISaveProgressBarActiveIndex(): Integer', @DScriptGetGUISaveProgressBarActiveIndex);
  ScriptUnit.CreateFunction(' function GetGUISaveProgressBarActiveName(): String', @DScriptGetGUISaveProgressBarActiveName);
  ScriptUnit.CreateFunction(' function GetGUILoadProgressBarActiveIndex(): Integer', @DScriptGetGUILoadProgressBarActiveIndex);
  ScriptUnit.CreateFunction(' function GetGUILoadProgressBarActiveName(): String', @DScriptGetGUILoadProgressBarActiveName);
  ScriptUnit.CreateFunction(' function GetGUIProgressBarElementHandle(): Integer', @DScriptGetGUIProgressBarElementHandle);
  ScriptUnit.CreateFunction('procedure SetGUPProgressBarFullScreen(value: Boolean)', @DScriptSetGUPProgressBarFullScreen);
  ScriptUnit.CreateFunction(' function GetGUPProgressBarFullScreen(): Boolean', @DScriptGetGUPProgressBarFullScreen);
  ScriptUnit.CreateFunction('procedure ReloadGUILoadProgressBar()', @DScriptReloadGUILoadProgressBar);
  ScriptUnit.CreateFunction('procedure ReloadGUISaveProgressBar()', @DScriptReloadGUISaveProgressBar);
  ScriptUnit.CreateFunction('procedure SetGUIElementSelStart(index: Integer; selstart: Integer)', @DScriptSetGUIElementSelStart);
  ScriptUnit.CreateFunction('procedure SetGUIElementEditChar(index: Integer; const editchar: String)', @DScriptSetGUIElementEditChar);
  ScriptUnit.CreateFunction('procedure SetGUIElementEditFilter(index: Integer; const editchar: String)', @DScriptSetGUIElementEditFilter);
  ScriptUnit.CreateFunction('procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean)', @DScriptSetGUIElementEditMultiLineMode);
  ScriptUnit.CreateFunction(' function GetGUIElementEditMultiLineMode(index: Integer): Boolean', @DScriptGetGUIElementEditMultiLineMode);
  ScriptUnit.CreateFunction('procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer)', @DScriptSetGUIElementMaxTextLength);
  ScriptUnit.CreateFunction('procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integer)', @DScriptRegisterGUIShortcut);
  ScriptUnit.CreateFunction(' function GetRegisterGUIShortcut(const name: String): String', @DScriptGetRegisterGUIShortcut);
  ScriptUnit.CreateFunction(' function IsGUIShortcutPressed(const name: String): Boolean', @DScriptIsGUIShortcutPressed);
  ScriptUnit.CreateFunction('procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String; const shortcut: String; const signoreshift: String; const presstype: String; const executestate: String; tag: Integer)', @DScriptRegisterGUIShortcutIgnoreShift);
  ScriptUnit.CreateFunction('procedure UnregisterGUIShortcut(const name: String)', @DScriptUnregisterGUIShortcut);
  ScriptUnit.CreateFunction('procedure UnregisterGUIAllShortcuts()', @DScriptUnregisterGUIAllShortcuts);
  ScriptUnit.CreateFunction('procedure EmulateGUIShortcut(const name: String)', @DScriptEmulateGUIShortcut);
  ScriptUnit.CreateFunction('procedure GUIStoreElementToFile(index: Integer; const filename: String)', @DScriptGUIStoreElementToFile);
  ScriptUnit.CreateFunction('procedure GUISetupElementFromFile(index: Integer; const filename: String)', @DScriptGUISetupElementFromFile);
  ScriptUnit.CreateFunction('procedure GUISetupElementFromCollection(index: Integer; const itemname: String)', @DScriptGUISetupElementFromCollection);
  ScriptUnit.CreateFunction('procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)', @DScriptSetGUIVisibleStretchBrushVisualizer);
  ScriptUnit.CreateFunction(' function GetGUIVisibleStretchBrushVisualizer(): Boolean', @DScriptGetGUIVisibleStretchBrushVisualizer);
  ScriptUnit.CreateFunction('procedure SetGUIVisibleStretchBrushRender(brender: Boolean)', @DScriptSetGUIVisibleStretchBrushRender);
  ScriptUnit.CreateFunction('procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean)', @DScriptSetGUIStretchBrushRenderAddMode);
  ScriptUnit.CreateFunction('procedure SetGUIElementTag(index: Integer; tag: Integer)', @DScriptSetGUIElementTag);
  ScriptUnit.CreateFunction(' function GetGUIElementTag(index: Integer): Integer', @DScriptGetGUIElementTag);
  ScriptUnit.CreateFunction('procedure SetGUIElementStringTag(index: Integer; const tag: String)', @DScriptSetGUIElementStringTag);
  ScriptUnit.CreateFunction(' function GetGUIElementStringTag(index: Integer): String', @DScriptGetGUIElementStringTag);
  ScriptUnit.CreateFunction(' function GetGUIElementHint(index: Integer): String', @DScriptGetGUIElementHint);
  ScriptUnit.CreateFunction('procedure SetGUIElementHint(index: Integer; const hint: String)', @DScriptSetGUIElementHint);
  ScriptUnit.CreateFunction('procedure SetGUIClickStretchLogicByIndex(logicindex: Integer)', @DScriptSetGUIClickStretchLogicByIndex);
  ScriptUnit.CreateFunction(' function GetGUIClickStretchLogicIndex(): Integer', @DScriptGetGUIClickStretchLogicIndex);
  ScriptUnit.CreateFunction('procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean)', @DScriptSetGUIAllowEvents);
  ScriptUnit.CreateFunction('procedure SetGUIAllowDrag(index: Integer; drag: Boolean)', @DScriptSetGUIAllowDrag);
  ScriptUnit.CreateFunction('procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean)', @DScriptGetGUIAllowEvents);
  ScriptUnit.CreateFunction('procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean)', @DScriptSetGUIAllowMouseButtons);
  ScriptUnit.CreateFunction('procedure SetGUIElementMaterial(index: Integer; const material: String)', @DScriptSetGUIElementMaterial);
  ScriptUnit.CreateFunction(' function GetGUIElementMaterial(index: Integer): String', @DScriptGetGUIElementMaterial);
  ScriptUnit.CreateFunction('procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: String)', @DScriptSetGUIElementStateMaterial);
  ScriptUnit.CreateFunction(' function GetGUIElementStateNormalMaterial(index: Integer): String', @DScriptGetGUIElementStateNormalMaterial);
  ScriptUnit.CreateFunction(' function GetGUIElementStateHoverMaterial(index: Integer): String', @DScriptGetGUIElementStateHoverMaterial);
  ScriptUnit.CreateFunction('procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer)', @DScriptSetGUIElementMaterialOffset);
  ScriptUnit.CreateFunction(' function GetGUICmdCount(): Integer', @DScriptGetGUICmdCount);
  ScriptUnit.CreateFunction(' function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer', @DScriptGetGUICmdButtonHandleByCmdIndex);
  ScriptUnit.CreateFunction(' function GetGUICmdIndexByCmdName(const cmdname: String): Integer', @DScriptGetGUICmdIndexByCmdName);
  ScriptUnit.CreateFunction(' function GetGUICmdNameByCmdIndex(cmdindex: Integer): String', @DScriptGetGUICmdNameByCmdIndex);
  ScriptUnit.CreateFunction(' function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String', @DScriptGetGUICmdButtonNameByCmdIndex);
  ScriptUnit.CreateFunction(' function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean', @DScriptGetGUICmdVisibleByCmdIndex);
  ScriptUnit.CreateFunction(' function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean', @DScriptGetGUICmdEnabledByCmdIndex);
  ScriptUnit.CreateFunction(' function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String', @DScriptGetGUICmdStateNameByCmdIndex);
  ScriptUnit.CreateFunction(' function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean', @DScriptGetGUICmdStateRunByCmdIndex);
  ScriptUnit.CreateFunction('procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String)', @DScriptSetGUICmdStateNameByCmdIndex);
  ScriptUnit.CreateFunction('procedure SetGUIElementEnabled(index: Integer; value: Boolean)', @DScriptSetGUIElementEnabled);
  ScriptUnit.CreateFunction(' function GetGUIElementEnabled(index: Integer): Boolean', @DScriptGetGUIElementEnabled);
  ScriptUnit.CreateFunction('procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var width: Integer; var height: Integer)', @DScriptGetGUIElementFontTextRect);
  ScriptUnit.CreateFunction('procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)', @DScriptGetGUIElementFontWideTextRect);
  ScriptUnit.CreateFunction(' function GetGUIElementFontHeight(const fontname: String): Integer', @DScriptGetGUIElementFontHeight);
  ScriptUnit.CreateFunction('procedure SetGUIElementFontHeight(const fontname: String; const val: Integer)', @DScriptSetGUIElementFontHeight);
  ScriptUnit.CreateFunction(' function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer', @DScriptGetGUIFontCharOffsetX);
  ScriptUnit.CreateFunction('procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer)', @DScriptSetGUIFontCharOffsetX);
  ScriptUnit.CreateFunction(' function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer', @DScriptGetGUIFontCharWidth);
  ScriptUnit.CreateFunction('procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer)', @DScriptSetGUIFontCharWidth);
  ScriptUnit.CreateFunction(' function GetGUIWrappedTextByFont(const fontname: String; const text: String; width: Integer): String', @DScriptGetGUIWrappedTextByFont);
  ScriptUnit.CreateFunction('procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width: Integer)', @DScriptGetGUIWrappedWideTextByFont);
  ScriptUnit.CreateFunction('procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean)', @DScriptSetGUIElementHoverEnabled);
  ScriptUnit.CreateFunction(' function GetGUIElementHoverEnabled(index: Integer): Boolean', @DScriptGetGUIElementHoverEnabled);
  ScriptUnit.CreateFunction('procedure SetGUIElementButtonStyle(index: Integer; const astyle: String)', @DScriptSetGUIElementButtonStyle);
  ScriptUnit.CreateFunction(' function GetGUIElementButtonStyle(index: Integer): String', @DScriptGetGUIElementButtonStyle);
  ScriptUnit.CreateFunction('procedure SetGUIElementChecked(index: Integer; const avalue: Boolean)', @DScriptSetGUIElementChecked);
  ScriptUnit.CreateFunction(' function GetGUIElementChecked(index: Integer): Boolean', @DScriptGetGUIElementChecked);
  ScriptUnit.CreateFunction('procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String)', @DScriptSetGUIElementCurrentProperty);
  ScriptUnit.CreateFunction('procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname: String; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Float)', @DScriptSetGUIElementVisibleProperties);
  ScriptUnit.CreateFunction('procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: String; autoalign: Boolean)', @DScriptSetGUIScrollButtonSource);
  ScriptUnit.CreateFunction('procedure SetGUIScrollBarPosition(index: Integer; apos: Float)', @DScriptSetGUIScrollBarPosition);
  ScriptUnit.CreateFunction(' function GetGUIScrollBarPosition(index: Integer): Float', @DScriptGetGUIScrollBarPosition);
  ScriptUnit.CreateFunction('procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float)', @DScriptSetGUIScrollBarAutoScrollSpeed);
  ScriptUnit.CreateFunction(' function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float', @DScriptGetGUIScrollBarAutoScrollSpeed);
  ScriptUnit.CreateFunction(' function GetGUIElementVScroll(index: Integer): Integer', @DScriptGetGUIElementVScroll);
  ScriptUnit.CreateFunction(' function GetGUIElementHScroll(index: Integer): Integer', @DScriptGetGUIElementHScroll);
  ScriptUnit.CreateFunction('procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean)', @DScriptSetGUIElementAllowScroll);
  ScriptUnit.CreateFunction(' function GetGUIElementAllowScroll(index: Integer): Boolean', @DScriptGetGUIElementAllowScroll);
  ScriptUnit.CreateFunction('procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean)', @DScriptSetGUIScrollEnabled);
  ScriptUnit.CreateFunction(' function GetGUIScrollEnabled(index: Integer): Boolean', @DScriptGetGUIScrollEnabled);
  ScriptUnit.CreateFunction('procedure SetGUIElementName(index: Integer; const name: String)', @DScriptSetGUIElementName);
  ScriptUnit.CreateFunction('procedure SetGUIElementZOrder(index: Integer; z: Integer)', @DScriptSetGUIElementZOrder);
  ScriptUnit.CreateFunction(' function GetGUIElementZOrder(index: Integer): Integer', @DScriptGetGUIElementZOrder);
  ScriptUnit.CreateFunction(' function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer', @DScriptGetGUIElementScrollButtonIndex);
  ScriptUnit.CreateFunction('procedure GUIElementBringToFront(index: Integer)', @DScriptGUIElementBringToFront);
  ScriptUnit.CreateFunction('procedure GUIElementSendToBack(index: Integer)', @DScriptGUIElementSendToBack);
  ScriptUnit.CreateFunction(' function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean', @DScriptGetGUIScrollWindowScrollerVisible);
  ScriptUnit.CreateFunction(' function GetGUIElementFadeStarted(index: Integer): Boolean', @DScriptGetGUIElementFadeStarted);
  ScriptUnit.CreateFunction('procedure SetGUICameraControl(index: Integer)', @DScriptSetGUICameraControl);
  ScriptUnit.CreateFunction('procedure GetGUIPreviousMouseCoord(var ax, ay: Integer)', @DScriptGetGUIPreviousMouseCoord);
  ScriptUnit.CreateFunction('procedure GetGUICurrentMouseCoord(var ax, ay: Integer)', @DScriptGetGUICurrentMouseCoord);
  ScriptUnit.CreateFunction('procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float)', @DScriptGetCurrentMouseWorldCoord);
  ScriptUnit.CreateFunction(' function GetGUIElementUnderMouse:Integer', @DScriptGetGUIElementUnderMouse);
  ScriptUnit.CreateFunction(' function GetGUIMinimapUnderMouse:Boolean', @DScriptGetGUIMinimapUnderMouse);
  ScriptUnit.CreateFunction('procedure SetGUIElementFocusedHandle(aindex: Integer)', @DScriptSetGUIElementFocusedHandle);
  ScriptUnit.CreateFunction(' function GetGUIElementFocusedByHandle(aindex: Integer): Boolean', @DScriptGetGUIElementFocusedByHandle);
  ScriptUnit.CreateFunction(' function GetGUIFocusedElementHandle: Integer', @DScriptGetGUIFocusedElementHandle);
  ScriptUnit.CreateFunction('procedure GUIInvalidateChildrenPositions(aindex: Integer)', @DScriptGUIInvalidateChildrenPositions);
  ScriptUnit.CreateFunction('procedure GUIInvalidateParentPositions(aindex: Integer)', @DScriptGUIInvalidateParentPositions);
  ScriptUnit.CreateFunction('procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: String)', @DScriptSetGUIElementBackgroundMaterial);
  ScriptUnit.CreateFunction('procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer)', @DScriptSetGUIElementBackgroundSideOffset);
  ScriptUnit.CreateFunction('procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer)', @DScriptSetGUIElementBackgroundCornerOffset);
  ScriptUnit.CreateFunction('procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Float)', @DScriptSetGUIElementBackgroundTextureOffset);
  ScriptUnit.CreateFunction('procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float)', @DScriptGetGUIElementBackgroundTextureOffset);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerMatName(const matname:String)', @DScriptGUISetGroupDataViewerMatName);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerBlinked(avalue:boolean)', @DScriptGUISetGroupDataViewerBlinked);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerBlinkingCount(avalue:integer)', @DScriptGUISetGroupDataViewerBlinkingCount);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float)', @DScriptGUISetGroupDataViewerBlinkingFreq);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerFade(avalue:boolean)', @DScriptGUISetGroupDataViewerFade);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerFadeCount(avalue:integer)', @DScriptGUISetGroupDataViewerFadeCount);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerFadeFreq(avalue:Float)', @DScriptGUISetGroupDataViewerFadeFreq);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerSize(avalue:Float)', @DScriptGUISetGroupDataViewerSize);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerMinDistance(avalue:Float)', @DScriptGUISetGroupDataViewerMinDistance);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerMidDistance(avalue:Float)', @DScriptGUISetGroupDataViewerMidDistance);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerMaxDistance(avalue:Float)', @DScriptGUISetGroupDataViewerMaxDistance);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean)', @DScriptGUISetGroupDataViewerAutoDestroy);
  ScriptUnit.CreateFunction('procedure GUIAddGroupDataViewer(agrhandle:integer)', @DScriptGUIAddGroupDataViewer);
  ScriptUnit.CreateFunction('procedure GUIDeleteGroupDataViewer(agrhandle:integer)', @DScriptGUIDeleteGroupDataViewer);
  ScriptUnit.CreateFunction(' function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean', @DScriptGUIGetGroupDataViewerExist);
  ScriptUnit.CreateFunction('procedure GUIClearGroupDataViewer()', @DScriptGUIClearGroupDataViewer);
  ScriptUnit.CreateFunction('procedure GUIFullClearGroupDataViewer', @DScriptGUIFullClearGroupDataViewer);
  ScriptUnit.CreateFunction('procedure GUIAddGroupDataViewerFixed(agrhandle:integer)', @DScriptGUIAddGroupDataViewerFixed);
  ScriptUnit.CreateFunction('procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer)', @DScriptGUIDeleteGroupDataViewerFixed);
  ScriptUnit.CreateFunction(' function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean', @DScriptGUIGetGroupDataViewerFixedExist);
  ScriptUnit.CreateFunction('procedure GUIClearGroupDataViewerFixed', @DScriptGUIClearGroupDataViewerFixed);
  ScriptUnit.CreateFunction('procedure GUIAddGroupDataViewerZone(agrhandle:integer)', @DScriptGUIAddGroupDataViewerZone);
  ScriptUnit.CreateFunction('procedure GUIDeleteGroupDataViewerZone(agrhandle:integer)', @DScriptGUIDeleteGroupDataViewerZone);
  ScriptUnit.CreateFunction(' function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean', @DScriptGUIGetGroupDataViewerZoneExist);
  ScriptUnit.CreateFunction('procedure GUIClearGroupDataViewerZones', @DScriptGUIClearGroupDataViewerZones);
  ScriptUnit.CreateFunction('procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer)', @DScriptGUISetCurrentGroupDataViewerSelectionByPlayerHandle);
  ScriptUnit.CreateFunction('procedure GUIClearAllPlayersGroupDataViewerSelection', @DScriptGUIClearAllPlayersGroupDataViewerSelection);
  ScriptUnit.CreateFunction('procedure GUIClearGroupDataViewerCurrentSelection', @DScriptGUIClearGroupDataViewerCurrentSelection);
  ScriptUnit.CreateFunction('procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer)', @DScriptGUIAddGroupDataViewerCurrentSelection);
  ScriptUnit.CreateFunction('procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer)', @DScriptGUIDeleteGroupDataViewerCurrentSelection);
  ScriptUnit.CreateFunction(' function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean', @DScriptGUIGetGroupDataViewerCurrentSelectionExist);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionApplyProperties', @DScriptGUICurrentGroupDataViewerSelectionApplyProperties);
  ScriptUnit.CreateFunction('procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean)', @DScriptGUISetGroupDataViewerCurrentSelectionEnabled);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: boolean)', @DScriptGUICurrentGroupDataViewerSelectionBorderRayCastEnabled);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b: Float; a: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderColorInside);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b: Float; a: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderColorOutside);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderSize);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderOffset);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderTouchLength);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderTouchEmptyLength);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean)', @DScriptGUICurrentGroupDataViewerSelectionBorderTouchEnabled);
  ScriptUnit.CreateFunction('procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float)', @DScriptGUICurrentGroupDataViewerSelectionBorderAngleStep);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean)', @DScriptSetGUIListBoxWideMode);
  ScriptUnit.CreateFunction(' function GetGUIListBoxWideMode(index: Integer): Boolean', @DScriptGetGUIListBoxWideMode);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)', @DScriptSetGUIListBoxSelectedMaterialName);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)', @DScriptSetGUIListBoxScrollerMaterialName);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String)', @DScriptSetGUIListBoxMouseTrackMaterialName);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b: Float; a: Float)', @DScriptSetGUIListBoxMouseTrackFontColor);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemsCount(index: Integer): Integer', @DScriptGetGUIListBoxItemsCount);
  ScriptUnit.CreateFunction('procedure GUIListBoxClear(index: Integer)', @DScriptGUIListBoxClear);
  ScriptUnit.CreateFunction('procedure GUIListBoxClearSilent(index: Integer)', @DScriptGUIListBoxClearSilent);
  ScriptUnit.CreateFunction('procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer)', @DScriptGUIListBoxAddItem);
  ScriptUnit.CreateFunction('procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer)', @DScriptGUIListBoxAddWideItem);
  ScriptUnit.CreateFunction('procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer)', @DScriptGUIListBoxInsertItem);
  ScriptUnit.CreateFunction('procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer)', @DScriptGUIListBoxInsertWideItem);
  ScriptUnit.CreateFunction('procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer)', @DScriptGUIListBoxDeleteItem);
  ScriptUnit.CreateFunction('procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer)', @DScriptGUIListBoxDeleteItemSilent);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String)', @DScriptSetGUIListBoxItemValue);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)', @DScriptSetGUIListBoxItemWideValue);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String', @DScriptGetGUIListBoxItemValue);
  ScriptUnit.CreateFunction('procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)', @DScriptGetGUIListBoxItemWideValue);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer)', @DScriptSetGUIListBoxItemTag);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer', @DScriptGetGUIListBoxItemTag);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer)', @DScriptSetGUIListBoxTopIndex);
  ScriptUnit.CreateFunction(' function GetGUIListBoxTopIndex(index: Integer): Integer', @DScriptGetGUIListBoxTopIndex);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer)', @DScriptSetGUIListBoxItemIndex);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer)', @DScriptSetGUIListBoxItemIndexSilent);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemIndex(index: Integer): Integer', @DScriptGetGUIListBoxItemIndex);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer', @DScriptGetGUIListBoxItemIndexOfValue);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer', @DScriptGetGUIListBoxItemIndexOfWideValue);
  ScriptUnit.CreateFunction(' function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer', @DScriptGetGUIListBoxItemIndexOfTag);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer)', @DScriptSetGUIListBoxRowHeight);
  ScriptUnit.CreateFunction(' function GetGUIListBoxRowHeight(index: Integer): Integer', @DScriptGetGUIListBoxRowHeight);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer)', @DScriptSetGUIListBoxVisibleRows);
  ScriptUnit.CreateFunction(' function GetGUIListBoxVisibleRows(index: Integer): Integer', @DScriptGetGUIListBoxVisibleRows);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer)', @DScriptSetGUIListBoxMouseTrack);
  ScriptUnit.CreateFunction(' function GetGUIComboBoxListBoxHandle(index: Integer): Integer', @DScriptGetGUIComboBoxListBoxHandle);
  ScriptUnit.CreateFunction(' function GetGUIListBoxComboBoxHandle(index: Integer): Integer', @DScriptGetGUIListBoxComboBoxHandle);
  ScriptUnit.CreateFunction(' function GetGUIListBoxScrollerHandle(index: Integer): Integer', @DScriptGetGUIListBoxScrollerHandle);
  ScriptUnit.CreateFunction('procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean)', @DScriptSetGUIComboBoxDropDown);
  ScriptUnit.CreateFunction(' function GetGUIComboBoxDropDown(index: Integer): Boolean', @DScriptGetGUIComboBoxDropDown);
  ScriptUnit.CreateFunction(' function GetGUIComboBoxCurrent: Integer', @DScriptGetGUIComboBoxCurrent);
  ScriptUnit.CreateFunction('procedure SetGUIListBoxItemsFromActiveParser(index: Integer)', @DScriptSetGUIListBoxItemsFromActiveParser);
  ScriptUnit.CreateFunction('procedure GetGUIListBoxItemsToActiveParser(index: Integer)', @DScriptGetGUIListBoxItemsToActiveParser);
  ScriptUnit.CreateFunction(' function GetGUIListBoxTabsCount(index: Integer): Integer', @DScriptGetGUIListBoxTabsCount);
  ScriptUnit.CreateFunction('procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Float; var width: Integer)', @DScriptGetGUIListBoxTabProperty);
  ScriptUnit.CreateFunction('procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String)', @DScriptAddGUIListBoxTabProperty);
  ScriptUnit.CreateFunction('procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer)', @DScriptDeleteGUIListBoxTab);
  ScriptUnit.CreateFunction(' function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag: Integer): Integer', @DScriptGetGUIPageControlAddNewPage);
  ScriptUnit.CreateFunction('procedure GUIPageControlRemovePage(aindex: Integer; const sname: String)', @DScriptGUIPageControlRemovePage);
  ScriptUnit.CreateFunction(' function GetGUIPageControlActivePage(aindex: Integer): Integer', @DScriptGetGUIPageControlActivePage);
  ScriptUnit.CreateFunction('procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)', @DScriptSetGUIPageControlActivePageByName);
  ScriptUnit.CreateFunction('procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer)', @DScriptSetGUIPageControlActivePage);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDReset(aindex: Integer)', @DScriptSetGUIGroupHUDReset);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean)', @DScriptSetGUIGroupHUDAutoDestroy);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMinDistance);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMidDistance);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMaxDistance);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMaxScaleDistance);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMinScaleDistance);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMinScale);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDMaxScale);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean)', @DScriptSetGUIGroupHUDAlwaysShow);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float)', @DScriptSetGUIGroupHUDTerrainOffset);
  ScriptUnit.CreateFunction(' function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer', @DScriptGetGUIGroupHUDCollectionItemByGroup);
  ScriptUnit.CreateFunction(' function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer', @DScriptGUIGroupHUDCollectionAddGroup);
  ScriptUnit.CreateFunction('procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer)', @DScriptGUIGroupHUDCollectionDeleteGroup);
  ScriptUnit.CreateFunction('procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer)', @DScriptGUIGroupHUDCollectionDeletePlayer);
  ScriptUnit.CreateFunction('procedure GUIGroupHUDCollectionClear(aindex: Integer)', @DScriptGUIGroupHUDCollectionClear);
  ScriptUnit.CreateFunction(' function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer', @DScriptGetGUIGroupHUDCollectionItemByGameObject);
  ScriptUnit.CreateFunction(' function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer', @DScriptGUIGroupHUDCollectionAddGameObject);
  ScriptUnit.CreateFunction('procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer)', @DScriptGUIGroupHUDCollectionDeleteGameObject);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean)', @DScriptSetGUIGroupHUDEnabled);
  ScriptUnit.CreateFunction('procedure GUIGroupHUDRestrictLinesClear(aindex: Integer)', @DScriptGUIGroupHUDRestrictLinesClear);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)', @DScriptSetGUIGroupHUDRestrictLinesAddBottom);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer)', @DScriptSetGUIGroupHUDRestrictLinesAddTop);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer)', @DScriptSetGUIGroupHUDRestrictLinesAddLeft);
  ScriptUnit.CreateFunction('procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer)', @DScriptSetGUIGroupHUDRestrictLinesAddRight);
  ScriptUnit.CreateFunction('function  GetGUIDeltaTime:Float', @DScriptGetGUIDeltaTime);
  ScriptUnit.CreateFunction('procedure CreateSnapShot(ashowgui: Boolean)', @DScriptCreateSnapShot);
  ScriptUnit.CreateFunction('procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w, h: Integer)', @DScriptCreateSnapShotExt);
  ScriptUnit.CreateFunction(' function GetLastCreateSnapShotFileName: String', @DScriptGetLastCreateSnapShotFileName);
  ScriptUnit.CreateFunction(' function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String): Boolean', @DScriptLoadMapSnapShotToMaterial);
  ScriptUnit.CreateFunction(' function LoadImageToMaterial(const simagefile: String; const smaterial: String): Boolean', @DScriptLoadImageToMaterial);
  ScriptUnit.CreateFunction(' function SetMinimapTextureToMaterial(const material: String): Boolean', @DScriptSetMinimapTextureToMaterial);
  ScriptUnit.CreateFunction('procedure SetGUIPlayerByHandle(plhandle: Integer)', @DScriptSetGUIPlayerByHandle);
  ScriptUnit.CreateFunction('procedure NeedRestartGUI', @DScriptNeedRestartGUI);
  ScriptUnit.CreateFunction('procedure SetStateOnCameraRotate(const state: String)', @DScriptSetStateOnCameraRotate);
  ScriptUnit.CreateFunction('procedure SetStateOnCameraDistance(const state: String)', @DScriptSetStateOnCameraDistance);
  ScriptUnit.CreateFunction('procedure GUIAddPlayerDataViewerZone(cplhandle: Integer)', @DScriptGUIAddPlayerDataViewerZone);
  ScriptUnit.CreateFunction('procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)', @DScriptGUIAddPlayerWithColorDataViewerZone);
  ScriptUnit.CreateFunction('procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer)', @DScriptGUIDeletePlayerDataViewerZone);
  ScriptUnit.CreateFunction(' function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean', @DScriptGUIGetPlayerDataViewerZoneExist);
  ScriptUnit.CreateFunction('procedure GUIClearPlayerDataViewerZones', @DScriptGUIClearPlayerDataViewerZones);
  ScriptUnit.CreateFunction('procedure GUIBuildRestrictPlayerDataViewerZones', @DScriptGUIBuildRestrictPlayerDataViewerZones);
  ScriptUnit.CreateFunction(' function GUIAddDataViewerZone: Integer', @DScriptGUIAddDataViewerZone);
  ScriptUnit.CreateFunction(' function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer', @DScriptGUIAddDataViewerZoneColor);
  ScriptUnit.CreateFunction('procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)', @DScriptGUISetDataViewerZoneColor);
  ScriptUnit.CreateFunction(' function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer', @DScriptGUIAddDataViewerZoneColorExt);
  ScriptUnit.CreateFunction('procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)', @DScriptGUISetDataViewerZoneColorExt);
  ScriptUnit.CreateFunction('procedure GUIDeleteDataViewerZone(cindex: Integer)', @DScriptGUIDeleteDataViewerZone);
  ScriptUnit.CreateFunction(' function GUIGetDataViewerZoneCount: Integer', @DScriptGUIGetDataViewerZoneCount);
  ScriptUnit.CreateFunction('procedure GUIClearDataViewerZones', @DScriptGUIClearDataViewerZones);
  ScriptUnit.CreateFunction('procedure GUIDataViewerZonePointListClear(cindex: Integer)', @DScriptGUIDataViewerZonePointListClear);
  ScriptUnit.CreateFunction('procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float)', @DScriptGUIDataViewerZonePointListAdd);
  ScriptUnit.CreateFunction('procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)', @DScriptGUISetupDataViewerZone);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnCreateGUI: String', @DScriptGetGUIEventStateOnCreateGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnDestroyGUI: String', @DScriptGetGUIEventStateOnDestroyGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnUpdateGUI: String', @DScriptGetGUIEventStateOnUpdateGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnPressGUI: String', @DScriptGetGUIEventStateOnPressGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnUnPressGUI: String', @DScriptGetGUIEventStateOnUnPressGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnClickGUI: String', @DScriptGetGUIEventStateOnClickGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnMouseEnterGUI: String', @DScriptGetGUIEventStateOnMouseEnterGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnMouseLeaveGUI: String', @DScriptGetGUIEventStateOnMouseLeaveGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnMouseMove: String', @DScriptGetGUIEventStateOnMouseMove);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnMouseDown: String', @DScriptGetGUIEventStateOnMouseDown);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnMouseUp: String', @DScriptGetGUIEventStateOnMouseUp);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnHintGUI: String', @DScriptGetGUIEventStateOnHintGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnProcessSelection: String', @DScriptGetGUIEventStateOnProcessSelection);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnBeginSelection: String', @DScriptGetGUIEventStateOnBeginSelection);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnEndSelection: String', @DScriptGetGUIEventStateOnEndSelection);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnCameraRotate: String', @DScriptGetGUIEventStateOnCameraRotate);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnCameraDistance: String', @DScriptGetGUIEventStateOnCameraDistance);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnCmdExecute: String', @DScriptGetGUIEventStateOnCmdExecute);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnBeforeCmdExecute: String', @DScriptGetGUIEventStateOnBeforeCmdExecute);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnProgressGUI: String', @DScriptGetGUIEventStateOnProgressGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnPressMiniMap: String', @DScriptGetGUIEventStateOnPressMiniMap);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnResizeGUI: String', @DScriptGetGUIEventStateOnResizeGUI);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnKeyDown: String', @DScriptGetGUIEventStateOnKeyDown);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnChange: String', @DScriptGetGUIEventStateOnChange);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnLanChange: String', @DScriptGetGUIEventStateOnLanChange);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnGUIHookEvent: String', @DScriptGetGUIEventStateOnGUIHookEvent);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnBeforeLoadMap: String', @DScriptGetGUIEventStateOnBeforeLoadMap);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnAfterLoadMap: String', @DScriptGetGUIEventStateOnAfterLoadMap);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnAfterFullLoadMap: String', @DScriptGetGUIEventStateOnAfterFullLoadMap);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnBeforeSaveMap: String', @DScriptGetGUIEventStateOnBeforeSaveMap);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnAfterSaveMap: String', @DScriptGetGUIEventStateOnAfterSaveMap);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnCreateGUI(const aname: String)', @DScriptSetGUIEventStateOnCreateGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnDestroyGUI(const aname: String)', @DScriptSetGUIEventStateOnDestroyGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnUpdateGUI(const aname: String)', @DScriptSetGUIEventStateOnUpdateGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnPressGUI(const aname: String)', @DScriptSetGUIEventStateOnPressGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnUnPressGUI(const aname: String)', @DScriptSetGUIEventStateOnUnPressGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnClickGUI(const aname: String)', @DScriptSetGUIEventStateOnClickGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnMouseEnterGUI(const aname: String)', @DScriptSetGUIEventStateOnMouseEnterGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String)', @DScriptSetGUIEventStateOnMouseLeaveGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnMouseMove(const aname: String)', @DScriptSetGUIEventStateOnMouseMove);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnMouseDown(const aname: String)', @DScriptSetGUIEventStateOnMouseDown);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnMouseUp(const aname: String)', @DScriptSetGUIEventStateOnMouseUp);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnHintGUI(const aname: String)', @DScriptSetGUIEventStateOnHintGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnProcessSelection(const aname: String)', @DScriptSetGUIEventStateOnProcessSelection);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnBeginSelection(const aname: String)', @DScriptSetGUIEventStateOnBeginSelection);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnEndSelection(const aname: String)', @DScriptSetGUIEventStateOnEndSelection);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnCameraRotate(const aname: String)', @DScriptSetGUIEventStateOnCameraRotate);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnCameraDistance(const aname: String)', @DScriptSetGUIEventStateOnCameraDistance);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnCmdExecute(const aname: String)', @DScriptSetGUIEventStateOnCmdExecute);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String)', @DScriptSetGUIEventStateOnBeforeCmdExecute);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnProgressGUI(const aname: String)', @DScriptSetGUIEventStateOnProgressGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnPressMiniMap(const aname: String)', @DScriptSetGUIEventStateOnPressMiniMap);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnResizeGUI(const aname: String)', @DScriptSetGUIEventStateOnResizeGUI);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnKeyDown(const aname: String)', @DScriptSetGUIEventStateOnKeyDown);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnChange(const aname: String)', @DScriptSetGUIEventStateOnChange);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnLanChange(const aname: String)', @DScriptSetGUIEventStateOnLanChange);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnGUIHookEvent(const aname: String)', @DScriptSetGUIEventStateOnGUIHookEvent);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnBeforeLoadMap(const aname: String)', @DScriptSetGUIEventStateOnBeforeLoadMap);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnAfterLoadMap(const aname: String)', @DScriptSetGUIEventStateOnAfterLoadMap);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String)', @DScriptSetGUIEventStateOnAfterFullLoadMap);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnBeforeSaveMap(const aname: String)', @DScriptSetGUIEventStateOnBeforeSaveMap);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnAfterSaveMap(const aname: String)', @DScriptSetGUIEventStateOnAfterSaveMap);
  ScriptUnit.CreateFunction('procedure GUIPrepareLoad', @DScriptGUIPrepareLoad);
  ScriptUnit.CreateFunction(' function GetGUICursorIndexByName(const cursor: String): Integer', @DScriptGetGUICursorIndexByName);
  ScriptUnit.CreateFunction('procedure SetGUIKeyRepeatDelay(const val: Float)', @DScriptSetGUIKeyRepeatDelay);
  ScriptUnit.CreateFunction(' function GetGUIKeyRepeatDelay: Float', @DScriptGetGUIKeyRepeatDelay);
  ScriptUnit.CreateFunction('procedure SetGUIKeyDoubleDelay(const val: Float)', @DScriptSetGUIKeyDoubleDelay);
  ScriptUnit.CreateFunction(' function GetGUIKeyDoubleDelay: Float', @DScriptGetGUIKeyDoubleDelay);
  ScriptUnit.CreateFunction('procedure SetGUIHintWaitDelay(const val: Float)', @DScriptSetGUIHintWaitDelay);
  ScriptUnit.CreateFunction(' function GetGUIHintWaitDelay: Float', @DScriptGetGUIHintWaitDelay);
  ScriptUnit.CreateFunction(' function GetGUIProgressInterval: Integer', @DScriptGetGUIProgressInterval);
  ScriptUnit.CreateFunction('procedure SetGUIProgressInterval(const val: Integer)', @DScriptSetGUIProgressInterval);
  ScriptUnit.CreateFunction('procedure GUILoadTextures', @DScriptGUILoadTextures);
  ScriptUnit.CreateFunction('procedure GUIUnloadTextures', @DScriptGUIUnloadTextures);
  ScriptUnit.CreateFunction('procedure GUIReloadTextures', @DScriptGUIReloadTextures);
  ScriptUnit.CreateFunction('procedure GUIInvokeMouseMove', @DScriptGUIInvokeMouseMove);
  ScriptUnit.CreateFunction('procedure GUIMouseMove(x, y: Integer)', @DScriptGUIMouseMove);
  ScriptUnit.CreateFunction(' function GetGUITextureWidth(const libmaterialname: String): Integer', @DScriptGetGUITextureWidth);
  ScriptUnit.CreateFunction(' function GetGUITextureHeight(const libmaterialname: String): Integer', @DScriptGetGUITextureHeight);
  ScriptUnit.CreateFunction('procedure GUIDelayExecuteState(const state: String; const time: Float)', @DScriptGUIDelayExecuteState);
  ScriptUnit.CreateFunction(' function GetGUIDelayExecuteState: String', @DScriptGetGUIDelayExecuteState);
  ScriptUnit.CreateFunction(' function GetGUIDelayExecuteTime: Float', @DScriptGetGUIDelayExecuteTime);
  ScriptUnit.CreateFunction('procedure GUIAddDelayState(const state: String; unique, first: Boolean)', @DScriptGUIAddDelayState);
  ScriptUnit.CreateFunction('procedure GUIRemoveDelayState(const state: String)', @DScriptGUIRemoveDelayState);
  ScriptUnit.CreateFunction('procedure GUIClearDelayStates', @DScriptGUIClearDelayStates);
  ScriptUnit.CreateFunction(' function GUICountDelayStates: Integer', @DScriptGUICountDelayStates);
  ScriptUnit.CreateFunction(' function GUIFindDelayState(const state: String): Integer', @DScriptGUIFindDelayState);
  ScriptUnit.CreateFunction('procedure GUIEvaluateDelayStates', @DScriptGUIEvaluateDelayStates);
  ScriptUnit.CreateFunction('procedure GUIElementInternalMouseMove(index: Integer)', @DScriptGUIElementInternalMouseMove);
  ScriptUnit.CreateFunction('procedure GUIInternalMouseEnter(index: Integer)', @DScriptGUIInternalMouseEnter);
  ScriptUnit.CreateFunction(' function GUITestElementUnderMouse: Integer', @DScriptGUITestElementUnderMouse);
  ScriptUnit.CreateFunction(' function GUIUpdateElementUnderMouse: Integer', @DScriptGUIUpdateElementUnderMouse);
  ScriptUnit.CreateFunction('procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width: Integer; var height: Integer)', @DScriptGetGUIElementFontTextFormatRect);
  ScriptUnit.CreateFunction('procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)', @DScriptGetGUIElementFontWideTextFormatRect);
  ScriptUnit.CreateFunction(' function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer): String', @DScriptGetGUIWrappedTextFormatByFont);
  ScriptUnit.CreateFunction('procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width: Integer)', @DScriptGetGUIWrappedWideTextFormatByFont);
  ScriptUnit.CreateFunction('procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float)', @DScriptSetGUIElementColorAttention);
  ScriptUnit.CreateFunction('procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float)', @DScriptSetGUIElementColorInfo);
  ScriptUnit.CreateFunction('procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float)', @DScriptSetGUIElementColorExtraInfo);
  ScriptUnit.CreateFunction('procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float)', @DScriptSetGUIElementColorWarning);
  ScriptUnit.CreateFunction('procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float)', @DScriptGetGUIElementColorAttention);
  ScriptUnit.CreateFunction('procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float)', @DScriptGetGUIElementColorInfo);
  ScriptUnit.CreateFunction('procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float)', @DScriptGetGUIElementColorExtraInfo);
  ScriptUnit.CreateFunction('procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float)', @DScriptGetGUIElementColorWarning);
  ScriptUnit.CreateFunction('procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float)', @DScriptGetGUIElementColor);
  ScriptUnit.CreateFunction('procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean)', @DScriptSetGUIElementTextFormatted);
  ScriptUnit.CreateFunction(' function GetGUIElementTextFormatted(index: Integer): Boolean', @DScriptGetGUIElementTextFormatted);
  ScriptUnit.CreateFunction(' function GetFormatFontFamilyCount(const fontname: String): Integer', @DScriptGetFormatFontFamilyCount);
  ScriptUnit.CreateFunction(' function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer): String', @DScriptGetFormatFontFamilyNameByIndex);
  ScriptUnit.CreateFunction(' function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer): String', @DScriptGetFormatFontFamilyStyleByIndex);
  ScriptUnit.CreateFunction(' function GetFormatFontFamilyIndexByStyle(const fontname: String; const style: String): Integer', @DScriptGetFormatFontFamilyIndexByStyle);
  ScriptUnit.CreateFunction(' function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String): String', @DScriptGetFormatFontFamilyNameByStyle);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxTagStyle: String', @DScriptGetFormatSyntaxTagStyle);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxTagStyle(const val: String)', @DScriptSetFormatSyntaxTagStyle);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxTagColor: String', @DScriptGetFormatSyntaxTagColor);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxTagColor(const val: String)', @DScriptSetFormatSyntaxTagColor);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxTagRefOpen: String', @DScriptGetFormatSyntaxTagRefOpen);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxTagRefOpen(const val: String)', @DScriptSetFormatSyntaxTagRefOpen);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxTagRefClose: String', @DScriptGetFormatSyntaxTagRefClose);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxTagRefClose(const val: String)', @DScriptSetFormatSyntaxTagRefClose);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgAttention: String', @DScriptGetFormatSyntaxArgAttention);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgAttention(const val: String)', @DScriptSetFormatSyntaxArgAttention);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgInfo: String', @DScriptGetFormatSyntaxArgInfo);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgInfo(const val: String)', @DScriptSetFormatSyntaxArgInfo);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgExtraInfo: String', @DScriptGetFormatSyntaxArgExtraInfo);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgExtraInfo(const val: String)', @DScriptSetFormatSyntaxArgExtraInfo);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgWarning: String', @DScriptGetFormatSyntaxArgWarning);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgWarning(const val: String)', @DScriptSetFormatSyntaxArgWarning);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgDefault: String', @DScriptGetFormatSyntaxArgDefault);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgDefault(const val: String)', @DScriptSetFormatSyntaxArgDefault);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgIgnore: String', @DScriptGetFormatSyntaxArgIgnore);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgIgnore(const val: String)', @DScriptSetFormatSyntaxArgIgnore);
  ScriptUnit.CreateFunction(' function GetFormatSyntaxArgRestore: String', @DScriptGetFormatSyntaxArgRestore);
  ScriptUnit.CreateFunction('procedure SetFormatSyntaxArgRestore(const val: String)', @DScriptSetFormatSyntaxArgRestore);
  ScriptUnit.CreateFunction(' function FormatPosToTextPos(const val: String; const pos: Integer): Integer', @DScriptFormatPosToTextPos);
  ScriptUnit.CreateFunction('procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: String; var r, g, b, a: Float)', @DScriptFormatGetGUIElementTextPosData);
  ScriptUnit.CreateFunction(' function FormatRefCount(const val: String): Integer', @DScriptFormatRefCount);
  ScriptUnit.CreateFunction(' function FormatRefData(const val: String; const refind: Integer; var refpos: Integer; var refarg, refval: String): Boolean', @DScriptFormatRefData);
  ScriptUnit.CreateFunction(' function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean', @DScriptFormatGetGUIElementTextRefData);
  ScriptUnit.CreateFunction(' function FormatTagData(const val: String; const tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String): Boolean', @DScriptFormatTagData);
  ScriptUnit.CreateFunction(' function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean', @DScriptFormatGetGUIElementTextTagData);
  ScriptUnit.CreateFunction(' function FormatTagCount(const val: String; tag: String): Integer', @DScriptFormatTagCount);
  ScriptUnit.CreateFunction(' function FormatTagCountData(const val: String; var color, style, refer: Integer; var justtext: String): Integer', @DScriptFormatTagCountData);
  ScriptUnit.CreateFunction(' function FormatStyleTagCount(const val: String): Integer', @DScriptFormatStyleTagCount);
  ScriptUnit.CreateFunction(' function FormatColorTagCount(const val: String): Integer', @DScriptFormatColorTagCount);
  ScriptUnit.CreateFunction(' function FormatGetJustTextWithoutTags(const val: String; tag: String): String', @DScriptFormatGetJustTextWithoutTags);
  ScriptUnit.CreateFunction(' function FormatIsHexString(hex: String): Boolean', @DScriptFormatIsHexString);
  ScriptUnit.CreateFunction(' function FormatColorToHex3(c0, c1, c2: Float): String', @DScriptFormatColorToHex3);
  ScriptUnit.CreateFunction(' function FormatColorToHex4(c0, c1, c2, c3: Float): String', @DScriptFormatColorToHex4);
  ScriptUnit.CreateFunction('procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float)', @DScriptFormatHexToColor3);
  ScriptUnit.CreateFunction('procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float)', @DScriptFormatHexToColor4);
  ScriptUnit.CreateFunction('procedure GUIElementAddDelayTimeFree(index: Integer; time: Float)', @DScriptGUIElementAddDelayTimeFree);
  ScriptUnit.CreateFunction(' function GUIElementIsDelayTimeFree(index: Integer): Boolean', @DScriptGUIElementIsDelayTimeFree);
  ScriptUnit.CreateFunction('procedure GUIElementRemoveDelayTimeFree(index: Integer)', @DScriptGUIElementRemoveDelayTimeFree);
  ScriptUnit.CreateFunction(' function GUIEventToParent(index: Integer): Boolean', @DScriptGUIEventToParent);
  ScriptUnit.CreateFunction(' function GUIEventToInherited(index: Integer): Boolean', @DScriptGUIEventToInherited);
  ScriptUnit.CreateFunction('procedure GUIEventAccepted(index: Integer)', @DScriptGUIEventAccepted);
  ScriptUnit.CreateFunction(' function GUIIsEventAccepted(index: Integer): Boolean', @DScriptGUIIsEventAccepted);
  ScriptUnit.CreateFunction(' function GUIEventInfo: String', @DScriptGUIEventInfo);
  ScriptUnit.CreateFunction(' function GUIEventSender: Integer', @DScriptGUIEventSender);
  ScriptUnit.CreateFunction(' function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq: Boolean): Integer', @DScriptGUIDelayTimeExecAdd);
  ScriptUnit.CreateFunction('procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean)', @DScriptGUIDelayTimeExecDelete);
  ScriptUnit.CreateFunction('procedure GUIDelayTimeExecClear(const evaluate: Boolean)', @DScriptGUIDelayTimeExecClear);
  ScriptUnit.CreateFunction(' function GUIDelayTimeExecCount: Integer', @DScriptGUIDelayTimeExecCount);
  ScriptUnit.CreateFunction(' function GUIDelayTimeExecFind(const state: String): Integer', @DScriptGUIDelayTimeExecFind);
  ScriptUnit.CreateFunction('procedure GUIDelayTimeExecEvaluate(const ind: Integer)', @DScriptGUIDelayTimeExecEvaluate);
  ScriptUnit.CreateFunction(' function GUIDelayTimeExecNextIndex: Integer', @DScriptGUIDelayTimeExecNextIndex);
  ScriptUnit.CreateFunction('procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)', @DScriptGUIDelayTimeExecGet);
  ScriptUnit.CreateFunction(' function GetGUIEventStateOnMouseWheel: String', @DScriptGetGUIEventStateOnMouseWheel);
  ScriptUnit.CreateFunction('procedure SetGUIEventStateOnMouseWheel(const state: String)', @DScriptSetGUIEventStateOnMouseWheel);
  ScriptUnit.CreateFunction(' function GetGUIEventMouseWheelDelta: Integer', @DScriptGetGUIEventMouseWheelDelta);
  ScriptUnit.CreateFunction(' function GetGUIFontCollectionFileName: String', @DScriptGetGUIFontCollectionFileName);
  ScriptUnit.CreateFunction('procedure SetGUIFontCollectionFileName(const val: String)', @DScriptSetGUIFontCollectionFileName);
  ScriptUnit.CreateFunction('procedure GUIResetFonts', @DScriptGUIResetFonts);
  ScriptUnit.CreateFunction('procedure GUIShowCursor(show: Boolean)', @DScriptGUIShowCursor);
  ScriptUnit.CreateFunction('procedure GUISetCursorPos(screenx, screeny: Integer)', @DScriptGUISetCursorPos);
  ScriptUnit.CreateFunction('procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer)', @DScriptGUIGetCursorPos);
  ScriptUnit.CreateFunction(' function GUIGetScreenWidth: Integer', @DScriptGUIGetScreenWidth);
  ScriptUnit.CreateFunction(' function GUIGetScreenHeight: Integer', @DScriptGUIGetScreenHeight);
  ScriptUnit.CreateFunction('procedure GUIMiniMapExcludePlayersClear', @DScriptGUIMiniMapExcludePlayersClear);
  ScriptUnit.CreateFunction('procedure GUIMiniMapExcludePlayersAdd(const playername: String)', @DScriptGUIMiniMapExcludePlayersAdd);
  ScriptUnit.CreateFunction('procedure GUIMiniMapIncludePlayersClear', @DScriptGUIMiniMapIncludePlayersClear);
  ScriptUnit.CreateFunction('procedure GUIMiniMapIncludePlayersAdd(const playername: String)', @DScriptGUIMiniMapIncludePlayersAdd);
  ScriptUnit.CreateFunction(' function GetGUIMiniMapLayer: Integer', @DScriptGetGUIMiniMapLayer);
  ScriptUnit.CreateFunction('procedure SetGUIMiniMapLayer(i: Integer)', @DScriptSetGUIMiniMapLayer);
  ScriptUnit.CreateFunction(' function GetGUIClipboardAsText: String', @DScriptGetGUIClipboardAsText);
  ScriptUnit.CreateFunction('procedure SetGUIClipboardAsText(const v: String)', @DScriptSetGUIClipboardAsText);
  ScriptUnit.CreateFunction(' function GetGUIProgressControlThread: Boolean', @DScriptGetGUIProgressControlThread);
  ScriptUnit.CreateFunction('procedure SetGUIProgressControlThread(const v: Boolean)', @DScriptSetGUIProgressControlThread);
  ScriptUnit.CreateFunction(' function GetGUIProgressControlPriority: Integer', @DScriptGetGUIProgressControlPriority);
  ScriptUnit.CreateFunction('procedure SetGUIProgressControlPriority(const v: Integer)', @DScriptSetGUIProgressControlPriority);
  Result := True;
end;
{ @end $665CC8 }

{ @routine $673EA0 DScriptSetGUIValue }
procedure DScriptSetGUIValue(const key: AnsiString; const value: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetValue(key, value);
end;
{ @end $673EA0 }

{ @routine $673EC8 DScriptGetGUIValue }
function DScriptGetGUIValue(const key: AnsiString): AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetValue(key);
end;
{ @end $673EC8 }

{ @routine $673EF0 DScriptSetGUIIntValue }
procedure DScriptSetGUIIntValue(const key: AnsiString; value: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetIntValue(key, value);
end;
{ @end $673EF0 }

{ @routine $673F18 DScriptGetGUIIntValue }
function DScriptGetGUIIntValue(const key: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetIntValue(key);
end;
{ @end $673F18 }

{ @routine $673F3C DScriptSetGUIFloatValue }
procedure DScriptSetGUIFloatValue(const key: AnsiString; value: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetFloatValue(key, value);
end;
{ @end $673F3C }

{ @routine $673F64 DScriptGetGUIFloatValue }
function DScriptGetGUIFloatValue(const key: AnsiString): Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetFloatValue(key);
end;
{ @end $673F64 }

{ @routine $673F90 DScriptGetGUIBoolValue }
function DScriptGetGUIBoolValue(const key: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetBoolValue(key);
end;
{ @end $673F90 }

{ @routine $673FB4 DScriptSetGUIBoolValue }
procedure DScriptSetGUIBoolValue(const key: AnsiString; value: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetBoolValue(key, value);
end;
{ @end $673FB4 }

{ @routine $673FDC DScriptSetGUIValueInd }
procedure DScriptSetGUIValueInd(index: Integer; const value: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetValueByInd(index, value);
end;
{ @end $673FDC }

{ @routine $674004 DScriptGetGUIValueInd }
function DScriptGetGUIValueInd(index: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetValueByInd(index);
end;
{ @end $674004 }

{ @routine $67402C DScriptGetGUIIntValueInd }
function DScriptGetGUIIntValueInd(index: Integer): Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetIntValueByInd(index);
end;
{ @end $67402C }

{ @routine $674050 DScriptSetGUIIntValueInd }
procedure DScriptSetGUIIntValueInd(index: Integer; value: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetIntValueByInd(index, value);
end;
{ @end $674050 }

{ @routine $674078 DScriptGetGUIFloatValueInd }
function DScriptGetGUIFloatValueInd(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetFloatValueByInd(index);
end;
{ @end $674078 }

{ @routine $6740A4 DScriptSetGUIFloatValueInd }
procedure DScriptSetGUIFloatValueInd(index: Integer; value: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $6740A4 }

{ @routine $6740CC DScriptGetGUIBoolValueInd }
function DScriptGetGUIBoolValueInd(index: Integer): Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateMachine.GetBoolValueByInd(index);
end;
{ @end $6740CC }

{ @routine $6740F0 DScriptSetGUIBoolValueInd }
procedure DScriptSetGUIBoolValueInd(index: Integer; value: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $6740F0 }

{ @routine $674118 DScriptGUIExecuteState }
procedure DScriptGUIExecuteState(const state: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateMachine.ExecuteState(state);
end;
{ @end $674118 }

{ @routine $67413C DScriptGetGUIBaseControlVisible }
function DScriptGetGUIBaseControlVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FVisible;
end;
{ @end $67413C }

{ @routine $674150 DScriptSetGUIBaseControlVisible }
procedure DScriptSetGUIBaseControlVisible(visible: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.SetVisible(visible);
end;
{ @end $674150 }

{ @routine $67416C DScriptGUIBaseControlClear }
procedure DScriptGUIBaseControlClear; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.DeleteChildren;
  DMScript.FProject.GetGuiBaseControl.ClearElements;
end;
{ @end $67416C }

{ @routine $674194 DScriptGUIClearElements }
procedure DScriptGUIClearElements; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.ClearElements;
end;
{ @end $674194 }

{ @routine $6741A8 DScriptGUIDelayClearElements }
procedure DScriptGUIDelayClearElements; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.DelayClearElements;
end;
{ @end $6741A8 }

{ @routine $6741BC DScriptGetGUIElementParentByIndex }
function DScriptGetGUIElementParentByIndex(aindex: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then
    Result := GuiObjToScriptHandle(Control.FParent)
  else
    Result := 0;
end;
{ @end $6741BC }

{ @routine $6741DC DScriptGetGUIElementChildrenCount }
function DScriptGetGUIElementChildrenCount(ahandle: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(ahandle);
  if Control <> nil then
    Result := Control.GetCount
  else
    Result := 0;
end;
{ @end $6741DC }

{ @routine $674200 DScriptGetGUIElementChildrenByIndex }
function DScriptGetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(ahandle);
  if (Control <> nil) and (Cardinal(aindex) < Control.GetCount) then
    Result := GuiObjToScriptHandle(Control.Get(aindex))
  else
    Result := 0;
end;
{ @end $674200 }

{ @routine $674250 DScriptAddNewElementTop }
function DScriptAddNewElementTop(const buttonname: AnsiString; const elementname: AnsiString; tag: Integer): Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.AddNewElement(buttonname, elementname, tag));
end;
{ @end $674250 }

{ @routine $674274 DScriptAddNewElementParent }
function DScriptAddNewElementParent(const buttonname: AnsiString; const elementname: AnsiString; tag: Integer; parent: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(parent);
  if Control <> nil then
    Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.AddNewElementParent(buttonname, elementname, tag, Control))
  else
    Result := 0;
end;
{ @end $674274 }

{ @routine $6742B4 DScriptAddNewElementContainer }
function DScriptAddNewElementContainer(const elementname: AnsiString; parent: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
  Container: TXGuiLayer;
begin
  Control := DMScript.GetElementByHandle(parent);
  if Control <> nil then
  begin
    Container := TXGuiLayer(Control.AddNewChild(TXGuiLayer));
    Container.FName := elementname;
    Result := GuiObjToScriptHandle(Container);
  end
  else
    Result := 0;
end;
{ @end $6742B4 }

{ @routine $6742F4 DScriptAddNewElementTopByClassName }
function DScriptAddNewElementTopByClassName(const elementname: AnsiString; const classname: AnsiString; tag: Integer): Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.AddNewElementByClassName(elementname, classname, tag));
end;
{ @end $6742F4 }

{ @routine $674318 DScriptAddNewElementByClassNameParent }
function DScriptAddNewElementByClassNameParent(const elementname: AnsiString; const classname: AnsiString; tag: Integer; parent: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(parent);
  if Control <> nil then
    Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.AddNewElementByClassNameParent(elementname, classname, tag, Control))
  else Result := 0;
end;
{ @end $674318 }

{ @routine $674358 DScriptAddNewElementLayer }
function DScriptAddNewElementLayer(index: Integer; const buttonname: AnsiString): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Result := 0;
  if DMScript.FProject <> nil then
  begin
    Control := DMScript.GetElementByHandle(index);
    if (Control <> nil) and (Control is TXButton) then
      Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.AddNewElementLayer(TXButton(Control), buttonname));
  end;
end;
{ @end $674358 }

{ @routine $6743AC DScriptGetGUIElementIndexByNameParent }
function DScriptGetGUIElementIndexByNameParent(const elementname: AnsiString; parent: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(parent);
  if Control <> nil then
    Result := GuiObjToScriptHandle(Control.GetElementByName(elementname))
  else
    Result := 0;
end;
{ @end $6743AC }

{ @routine $6743D8 DScriptGetGUIElementTopIndexByName }
function DScriptGetGUIElementTopIndexByName(const elementname: AnsiString): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.FProject.GetGuiBaseControl.FBottomLayer.GetElementByName(elementname);
  if Control <> nil then
    Result := GuiObjToScriptHandle(Control)
  else
    Result := 0;
end;
{ @end $6743D8 }

{ @routine $674400 DScriptGetGUIElementNameByIndex }
function DScriptGetGUIElementNameByIndex(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FName
  else
    Result := EmptyStr;
end;
{ @end $674400 }

{ @routine $674440 DScriptGetGUIElementPositionX }
function DScriptGetGUIElementPositionX(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FPositionX
  else
    Result := 0;
end;
{ @end $674440 }

{ @routine $674464 DScriptGetGUIElementPositionY }
function DScriptGetGUIElementPositionY(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FPositionY
  else
    Result := 0;
end;
{ @end $674464 }

{ @routine $674488 DScriptSetGUIElementPositionX }
procedure DScriptSetGUIElementPositionX(index: Integer; x: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FPositionX := x;
end;
{ @end $674488 }

{ @routine $6744AC DScriptSetGUIElementPositionY }
procedure DScriptSetGUIElementPositionY(index: Integer; y: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FPositionY := y;
end;
{ @end $6744AC }

{ @routine $6744D0 DScriptSetGUIElementPosition }
procedure DScriptSetGUIElementPosition(index: Integer; x: Integer; y: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FPositionX := x;
    Control.FPositionY := y;
  end;
end;
{ @end $6744D0 }

{ @routine $6744FC DScriptSetGUIElementScale }
procedure DScriptSetGUIElementScale(index: Integer; x: Single; y: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FScale.FCoords[0] := x;
    Control.FScale.SetCoordinate(1, y);
  end;
end;
{ @end $6744FC }

{ @routine $67452C DScriptGetGUIElementScale }
procedure DScriptGetGUIElementScale(index: Integer; var x: Single; var y: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    x := Control.FScale.FCoords[0];
    y := Control.FScale.FCoords[1];
  end
  else
  begin
    x := 1;
    y := 1;
  end;
end;
{ @end $67452C }

{ @routine $67456C DScriptGetGUIElementScaleX }
function DScriptGetGUIElementScaleX(index: Integer): Single; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FScale.FCoords[0]
  else
    Result := 1;
end;
{ @end $67456C }

{ @routine $67459C DScriptGetGUIElementScaleY }
function DScriptGetGUIElementScaleY(index: Integer): Single; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FScale.FCoords[1]
  else
    Result := 1.0;
end;
{ @end $67459C }

{ @routine $6745CC DScriptSetGUIElementScaleX }
procedure DScriptSetGUIElementScaleX(index: Integer; x: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FScale.SetCoordinate(0, x);
end;
{ @end $6745CC }

{ @routine $6745F4 DScriptSetGUIElementScaleY }
procedure DScriptSetGUIElementScaleY(index: Integer; y: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FScale.SetCoordinate(1, y);
end;
{ @end $6745F4 }

{ @routine $67461C DScriptGetGUIElementVAlign }
function DScriptGetGUIElementVAlign(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := VAlignToString(Control.FVerticalAlignment)
  else
    Result := EmptyStr;
end;
{ @end $67461C }

{ @routine $67465C DScriptGetGUIElementHAlign }
function DScriptGetGUIElementHAlign(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := HAlignToString(Control.FHorizontalAlignment)
  else
    Result := EmptyStr;
end;
{ @end $67465C }

{ @routine $67469C DScriptSetGUIElementVAlign }
procedure DScriptSetGUIElementVAlign(index: Integer; const valign: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FVerticalAlignment := StringToVAlign(valign);
end;
{ @end $67469C }

{ @routine $6746C8 DScriptSetGUIElementHAlign }
procedure DScriptSetGUIElementHAlign(index: Integer; const halign: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FHorizontalAlignment := StringToHAlign(halign);
end;
{ @end $6746C8 }

{ @routine $6746F4 DScriptSetGUIElementAlign }
procedure DScriptSetGUIElementAlign(index: Integer; const halign: AnsiString; const valign: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FHorizontalAlignment := StringToHAlign(halign);
    Control.FVerticalAlignment := StringToVAlign(valign);
  end;
end;
{ @end $6746F4 }

{ @routine $67472C DScriptSetGUIElementTextAlign }
procedure DScriptSetGUIElementTextAlign(index: Integer; const halign: AnsiString; const valign: AnsiString; xoffset: Integer; yoffset: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      FTextHAlign := StringToHAlign(halign);
      FTextVAlign := StringToVAlign(valign);
      FTextOffsetX := xoffset;
      FTextOffsetY := yoffset;
    end;
end;
{ @end $67472C }

{ @routine $67478C DScriptGetGUIElementTextAlign }
procedure DScriptGetGUIElementTextAlign(index: Integer; var halign: AnsiString; var valign: AnsiString; var xoffset: Integer; var yoffset: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      halign := HAlignToString(FTextHAlign);
      valign := VAlignToString(FTextVAlign);
      xoffset := FTextOffsetX;
      yoffset := FTextOffsetY;
    end
  else
  begin
    halign := SysUtils.EmptyStr;
    valign := SysUtils.EmptyStr;
    xoffset := 0;
    yoffset := 0;
  end;
end;
{ @end $67478C }

{ @routine $674870 DScriptGetGUIElementAlignPosition }
procedure DScriptGetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    x := Control.AlignX;
    y := Control.AlignY;
  end;
end;
{ @end $674870 }

{ @routine $6748A4 DScriptRemoveGUIElement }
procedure DScriptRemoveGUIElement(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  if (index < 65535) and (index > -10) then
    Exit;
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    DMScript.FProject.GetGuiBaseControl.DelayRemoveElement(Control);
end;
{ @end $6748A4 }

{ @routine $6748E4 DScriptRemoveGUIChildren }
procedure DScriptRemoveGUIChildren(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  I: Integer;
begin
  if (index < 65535) and (index > -10) then
    Exit;
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    for I := Control.GetCount - 1 downto 0 do
      if Control.Get(I) is TOSWBaseGuiControl then
        DMScript.FProject.GetGuiBaseControl.DelayRemoveElement(TOSWBaseGuiControl(Control.Get(I)));
end;
{ @end $6748E4 }

{ @routine $67495C DScriptDestroyGUIElement }
procedure DScriptDestroyGUIElement(index: Integer); stdcall;
var
  Control: TObject;
begin
  if (index < 65535) and (index > -10) then
    Exit;
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    if Control is TOSWBaseSceneObject then
      UnregisterGuiControlTree(TOSWBaseSceneObject(Control))
    else
      ScriptUnregisterObj(Control);
    {$ENDIF}{$ENDIF}
    Control.Destroy;
  end;
end;
{ @end $67495C }

{ @routine $67498C DScriptDestroyGUIChildren }
procedure DScriptDestroyGUIChildren(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  Child: TOSWBaseSceneObject;
  I: Integer;
begin
  if (index < 65535) and (index > -10) then
    Exit;
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    for I := Control.GetCount - 1 downto 0 do
    begin
      Child := Control.Get(I);
      if Child is TOSWBaseGuiControl then
      begin
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        UnregisterGuiControlTree(Child);
        {$ENDIF}{$ENDIF}
        Child.Destroy;
      end;
    end;
end;
{ @end $67498C }

{ @routine $6749F8 DScriptAttachGUIElementToElement }
procedure DScriptAttachGUIElementToElement(aindex: Integer; aattachto: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  Parent: TOSWBaseSceneObject;
begin
  Control := DMScript.GetElementByHandle(aindex);
  Parent := DMScript.GetElementByHandle(aattachto);
  if (Control <> nil) and (Parent <> nil) then
    Control.MoveTo(Parent);
end;
{ @end $6749F8 }

{ @routine $674A38 DScriptGetGUIMiniMapVisible }
function DScriptGetGUIMiniMapVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FVisible;
end;
{ @end $674A38 }

{ @routine $674A50 DScriptSetGUIMiniMapVisible }
procedure DScriptSetGUIMiniMapVisible(visible: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SetVisible(visible);
end;
{ @end $674A50 }

{ @routine $674A74 DScriptGetGUIElementVisible }
function DScriptGetGUIElementVisible(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FVisible
  else
    Result := False;
end;
{ @end $674A74 }

{ @routine $674A94 DScriptSetGUIElementVisible }
procedure DScriptSetGUIElementVisible(index: Integer; visible: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.SetVisible(visible);
end;
{ @end $674A94 }

{ @routine $674AB4 DScriptGetGUIElementInstanced }
function DScriptGetGUIElementInstanced(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FInstanced
  else
    Result := False;
end;
{ @end $674AB4 }

{ @routine $674AD8 DScriptSetGUIElementInstanced }
procedure DScriptSetGUIElementInstanced(index: Integer; instanced: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FInstanced := instanced;
end;
{ @end $674AD8 }

{ @routine $674AFC DScriptGetGUIElementAbsScaled }
function DScriptGetGUIElementAbsScaled(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FAbsScaled
  else
    Result := False;
end;
{ @end $674AFC }

{ @routine $674B20 DScriptSetGUIElementAbsScaled }
procedure DScriptSetGUIElementAbsScaled(index: Integer; absscaled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FAbsScaled := absscaled;
end;
{ @end $674B20 }

{ @routine $674B44 DScriptSetGUIElementBlink }
procedure DScriptSetGUIElementBlink(index: Integer; interval: Single; count: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.SetBlinkInterval(interval);
    Control.SetBlinksCount(count);
  end;
end;
{ @end $674B44 }

{ @routine $674B74 DScriptGetGUIElementBlink }
function DScriptGetGUIElementBlink(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.GetIsBlinked
  else
    Result := False;
end;
{ @end $674B74 }

{ @routine $674B98 DScriptSetGUIElementBlinkMode }
procedure DScriptSetGUIElementBlinkMode(index: Integer; mode: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.SetBlinkMode(TOSWGuiBlinkMode(mode));
end;
{ @end $674B98 }

{ @routine $674BB8 DScriptGetGUIElementBlinkMode }
function DScriptGetGUIElementBlinkMode(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Ord(Control.GetBlinkModes)
  else
    Result := 0;
end;
{ @end $674BB8 }

{ @routine $674BE4 DScriptGUIMiniMapUpdate }
procedure DScriptGUIMiniMapUpdate; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.Changed := False;
end;
{ @end $674BE4 }

{ @routine $674C00 DScriptGetGUIMiniMapWidth }
function DScriptGetGUIMiniMapWidth: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FWidth;
end;
{ @end $674C00 }

{ @routine $674C24 DScriptGetGUIMiniMapHeight }
function DScriptGetGUIMiniMapHeight: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FHeight;
end;
{ @end $674C24 }

{ @routine $674C48 DScriptSetGUIMiniMapWidth }
procedure DScriptSetGUIMiniMapWidth(width: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SetWidth(width);
end;
{ @end $674C48 }

{ @routine $674C6C DScriptSetGUIMiniMapHeight }
procedure DScriptSetGUIMiniMapHeight(height: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SetHeight(height);
end;
{ @end $674C6C }

{ @routine $674C90 DScriptSetGUIMiniMapTextureSize }
procedure DScriptSetGUIMiniMapTextureSize(width, height: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SetTextureWidth(width);
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SetTextureHeight(height);
end;
{ @end $674C90 }

{ @routine $674CD0 DScriptGetGUIMiniMapTextureWidth }
function DScriptGetGUIMiniMapTextureWidth: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FTextureWidth;
end;
{ @end $674CD0 }

{ @routine $674CEC DScriptGetGUIMiniMapTextureHeight }
function DScriptGetGUIMiniMapTextureHeight: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FTextureHeight;
end;
{ @end $674CEC }

{ @routine $674D08 DScriptGUIMiniMapSaveToBitmap }
procedure DScriptGUIMiniMapSaveToBitmap(const filename: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SaveToBitmap(filename);
end;
{ @end $674D08 }

{ @routine $674D2C DScriptGetGUIMiniMapUseCustomMaterial }
function DScriptGetGUIMiniMapUseCustomMaterial: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FUseCustomMaterial;
end;
{ @end $674D2C }

{ @routine $674D48 DScriptSetGUIMiniMapUseCustomMaterial }
procedure DScriptSetGUIMiniMapUseCustomMaterial(const val: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FUseCustomMaterial := val;
end;
{ @end $674D48 }

{ @routine $674D6C DScriptGUIMiniMapLoadCustomMaterialFromTextFile }
procedure DScriptGUIMiniMapLoadCustomMaterialFromTextFile(const filename: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.LoadCustomMaterialFromTextFile(filename);
end;
{ @end $674D6C }

{ @routine $674D90 DScriptGUIMiniMapLoadCustomTextureFromImageFile }
procedure DScriptGUIMiniMapLoadCustomTextureFromImageFile(const filename: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.LoadCustomTextureFromImageFile(filename);
end;
{ @end $674D90 }

{ @routine $674DB4 DScriptGetGUIMiniMapVAlign }
function DScriptGetGUIMiniMapVAlign: AnsiString; stdcall;
begin
  Result := VAlignToString(DMScript.FProject.GetGuiBaseControl.FMiniMap.FVAlign);
end;
{ @end $674DB4 }

{ @routine $674DDC DScriptGetGUIMiniMapHAlign }
function DScriptGetGUIMiniMapHAlign: AnsiString; stdcall;
begin
  Result := HAlignToString(DMScript.FProject.GetGuiBaseControl.FMiniMap.FHAlign);
end;
{ @end $674DDC }

{ @routine $674E04 DScriptSetGUIMiniMapVAlign }
procedure DScriptSetGUIMiniMapVAlign(const valign: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FVAlign := StringToVAlign(valign);
end;
{ @end $674E04 }

{ @routine $674E30 DScriptSetGUIMiniMapHAlign }
procedure DScriptSetGUIMiniMapHAlign(const halign: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FHAlign := StringToHAlign(halign);
end;
{ @end $674E30 }

{ @routine $674E5C DScriptGetGUIMiniMapPositionX }
function DScriptGetGUIMiniMapPositionX: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FPosition.FCoords[0];
end;
{ @end $674E5C }

{ @routine $674E80 DScriptGetGUIMiniMapPositionY }
function DScriptGetGUIMiniMapPositionY: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FPosition.FCoords[1];
end;
{ @end $674E80 }

{ @routine $674EA4 DScriptGetGUIMiniMapPositionZ }
function DScriptGetGUIMiniMapPositionZ: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FPosition.FCoords[2];
end;
{ @end $674EA4 }

{ @routine $674EC8 DScriptSetGUIMiniMapPosition }
procedure DScriptSetGUIMiniMapPosition(x: Single; y: Single; z: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FPosition.SetCoordinate(0, x);
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FPosition.SetCoordinate(1, y);
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FPosition.SetCoordinate(2, z);
end;
{ @end $674EC8 }

{ @routine $674F38 DScriptGetMiniMapFrustumVisible }
function DScriptGetMiniMapFrustumVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.FFrustumVisible;
end;
{ @end $674F38 }

{ @routine $674F54 DScriptSetMiniMapFrustumVisible }
procedure DScriptSetMiniMapFrustumVisible(frustumvisible: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.FFrustumVisible := frustumvisible;
end;
{ @end $674F54 }

{ @routine $674F78 DScriptGetGUIElementWidth }
function DScriptGetGUIElementWidth(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FWidth
  else
    Result := 0;
end;
{ @end $674F78 }

{ @routine $674F9C DScriptGetGUIElementHeight }
function DScriptGetGUIElementHeight(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FHeight
  else
    Result := 0;
end;
{ @end $674F9C }

{ @routine $674FC0 DScriptSetGUIElementWidth }
procedure DScriptSetGUIElementWidth(index: Integer; width: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FWidth := width;
end;
{ @end $674FC0 }

{ @routine $674FE4 DScriptSetGUIElementHeight }
procedure DScriptSetGUIElementHeight(index: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FHeight := height;
end;
{ @end $674FE4 }

{ @routine $675008 DScriptGetGUIElementLogicWidth }
function DScriptGetGUIElementLogicWidth(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FLogicWidth
  else
    Result := 0;
end;
{ @end $675008 }

{ @routine $67502C DScriptGetGUIElementLogicHeight }
function DScriptGetGUIElementLogicHeight(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FLogicHeight
  else
    Result := 0;
end;
{ @end $67502C }

{ @routine $675050 DScriptSetGUIElementLogicWidth }
procedure DScriptSetGUIElementLogicWidth(index: Integer; width: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.SetLogicWidth(width);
end;
{ @end $675050 }

{ @routine $675074 DScriptSetGUIElementLogicHeight }
procedure DScriptSetGUIElementLogicHeight(index: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.SetLogicHeight(height);
end;
{ @end $675074 }

{ @routine $675098 DScriptSetGUIElementRect }
procedure DScriptSetGUIElementRect(index: Integer; width: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FWidth := width;
    Control.FHeight := height;
  end;
end;
{ @end $675098 }

{ @routine $6750C4 DScriptSetGUIElementLogicRect }
procedure DScriptSetGUIElementLogicRect(index: Integer; width: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.SetLogicWidth(width);
    Control.SetLogicHeight(height);
  end;
end;
{ @end $6750C4 }

{ @routine $6750FC DScriptSetGUIElementAllRect }
procedure DScriptSetGUIElementAllRect(index: Integer; width: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.SetLogicWidth(width);
    Control.SetLogicHeight(height);
    Control.FWidth := Control.FLogicWidth;
    Control.FHeight := Control.FLogicHeight;
  end;
end;
{ @end $6750FC }

{ @routine $67514C DScriptSetGUIElementPositionRect }
procedure DScriptSetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FPositionX := x;
    Control.FPositionY := y;
    Control.FWidth := width;
    Control.FHeight := height;
  end;
end;
{ @end $67514C }

{ @routine $675188 DScriptSetGUIElementLogicPositionRect }
procedure DScriptSetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FPositionX := x;
    Control.FPositionY := y;
    Control.SetLogicWidth(width);
    Control.SetLogicHeight(height);
  end;
end;
{ @end $675188 }

{ @routine $6751D0 DScriptSetGUIElementAllPositionRect }
procedure DScriptSetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FPositionX := x;
    Control.FPositionY := y;
    Control.SetLogicWidth(width);
    Control.SetLogicHeight(height);
    Control.FWidth := Control.FLogicWidth;
    Control.FHeight := Control.FLogicHeight;
  end;
end;
{ @end $6751D0 }

{ @routine $675230 DScriptGetGUIElementBoundingBox }
procedure DScriptGetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  Bounds: TRect;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.CalcBoundingBox(Bounds)
  else
    Bounds := Classes.Rect(0, 0, 0, 0);
  x := Bounds.Left;
  y := Bounds.Top;
  width := Bounds.Right - Bounds.Left;
  height := Bounds.Top - Bounds.Bottom;
end;
{ @end $675230 }

{ @routine $67528C DScriptGetGUIElementBoundingLogicBox }
procedure DScriptGetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  Bounds: TRect;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.CalcBoundingLogicBox(Bounds)
  else
    Bounds := Classes.Rect(0, 0, 0, 0);
  x := Bounds.Left;
  y := Bounds.Top;
  width := Bounds.Right - Bounds.Left;
  height := Bounds.Bottom - Bounds.Top;
end;
{ @end $67528C }

{ @routine $6752E8 DScriptSetGUIElementTileScales }
procedure DScriptSetGUIElementTileScales(index: Integer; x: Single; y: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if (Control is TOSWImageGuiControl) then
    begin
      TOSWImageGuiControl(Control).FTileScaleX := x;
      TOSWImageGuiControl(Control).FTileScaleY := y;
    end;
end;
{ @end $6752E8 }

{ @routine $67532C DScriptGetGUIElementTileScales }
procedure DScriptGetGUIElementTileScales(index: Integer; var x: Single; var y: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if (Control is TOSWImageGuiControl) then
    begin
      x := TOSWImageGuiControl(Control).FTileScaleX;
      y := TOSWImageGuiControl(Control).FTileScaleY;
    end;
end;
{ @end $67532C }

{ @routine $675374 DScriptGetGUIShiftStateLeft }
function DScriptGetGUIShiftStateLeft: Boolean; stdcall;
begin
  if ssLeft in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $675374 }

{ @routine $675390 DScriptGetGUIShiftStateRight }
function DScriptGetGUIShiftStateRight: Boolean; stdcall;
begin
  if ssRight in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $675390 }

{ @routine $6753AC DScriptGetGUIShiftStateMiddle }
function DScriptGetGUIShiftStateMiddle: Boolean; stdcall;
begin
  if ssMiddle in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $6753AC }

{ @routine $6753C8 DScriptGetGUIShiftStateDouble }
function DScriptGetGUIShiftStateDouble: Boolean; stdcall;
begin
  if ssDouble in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $6753C8 }

{ @routine $6753E4 DScriptGetGUIShiftStateShift }
function DScriptGetGUIShiftStateShift: Boolean; stdcall;
begin
  if ssShift in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $6753E4 }

{ @routine $675400 DScriptGetGUIShiftStateAlt }
function DScriptGetGUIShiftStateAlt: Boolean; stdcall;
begin
  if ssAlt in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $675400 }

{ @routine $67541C DScriptGetGUIShiftStateCtrl }
function DScriptGetGUIShiftStateCtrl: Boolean; stdcall;
begin
  if ssCtrl in DMScript.FProject.FGameManager.FMouseShift then
    Result := True
  else
    Result := False;
end;
{ @end $67541C }

{ @routine $675438 DScriptIsKeyDown }
function DScriptIsKeyDown(vk: Integer): Boolean; stdcall;
begin
  Result := TOSWKeyboard.IsKeyDown(vk);
end;
{ @end $675438 }

{ @routine $675450 DScriptKeyPressed }
function DScriptKeyPressed(minvkcode: Integer): Integer; stdcall;
begin
  Result := TOSWKeyboard.KeyPressed(minvkcode);
end;
{ @end $675450 }

{ @routine $675468 DScriptIsKeyDownByName }
function DScriptIsKeyDownByName(const sname: AnsiString): Boolean; stdcall;
begin
  Result := TOSWKeyboard.IsKeyDown(DScriptGetKeyCodeByName(sname));
end;
{ @end $675468 }

{ @routine $675484 DScriptGetKeyCodeByName }
function DScriptGetKeyCodeByName(const sname: AnsiString): Integer; stdcall;
begin
  Result := TOSWKeyboard.KeyNameToVirtualKeyCode(sname);
end;
{ @end $675484 }

{ @routine $67549C DScriptGetKeyNameByCode }
function DScriptGetKeyNameByCode(code: Integer): AnsiString; stdcall;
begin
  Result := TOSWKeyboard.VirtualKeyCodeToKeyName(code);
end;
{ @end $67549C }

{ @routine $6754B4 DScriptGUIUpdateKeys }
procedure DScriptGUIUpdateKeys; stdcall;
begin
  TOSWKeyboard.UpdateKeys;
end;
{ @end $6754B4 }

{ @routine $6754C0 DScriptGUIUpdateKeysUpState }
function DScriptGUIUpdateKeysUpState: Boolean; stdcall;
begin
  Result := TOSWKeyboard.UpdateKeysUpState;
end;
{ @end $6754C0 }

{ @routine $6754CC DScriptGUIProgressShortcuts }
procedure DScriptGUIProgressShortcuts; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.ProgressShortcuts;
end;
{ @end $6754CC }

{ @routine $6754E0 DScriptSetGUIElementCursorByName }
procedure DScriptSetGUIElementCursorByName(index: Integer; const cursor: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
  CursorItem: TXCursorItem;
  CursorIndex: Integer;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByName(cursor);
    if CursorItem <> nil then CursorIndex := CursorItem.FCursorIndex else CursorIndex := 0;
    if Control is TXButton then
      TXButton(Control).FState.FCursorIndex := CursorIndex;
    Control.FCursorByIndex := CursorIndex;
  end;
end;
{ @end $6754E0 }

{ @routine $675544 DScriptSetGUIElementCursorByIndex }
procedure DScriptSetGUIElementCursorByIndex(index: Integer; cursor: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FCursorByIndex := cursor;
end;
{ @end $675544 }

{ @routine $675568 DScriptGetGUIElementCursorByName }
function DScriptGetGUIElementCursorByName(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
  CursorItem: TXCursorItem;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByCursor(Control.FCursorByIndex);
    if CursorItem <> nil then
      Result := CursorItem.FName
    else
      Result := 'crDefault';
  end
  else
    Result := 'crDefault';
end;
{ @end $675568 }

{ @routine $6755E8 DScriptGetGUIElementCursorByIndex }
function DScriptGetGUIElementCursorByIndex(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FCursorByIndex
  else
    Result := 0;
end;
{ @end $6755E8 }

{ @routine $67560C DScriptSetGUICursorByName }
procedure DScriptSetGUICursorByName(const cursor: AnsiString); stdcall;
var
  CursorItem: TXCursorItem;
begin
  CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByName(cursor);
  if CursorItem <> nil then
    DMScript.FProject.GetGuiBaseControl.FCursorByIndex := CursorItem.FCursorIndex
  else
    DMScript.FProject.GetGuiBaseControl.FCursorByIndex := 0;
end;
{ @end $67560C }

{ @routine $675664 DScriptSetGUICursorByIndex }
procedure DScriptSetGUICursorByIndex(cursor: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FCursorByIndex := cursor;
end;
{ @end $675664 }

{ @routine $675684 DScriptGetGUICursorByName }
function DScriptGetGUICursorByName: AnsiString; stdcall;
var
  CursorItem: TXCursorItem;
begin
  CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByCursor(DMScript.FProject.GetGuiBaseControl.FCursorByIndex);
  if CursorItem <> nil then
    Result := CursorItem.FName
  else
    Result := 'crDefault';
end;
{ @end $675684 }

{ @routine $6756F0 DScriptGetGUICursorByIndex }
function DScriptGetGUICursorByIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FCursorByIndex;
end;
{ @end $6756F0 }

{ @routine $675704 DScriptSetGUIDirectCursorByName }
procedure DScriptSetGUIDirectCursorByName(const value: AnsiString); stdcall;
var
  CursorItem: TXCursorItem;
begin
  CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByName(value);
  if CursorItem <> nil then
    DMScript.FProject.GetGuiBaseControl.FCursorByIndex := CursorItem.FCursorIndex
  else
    DMScript.FProject.GetGuiBaseControl.FCursorByIndex := 0;
  TXCursorLayer(DMScript.FProject.GetCursorLayer).SetCursor(DMScript.FProject.GetGuiBaseControl.FCursorByIndex);
end;
{ @end $675704 }

{ @routine $675780 DScriptSetGUIDirectCursorByIndex }
procedure DScriptSetGUIDirectCursorByIndex(value: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FCursorByIndex := value;
  TXCursorLayer(DMScript.FProject.GetCursorLayer).SetCursor(value);
end;
{ @end $675780 }

{ @routine $6757B4 DScriptGetGUIDirectCursorByName }
function DScriptGetGUIDirectCursorByName: AnsiString; stdcall;
var
  CursorItem: TXCursorItem;
begin
  CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByCursor(TXCursorLayer(DMScript.FProject.GetCursorLayer).FCursorIndex);
  if CursorItem <> nil then Result := CursorItem.FName else Result := 'crDefault';
end;
{ @end $6757B4 }

{ @routine $675820 DScriptGetGUIDirectCursorByIndex }
function DScriptGetGUIDirectCursorByIndex: Integer; stdcall;
begin
  Result := TXCursorLayer(DMScript.FProject.GetCursorLayer).FCursorIndex;
end;
{ @end $675820 }

{ @routine $675834 DScriptGUIDirectCursorUpdate }
procedure DScriptGUIDirectCursorUpdate; stdcall;
begin
  TXCursorLayer(DMScript.FProject.GetCursorLayer).UpdateCursor;
end;
{ @end $675834 }

{ @routine $675848 DScriptSetGUISelectionEnable }
procedure DScriptSetGUISelectionEnable(enable: Boolean); stdcall;
begin
end;
{ @end $675848 }

{ @routine $675850 DScriptGetGUISelectionEnable }
function DScriptGetGUISelectionEnable: Boolean; stdcall;
begin
  Result := False;
end;
{ @end $675850 }

{ @routine $675854 DScriptSetGUIElementPressState }
procedure DScriptSetGUIElementPressState(index: Integer; const statename: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.SetElementHandlerState(DMScript.GetElementByHandle(index), statename);
end;
{ @end $675854 }

{ @routine $675880 DScriptGetGUIElementPressState }
function DScriptGetGUIElementPressState(index: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.GetElementHandlerState(DMScript.GetElementByHandle(index));
end;
{ @end $675880 }

{ @routine $6758AC DScriptGUIElementEmulatePress }
procedure DScriptGUIElementEmulatePress(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then DMScript.FProject.GetGuiBaseControl.OnPress(Control);
end;
{ @end $6758AC }

{ @routine $6758DC DScriptGetGUIElementFont }
function DScriptGetGUIElementFont(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    Result := TOSWBaseGuiTextControl(Control).FFont
  else
    Result := EmptyStr;
end;
{ @end $6758DC }

{ @routine $67592C DScriptSetGUIElementFont }
procedure DScriptSetGUIElementFont(index: Integer; const font: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
  FontItem: TXFontItem;
  WideFontItem: TXWideFontItem;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
  begin
    FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(font);
    if FontItem <> nil then
      TOSWBaseGuiTextControl(Control).SetBitmapFont(FontItem.Font)
    else
    begin
      TOSWBaseGuiTextControl(Control).SetBitmapFont(nil);
      WideFontItem := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(font);
      if WideFontItem <> nil then
        TOSWBaseGuiTextControl(Control).SetVectorFont(WideFontItem.GetFont)
      else
        TOSWBaseGuiTextControl(Control).SetVectorFont(nil);
    end;
    TOSWBaseGuiTextControl(Control).FFont := font;
  end;
end;
{ @end $67592C }

{ @routine $6759F0 DScriptSetGUIElementText }
procedure DScriptSetGUIElementText(index: Integer; const text: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
    TOSWBaseGuiTextControl(Control).SetCaption(text);
end;
{ @end $6759F0 }

{ @routine $675A18 DScriptGetGUIElementText }
function DScriptGetGUIElementText(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
    Result := TOSWBaseGuiTextControl(Control).FText
  else
    Result := EmptyStr;
end;
{ @end $675A18 }

{ @routine $675A5C DScriptSetGUIElementWideText }
procedure DScriptSetGUIElementWideText(index: Integer; afromwidearg: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  afromwidearg := ClampValue(afromwidearg, 0, 255);
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if Control is TOSWBaseGuiControl then
      TOSWBaseGuiTextControl(Control).SetWideCaption(gWideStrings[afromwidearg]);
end;
{ @end $675A5C }

{ @routine $675AA0 DScriptGetGUIElementWideText }
procedure DScriptGetGUIElementWideText(index: Integer; atowidearg: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  atowidearg := ClampValue(atowidearg, 0, 255);
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
    gWideStrings[atowidearg] := TOSWBaseGuiTextControl(Control).FWideText
  else
    gWideStrings[atowidearg] := EmptyStr;
end;
{ @end $675AA0 }

{ @routine $675B00 DScriptGetGUIElementTextRect }
function DScriptGetGUIElementTextRect(index: Integer; const text: AnsiString; var width: Integer; var height: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
  begin
    TOSWBaseGuiTextControl(Control).CalcStringRect(text, width, height);
    Result := True;
  end
  else
  begin
    width := 0;
    height := 0;
    Result := False;
  end;
end;
{ @end $675B00 }

{ @routine $675B44 DScriptGetGUIElementWideTextRect }
function DScriptGetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  arg := ClampValue(arg, 0, 255);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
  begin
    TOSWBaseGuiTextControl(Control).CalcStringRect(gWideStrings[arg], width, height);
    Result := True;
  end
  else
  begin
    width := 0;
    height := 0;
    Result := False;
  end;
end;
{ @end $675B44 }

{ @routine $675BE4 DScriptSetGUIElementColor }
procedure DScriptSetGUIElementColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FColor := VectorMake(r, g, b, a);
end;
{ @end $675BE4 }

{ @routine $675C3C DScriptSetGUIElementBlinkColor }
procedure DScriptSetGUIElementBlinkColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FBlinkColor := VectorMake(r, g, b, a);
end;
{ @end $675C3C }

{ @routine $675C94 DScriptSetGUIElementUserBlend }
procedure DScriptSetGUIElementUserBlend(index: Integer; aalpha: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGui) then
    Control.SetUserBlend(aalpha);
end;
{ @end $675C94 }

{ @routine $675CB8 DScriptGetGUIElementUserBlend }
function DScriptGetGUIElementUserBlend(index: Integer): Single; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGui) then
    Result := Control.FUserBlend
  else
    Result := 1.0;
end;
{ @end $675CB8 }

{ @routine $675CEC DScriptSetGUIElementUseUserColor }
procedure DScriptSetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    TOSWImageGuiControl(Control).FUseUserColor := useusercolor;
end;
{ @end $675CEC }

{ @routine $675D24 DScriptGetGUIElementUseUserColor }
function DScriptGetGUIElementUseUserColor(const index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    Result := TOSWImageGuiControl(Control).FUseUserColor
  else
    Result := False;
end;
{ @end $675D24 }

{ @routine $675D5C DScriptSetGUIElementUserColor }
procedure DScriptSetGUIElementUserColor(const index: Integer; const r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    TOSWImageGuiControl(Control).FUserColor := VectorMake(r, g, b, a);
end;
{ @end $675D5C }

{ @routine $675DB4 DScriptGetGUIElementUserColor }
procedure DScriptGetGUIElementUserColor(const index: Integer; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    with TOSWImageGuiControl(Control) do
    begin
      r := FUserColor[0];
      g := FUserColor[1];
      b := FUserColor[2];
      a := FUserColor[3];
    end;
end;
{ @end $675DB4 }

{ @routine $675E10 DScriptSetGUIElementFadingTimes }
procedure DScriptSetGUIElementFadingTimes(index: Integer; fadetime: Single; freezetime: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
  Time: Single;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
  begin
    Time := fadetime;
    if Time >= 0 then
      TOSWImageGuiControl(Control).FFadeTime := Time;
    Time := freezetime;
    if Time >= 0 then
      TOSWImageGuiControl(Control).FFreezeTime := Time;
  end;
end;
{ @end $675E10 }

{ @routine $675E80 DScriptSetGUIElementFadeInEnabled }
procedure DScriptSetGUIElementFadeInEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    if enabled = True then
      with TOSWImageGuiControl(Control) do
        FFadeOptions := FFadeOptions + [foIn]
    else
      with TOSWImageGuiControl(Control) do
        FFadeOptions := FFadeOptions - [foIn];
end;
{ @end $675E80 }

{ @routine $675EE4 DScriptSetGUIElementFadeOutEnabled }
procedure DScriptSetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    if enabled = True then
      with TOSWImageGuiControl(Control) do
        FFadeOptions := FFadeOptions + [foOut]
    else
      with TOSWImageGuiControl(Control) do
        FFadeOptions := FFadeOptions - [foOut];
end;
{ @end $675EE4 }

{ @routine $675F48 DScriptSetGUIElementFadeRecursiveEnabled }
procedure DScriptSetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    if enabled = True then
      TOSWImageGuiControl(Control).FFadeCount := -1
    else
      TOSWImageGuiControl(Control).FFadeCount := 1;
end;
{ @end $675F48 }

{ @routine $675F94 DScriptSetGUIElementFadeCount }
procedure DScriptSetGUIElementFadeCount(index: Integer; acount: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    TOSWImageGuiControl(Control).FFadeCount := acount;
end;
{ @end $675F94 }

{ @routine $675FCC DScriptSetGUIElementFreezeEnabled }
procedure DScriptSetGUIElementFreezeEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    if enabled = True then
      with TOSWImageGuiControl(Control) do
        FFadeOptions := FFadeOptions + [foFreeze]
    else
      with TOSWImageGuiControl(Control) do
        FFadeOptions := FFadeOptions - [foFreeze];
end;
{ @end $675FCC }

{ @routine $676030 DScriptSetGUIElementFadeAutoDestroy }
procedure DScriptSetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    TOSWImageGuiControl(Control).FFadeAutoDestroy := enabled;
end;
{ @end $676030 }

{ @routine $676068 DScriptSetGUIElementFadeStart }
procedure DScriptSetGUIElementFadeStart(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    TOSWImageGuiControl(Control).SetFadeStarted(enabled);
end;
{ @end $676068 }

{ @routine $6760A0 DScriptCreateGUIMiniMapPrimitive }
function DScriptCreateGUIMiniMapPrimitive(const name: AnsiString): Integer; stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.AddPrimitive(name);
  if Primitive <> nil then Result := Primitive.ListIndex
  else Result := -1;
end;
{ @end $6760A0 }

{ @routine $6760D0 DScriptSetGUIMiniMapPrimitivePosition }
procedure DScriptSetGUIMiniMapPrimitivePosition(index: Integer; x: Single; y: Single); stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then Primitive.SetPosition(x, y);
end;
{ @end $6760D0 }

{ @routine $676104 DScriptSetGUIMiniMapPrimitiveDirection }
procedure DScriptSetGUIMiniMapPrimitiveDirection(index: Integer; x: Single; y: Single); stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then Primitive.SetDirection(x, y);
end;
{ @end $676104 }

{ @routine $676138 DScriptSetGUIMiniMapPrimitiveTag }
procedure DScriptSetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer); stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then Primitive.Tag := tag;
end;
{ @end $676138 }

{ @routine $676164 DScriptSetGUIMiniMapPrimitiveName }
procedure DScriptSetGUIMiniMapPrimitiveName(index: Integer; const aname: AnsiString); stdcall;
var
  Primitive: TXPrimitive;
  Item: TXMMPrimitiveItem;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then
  begin
    Item := DMScript.FProject.GetGuiBaseControl.FMiniMap.FPrimitiveCollection.GetItemByName(aname);
    if Item <> nil then Primitive.PrimitiveIndex := Item.Index;
  end;
end;
{ @end $676164 }

{ @routine $6761C4 DScriptSetGUIMiniMapPrimitiveBlink }
procedure DScriptSetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Single; acount: Integer); stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then
  begin
    if (ainterval > 0) and (acount > 0) then Primitive.BeginBlink(ainterval, acount)
    else Primitive.StopBlink;
  end;
end;
{ @end $6761C4 }

{ @routine $67621C DScriptSetGUIMiniMapPrimitiveVisible }
procedure DScriptSetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean); stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then Primitive.Visible := vis;
end;
{ @end $67621C }

{ @routine $676248 DScriptGUIMiniMapPrimitivesClear }
procedure DScriptGUIMiniMapPrimitivesClear; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.PrimitivesClear;
end;
{ @end $676248 }

{ @routine $676264 DScriptRemoveGUIMiniMapPrimitive }
procedure DScriptRemoveGUIMiniMapPrimitive(index: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.RemovePrimitive(DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index));
end;
{ @end $676264 }

{ @routine $6762A0 DScriptGetGUIMiniMapPrimitiveTag }
function DScriptGetGUIMiniMapPrimitiveTag(index: Integer): Integer; stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then Result := Primitive.Tag
  else Result := 0;
end;
{ @end $6762A0 }

{ @routine $6762D0 DScriptGetGUIMiniMapPrimitiveVisible }
function DScriptGetGUIMiniMapPrimitiveVisible(index: Integer): Boolean; stdcall;
var
  Primitive: TXPrimitive;
begin
  Primitive := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(index);
  if Primitive <> nil then Result := Primitive.Visible
  else Result := False;
end;
{ @end $6762D0 }

{ @routine $676300 DScriptGetGUIMiniMapPrimitivesCount }
function DScriptGetGUIMiniMapPrimitivesCount: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitivesCount;
end;
{ @end $676300 }

{ @routine $67631C DScriptGetGUIMiniMapPrimitiveIndexOfTag }
function DScriptGetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer; stdcall;
begin
  for Result := 0 to DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitivesCount - 1 do
    if DMScript.FProject.GetGuiBaseControl.FMiniMap.GetPrimitive(Result).Tag = atag then Exit;
  Result := -1;
end;
{ @end $67631C }

{ @routine $676378 DScriptSetGUIMinimapZoom }
procedure DScriptSetGUIMinimapZoom(zoom: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FMiniMap.FMiniMapZoom := zoom;
end;
{ @end $676378 }

{ @routine $67639C DScriptGetGUIMinimapZoom }
function DScriptGetGUIMinimapZoom: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FMiniMap.FMiniMapZoom;
end;
{ @end $67639C }

{ @routine $6763C0 DScriptSetGUILoadProgressBarActiveIndex }
procedure DScriptSetGUILoadProgressBarActiveIndex(index: Integer); stdcall;
begin
  DMScript.FProject.FMap.FLoadProgressBarActiveIndex := index;
end;
{ @end $6763C0 }

{ @routine $6763D8 DScriptSetGUILoadProgressBarActiveName }
procedure DScriptSetGUILoadProgressBarActiveName(const name: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.FLoadProgressBarActiveIndex :=
    DMScript.FProject.Resources.FProgressBarCollection.IndexByName(name);
end;
{ @end $6763D8 }

{ @routine $67640C DScriptSetGUISaveProgressBarActiveIndex }
procedure DScriptSetGUISaveProgressBarActiveIndex(index: Integer); stdcall;
begin
  DMScript.FProject.FMap.FSaveProgressBarActiveIndex := index;
end;
{ @end $67640C }

{ @routine $676424 DScriptSetGUISaveProgressBarActiveName }
procedure DScriptSetGUISaveProgressBarActiveName(const name: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.FSaveProgressBarActiveIndex :=
    DMScript.FProject.Resources.FProgressBarCollection.IndexByName(name);
end;
{ @end $676424 }

{ @routine $676458 DScriptGetGUISaveProgressBarActiveIndex }
function DScriptGetGUISaveProgressBarActiveIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FSaveProgressBarActiveIndex;
end;
{ @end $676458 }

{ @routine $676468 DScriptGetGUISaveProgressBarActiveName }
function DScriptGetGUISaveProgressBarActiveName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.FProgressBarCollection.NameByIndex(DMScript.FProject.FMap.FSaveProgressBarActiveIndex);
end;
{ @end $676468 }

{ @routine $676498 DScriptGetGUILoadProgressBarActiveIndex }
function DScriptGetGUILoadProgressBarActiveIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FLoadProgressBarActiveIndex;
end;
{ @end $676498 }

{ @routine $6764A8 DScriptGetGUILoadProgressBarActiveName }
function DScriptGetGUILoadProgressBarActiveName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.FProgressBarCollection.NameByIndex(DMScript.FProject.FMap.FLoadProgressBarActiveIndex);
end;
{ @end $6764A8 }

{ @routine $6764D8 DScriptGetGUIProgressBarElementHandle }
function DScriptGetGUIProgressBarElementHandle: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(DMScript.FProject.RenderTree.FProgressBar);
end;
{ @end $6764D8 }

{ @routine $6764EC DScriptSetGUPProgressBarFullScreen }
procedure DScriptSetGUPProgressBarFullScreen(value: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FProgressBar.FFullScreen := value;
end;
{ @end $6764EC }

{ @routine $676510 DScriptGetGUPProgressBarFullScreen }
function DScriptGetGUPProgressBarFullScreen: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FProgressBar.FFullScreen;
end;
{ @end $676510 }

{ @routine $67652C DScriptReloadGUILoadProgressBar }
procedure DScriptReloadGUILoadProgressBar; stdcall;
begin
  DMScript.FProject.RenderTree.FProgressBar.LoadFromFile(DMScript.FProject.Resources.FProgressBarCollection.GetFileByIndex(DMScript.FProject.FMap.FLoadProgressBarActiveIndex));
end;
{ @end $67652C }

{ @routine $6765A8 DScriptReloadGUISaveProgressBar }
procedure DScriptReloadGUISaveProgressBar; stdcall;
begin
  DMScript.FProject.RenderTree.FProgressBar.LoadFromFile(DMScript.FProject.Resources.FProgressBarCollection.GetFileByIndex(DMScript.FProject.FMap.FSaveProgressBarActiveIndex));
end;
{ @end $6765A8 }

{ @routine $676624 DScriptSetGUIElementSelStart }
procedure DScriptSetGUIElementSelStart(index: Integer; selstart: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    TXEditControl(Control).SetSelStart(selstart);
end;
{ @end $676624 }

{ @routine $67665C DScriptSetGUIElementEditChar }
procedure DScriptSetGUIElementEditChar(index: Integer; const editchar: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
  Text: AnsiString;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
  begin
    Text := editchar;
    if Length(Text) > 0 then TXEditControl(Control).FCaretChar := Text[1];
  end;
end;
{ @end $67665C }

{ @routine $6766DC DScriptSetGUIElementEditFilter }
procedure DScriptSetGUIElementEditFilter(index: Integer; const editchar: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    TXEditControl(Control).FEditFilter := editchar;
end;
{ @end $6766DC }

{ @routine $676718 DScriptSetGUIElementEditMultiLineMode }
procedure DScriptSetGUIElementEditMultiLineMode(index: Integer; amode: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    TXEditControl(Control).FEditMultiLineMode := amode;
end;
{ @end $676718 }

{ @routine $676750 DScriptGetGUIElementEditMultiLineMode }
function DScriptGetGUIElementEditMultiLineMode(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    Result := TXEditControl(Control).FEditMultiLineMode
  else
    Result := False;
end;
{ @end $676750 }

{ @routine $676788 DScriptSetGUIElementMaxTextLength }
procedure DScriptSetGUIElementMaxTextLength(index: Integer; maxlen: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    TXEditControl(Control).SetMaxLength(maxlen);
end;
{ @end $676788 }

{ @routine $6767C0 DScriptRegisterGUIShortcut }
procedure DScriptRegisterGUIShortcut(bignorefocus: Boolean; const name: AnsiString; const shortcut: AnsiString; const presstype: AnsiString; const executestate: AnsiString; tag: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.RegisterShortcut(shortcut, 'SHIFT+CTRL+ALT+LBUTTON+RBUTTON+MBUTTON', StringToShortcutPress(presstype), name, executestate, tag, bignorefocus);
end;
{ @end $6767C0 }

{ @routine $67682C DScriptGetRegisterGUIShortcut }
function DScriptGetRegisterGUIShortcut(const name: AnsiString): AnsiString; stdcall;
var
  ShortcutInfo: TXShortCutInfo;
begin
  ShortcutInfo := DMScript.FProject.GetGuiBaseControl.GetShortcutsByName(name);
  if ShortcutInfo <> nil then Result := ShortcutInfo.KeyName else Result := SysUtils.EmptyStr;
end;
{ @end $67682C }

{ @routine $676870 DScriptIsGUIShortcutPressed }
function DScriptIsGUIShortcutPressed(const name: AnsiString): Boolean; stdcall;
var
  ShortCutInfo: TXShortCutInfo;
begin
  ShortCutInfo := DMScript.FProject.GetGuiBaseControl.GetShortcutsByName(name);
  if ShortCutInfo <> nil then
    Result := ShortCutInfo.KeyState = 1
  else
    Result := False;
end;
{ @end $676870 }

{ @routine $67689C DScriptRegisterGUIShortcutIgnoreShift }
procedure DScriptRegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: AnsiString; const shortcut: AnsiString; const signoreshift: AnsiString; const presstype: AnsiString; const executestate: AnsiString; tag: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.RegisterShortcut(shortcut, signoreshift, StringToShortcutPress(presstype), name, executestate, tag, bignorefocus);
end;
{ @end $67689C }

{ @routine $6768D4 DScriptUnregisterGUIShortcut }
procedure DScriptUnregisterGUIShortcut(const name: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.UnregisterShortcut(name);
end;
{ @end $6768D4 }

{ @routine $6768F0 DScriptUnregisterGUIAllShortcuts }
procedure DScriptUnregisterGUIAllShortcuts; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.UnregisterAllShortcuts;
end;
{ @end $6768F0 }

{ @routine $676904 DScriptEmulateGUIShortcut }
procedure DScriptEmulateGUIShortcut(const name: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.EmulateShortcut(name);
end;
{ @end $676904 }

{ @routine $676920 DScriptGUIStoreElementToFile }
procedure DScriptGUIStoreElementToFile(index: Integer; const filename: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if Control is TOSWBaseGuiControl then
      DMScript.FProject.GetGuiBaseControl.StoreElementToFile(Control, filename);
end;
{ @end $676920 }

{ @routine $676958 DScriptGUISetupElementFromFile }
procedure DScriptGUISetupElementFromFile(index: Integer; const filename: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if Control is TOSWBaseGuiControl then
      DMScript.FProject.GetGuiBaseControl.SetupElementFromFile(Control, filename);
end;
{ @end $676958 }

{ @routine $676990 DScriptGUISetupElementFromCollection }
procedure DScriptGUISetupElementFromCollection(index: Integer; const itemname: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if Control is TOSWBaseGuiControl then
      DMScript.FProject.GetGuiBaseControl.FButtons.SetupElement(Control, itemname);
end;
{ @end $676990 }

{ @routine $6769D0 DScriptSetGUIVisibleStretchBrushVisualizer }
procedure DScriptSetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  if not DMScript.FProject.FGameManager.IsGameEventExists(getStretch) then
  begin
    Player := DMScript.GetPlayerByHandle(plhandle);
    if Player = nil then
      DMScript.FProject.FGameManager.GetStretchBrush.Hide(False)
    else
      DMScript.FProject.FGameManager.GetStretchBrush.Show;
    DMScript.FProject.FGameManager.SetUseTargetBrush(busetarget);
    if Player <> nil then
      DMScript.FProject.FGameManager.GetStretchBrush.SetGroupsInfo(Player.StretchGroups);
  end;
end;
{ @end $6769D0 }

{ @routine $676A60 DScriptGetGUIVisibleStretchBrushVisualizer }
function DScriptGetGUIVisibleStretchBrushVisualizer: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.GetStretchBrush.FVisible;
end;
{ @end $676A60 }

{ @routine $676A74 DScriptSetGUIVisibleStretchBrushRender }
procedure DScriptSetGUIVisibleStretchBrushRender(brender: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FVisibleStretchBrushRender := brender;
end;
{ @end $676A74 }

{ @routine $676A90 DScriptSetGUIStretchBrushRenderAddMode }
procedure DScriptSetGUIStretchBrushRenderAddMode(bvalue: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.GetStretchBrush.FAddMode := bvalue;
end;
{ @end $676A90 }

{ @routine $676AB0 DScriptSetGUIElementTag }
procedure DScriptSetGUIElementTag(index: Integer; tag: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Control.Tag := tag;
end;
{ @end $676AB0 }

{ @routine $676AD0 DScriptGetGUIElementTag }
function DScriptGetGUIElementTag(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Result := Control.Tag
  else Result := 0;
end;
{ @end $676AD0 }

{ @routine $676AF0 DScriptSetGUIElementStringTag }
procedure DScriptSetGUIElementStringTag(index: Integer; const tag: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FStringTag := tag;
end;
{ @end $676AF0 }

{ @routine $676B1C DScriptGetGUIElementStringTag }
function DScriptGetGUIElementStringTag(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Result := Control.FStringTag
  else
    Result := EmptyStr;
end;
{ @end $676B1C }

{ @routine $676B5C DScriptGetGUIElementHint }
function DScriptGetGUIElementHint(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  try
    Control := DMScript.GetElementByHandle(index);
    if Control <> nil then
      Result := Control.FHint
    else
      Result := EmptyStr;
  except
  end;
end;
{ @end $676B5C }

{ @routine $676BC0 DScriptSetGUIElementHint }
procedure DScriptSetGUIElementHint(index: Integer; const hint: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FHint := hint;
end;
{ @end $676BC0 }

{ @routine $676BEC DScriptSetGUIClickStretchLogicByIndex }
procedure DScriptSetGUIClickStretchLogicByIndex(logicindex: Integer); stdcall;
begin
  case logicindex of
    1: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.RightFlankDefence);
    2: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.LeftFlankDefence);
    3: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.ClassicDefence);
    4: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.DeepDefence);
    5: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.RightFlankAttack);
    6: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.LeftFlankAttack);
    7: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.ClassicAttack);
    8: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.DeepAttack);
    9: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.Line);
    10: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.PointDot);
    11: DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.FRotate);
  else DMScript.FProject.FGameManager.SetFormationSLogic(DMScript.GetPlayers.Point);
  end;
end;
{ @end $676BEC }

{ @routine $676DD8 DScriptGetGUIClickStretchLogicIndex }
function DScriptGetGUIClickStretchLogicIndex: Integer; stdcall;
var
  Manager: TXGameManager;
begin
  Manager := DMScript.FProject.FGameManager;
  if Manager.FStretchLogic = DMScript.GetPlayers.RightFlankDefence then Result := 1
  else if Manager.FStretchLogic = DMScript.GetPlayers.LeftFlankDefence then Result := 2
  else if Manager.FStretchLogic = DMScript.GetPlayers.ClassicDefence then Result := 3
  else if Manager.FStretchLogic = DMScript.GetPlayers.DeepDefence then Result := 4
  else if Manager.FStretchLogic = DMScript.GetPlayers.RightFlankAttack then Result := 5
  else if Manager.FStretchLogic = DMScript.GetPlayers.LeftFlankAttack then Result := 6
  else if Manager.FStretchLogic = DMScript.GetPlayers.ClassicAttack then Result := 7
  else if Manager.FStretchLogic = DMScript.GetPlayers.DeepAttack then Result := 8
  else if Manager.FStretchLogic = DMScript.GetPlayers.Line then Result := 9
  else if Manager.FStretchLogic = DMScript.GetPlayers.PointDot then Result := 10
  else if Manager.FStretchLogic = DMScript.GetPlayers.FRotate then Result := 11
  else Result := 0;
end;
{ @end $676DD8 }

{ @routine $676F2C DScriptSetGUIAllowDrag }
procedure DScriptSetGUIAllowDrag(index: Integer; drag: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if drag = True then Control.FInputOptions := Control.FInputOptions + [ceDrag]
    else Control.FInputOptions := Control.FInputOptions - [ceDrag];
end;
{ @end $676F2C }

{ @routine $676F78 DScriptSetGUIAllowEvents }
procedure DScriptSetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    if mouse = True then Control.FInputOptions := Control.FInputOptions + [ceMouse]
    else Control.FInputOptions := Control.FInputOptions - [ceMouse];
    if keyboard = True then Control.FInputOptions := Control.FInputOptions + [ceKeyboard]
    else Control.FInputOptions := Control.FInputOptions - [ceKeyboard];
    if focus = True then Control.FInputOptions := Control.FInputOptions + [ceFocuseAble]
    else Control.FInputOptions := Control.FInputOptions - [ceFocuseAble];
  end;
end;
{ @end $676F78 }

{ @routine $677028 DScriptGetGUIAllowEvents }
procedure DScriptGetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    mouse := ceMouse in Control.FInputOptions;
    keyboard := ceKeyboard in Control.FInputOptions;
    focus := ceFocuseAble in Control.FInputOptions;
  end
  else
  begin
    mouse := False;
    keyboard := False;
    focus := False;
  end;
end;
{ @end $677028 }

{ @routine $677080 DScriptSetGUIAllowMouseButtons }
procedure DScriptSetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
  begin
    Control.FSupportedMouseButtons := [];
    if btnleft then Control.FSupportedMouseButtons := Control.FSupportedMouseButtons + [mbLeft];
    if btnright then Control.FSupportedMouseButtons := Control.FSupportedMouseButtons + [mbRight];
    if btnmiddle then Control.FSupportedMouseButtons := Control.FSupportedMouseButtons + [mbMiddle];
  end;
end;
{ @end $677080 }

{ @routine $6770FC DScriptSetGUIElementMaterial }
procedure DScriptSetGUIElementMaterial(index: Integer; const material: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if (Control is TOSWImageGuiControl) then
      TOSWImageGuiControl(Control).SetMaterialName(material);
end;
{ @end $6770FC }

{ @routine $677138 DScriptGetGUIElementMaterial }
function DScriptGetGUIElementMaterial(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and ((Control is TOSWImageGuiControl)) then
    Result := TOSWImageGuiControl(Control).GetMaterialName
  else
    Result := EmptyStr;
end;
{ @end $677138 }

{ @routine $677184 DScriptSetGUIElementStateMaterial }
procedure DScriptSetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
  begin
    TXEditControl(Control).SetNormalMat(anormalmat);
    TXEditControl(Control).SetHoverMat(ahovermat);
  end;
end;
{ @end $677184 }

{ @routine $6771CC DScriptGetGUIElementStateNormalMaterial }
function DScriptGetGUIElementStateNormalMaterial(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    Result := TXEditControl(Control).FStateNormalMaterial
  else
    Result := EmptyStr;
end;
{ @end $6771CC }

{ @routine $67721C DScriptGetGUIElementStateHoverMaterial }
function DScriptGetGUIElementStateHoverMaterial(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXEditControl) then
    Result := TXEditControl(Control).FStateHoverMaterial
  else
    Result := EmptyStr;
end;
{ @end $67721C }

{ @routine $67726C DScriptSetGUIElementMaterialOffset }
procedure DScriptSetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if (Control is TOSWImageGuiControl) then
    begin
      TOSWImageGuiControl(Control).FImageOffsetX := offsx;
      TOSWImageGuiControl(Control).FImageOffsetY := offsy;
    end;
end;
{ @end $67726C }

{ @routine $6772B0 DScriptGetGUICmdCount }
function DScriptGetGUICmdCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FCommands.Count;
end;
{ @end $6772B0 }

{ @routine $6772C8 DScriptGetGUICmdButtonHandleByCmdIndex }
function DScriptGetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer; stdcall;
var
  Cmd: TXCmd;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
  begin
    Cmd := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex);
    Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.FTopLayer.ChildElementByName(Cmd.FButtonName));
  end
  else
    Result := 0;
end;
{ @end $6772C8 }

{ @routine $67732C DScriptGetGUICmdIndexByCmdName }
function DScriptGetGUICmdIndexByCmdName(const cmdname: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FCommands.FindIndex(cmdname);
end;
{ @end $67732C }

{ @routine $67734C DScriptGetGUICmdNameByCmdIndex }
function DScriptGetGUICmdNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    Result := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FName
  else
    Result := EmptyStr;
end;
{ @end $67734C }

{ @routine $6773B0 DScriptGetGUICmdButtonNameByCmdIndex }
function DScriptGetGUICmdButtonNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    Result := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FButtonName
  else
    Result := EmptyStr;
end;
{ @end $6773B0 }

{ @routine $677414 DScriptGetGUICmdVisibleByCmdIndex }
function DScriptGetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean; stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    Result := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FVisible
  else
    Result := False;
end;
{ @end $677414 }

{ @routine $677460 DScriptGetGUICmdEnabledByCmdIndex }
function DScriptGetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean; stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    Result := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FEnable
  else
    Result := False;
end;
{ @end $677460 }

{ @routine $6774AC DScriptGetGUICmdStateNameByCmdIndex }
function DScriptGetGUICmdStateNameByCmdIndex(cmdindex: Integer): AnsiString; stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    Result := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FStateName
  else
    Result := EmptyStr;
end;
{ @end $6774AC }

{ @routine $677510 DScriptGetGUICmdStateRunByCmdIndex }
function DScriptGetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean; stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    Result := DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FStateRun
  else
    Result := False;
end;
{ @end $677510 }

{ @routine $67755C DScriptSetGUICmdStateNameByCmdIndex }
procedure DScriptSetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: AnsiString); stdcall;
begin
  if (cmdindex >= 0) and (cmdindex < DMScript.FProject.FGameManager.FCommands.Count) then
    DMScript.FProject.FGameManager.FCommands.GetItems(cmdindex).FStateName := value;
end;
{ @end $67755C }

{ @routine $6775AC DScriptSetGUIElementEnabled }
procedure DScriptSetGUIElementEnabled(index: Integer; value: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  if DMScript.FProject <> nil then
  begin
    Control := DMScript.GetElementByHandle(index);
    if Control <> nil then
      if (Control is TXButton) then
        TXButton(Control).SetEnable(value);
  end;
end;
{ @end $6775AC }

{ @routine $6775F4 DScriptGetGUIElementEnabled }
function DScriptGetGUIElementEnabled(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  if DMScript.FProject <> nil then
  begin
    Control := DMScript.GetElementByHandle(index);
    if (Control <> nil) and (Control is TXButton) then Result := TXButton(Control).FEnabled
    else Result := False;
  end;
end;
{ @end $6775F4 }

{ @routine $677638 DScriptGetGUIElementFontTextRect }
procedure DScriptGetGUIElementFontTextRect(const fontname: AnsiString; const text: AnsiString; var width: Integer; var height: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
  TextWidth, TextHeight: Single;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Bitmap.Font.CalcStringRect(text, width, height, False)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
    begin
      Wide.GetFont.TextMetrics(text, TextWidth, TextHeight);
      width := OSWGeometry.Round(TextWidth);
      height := OSWGeometry.Round(TextHeight);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;
{ @end $677638 }

{ @routine $6776DC DScriptGetGUIElementFontWideTextRect }
procedure DScriptGetGUIElementFontWideTextRect(const fontname: AnsiString; arg: Integer; var width: Integer; var height: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
  TextWidth, TextHeight: Single;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  arg := ClampValue(arg, 0, 255);
  if Bitmap <> nil then
    Bitmap.Font.CalcStringRect(gWideStrings[arg], width, height, False)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
    begin
      Wide.GetFont.WTextMetrics(gWideStrings[arg], TextWidth, TextHeight);
      width := OSWGeometry.Round(TextWidth);
      height := OSWGeometry.Round(TextHeight);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;
{ @end $6776DC }

{ @routine $6777E0 DScriptGetGUIElementFontHeight }
function DScriptGetGUIElementFontHeight(const fontname: AnsiString): Integer; stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Result := 0;
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Result := Bitmap.Font.FFontHeight
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Result := OSWGeometry.Round(Wide.GetFont.FFontHeight);
  end;
end;
{ @end $6777E0 }

{ @routine $67784C DScriptSetGUIElementFontHeight }
procedure DScriptSetGUIElementFontHeight(const fontname: AnsiString; const val: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Bitmap.Font.FFontHeight := val
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Wide.GetFont.SetFontHeight(val);
  end;
end;
{ @end $67784C }

{ @routine $6778B8 DScriptGetGUIFontCharOffsetX }
function DScriptGetGUIFontCharOffsetX(const fontname: AnsiString; const ch: Integer): Integer; stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Result := Bitmap.Font.GetCharOffsetX(ch)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Result := OSWGeometry.Round(Wide.GetFont.FCharOffsetX);
  end;
end;
{ @end $6778B8 }

{ @routine $677928 DScriptSetGUIFontCharOffsetX }
procedure DScriptSetGUIFontCharOffsetX(const fontname: AnsiString; const ch, val: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Bitmap.Font.SetCharOffsetX(ch, val)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Wide.GetFont.FCharOffsetX := val;
  end;
end;
{ @end $677928 }

{ @routine $677994 DScriptGetGUIFontCharWidth }
function DScriptGetGUIFontCharWidth(const fontname: AnsiString; const ch: Integer): Integer; stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Result := Bitmap.Font.GetCharWidth(ch)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Result := OSWGeometry.Round(Wide.GetFont.TextCharWidth(Char(ch)));
  end;
end;
{ @end $677994 }

{ @routine $677A0C DScriptSetGUIFontCharWidth }
procedure DScriptSetGUIFontCharWidth(const fontname: AnsiString; const ch, val: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Bitmap.Font.SetCharWidth(ch, val);
end;
{ @end $677A0C }

{ @routine $677A40 DScriptGetGUIWrappedTextByFont }
function DScriptGetGUIWrappedTextByFont(const fontname: AnsiString; const text: AnsiString; width: Integer): AnsiString; stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Result := text;
  if (text = '') or (width < 1) then Exit;
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Result := Bitmap.Font.WrapString(text, width, False)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Result := Wide.GetFont.TextWrap(text, width, #13);
  end;
end;
{ @end $677A40 }

{ @routine $677AE0 DScriptGetGUIWrappedWideTextByFont }
procedure DScriptGetGUIWrappedWideTextByFont(const fontname: AnsiString; arg: Integer; width: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  arg := ClampValue(arg, 0, 255);
  if width < 1 then Exit;
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    gWideStrings[arg] := Bitmap.Font.WrapString(gWideStrings[arg], width, False)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      gWideStrings[arg] := Wide.GetFont.WTextWrap(gWideStrings[arg], width, #13);
  end;
end;
{ @end $677AE0 }

{ @routine $677BFC DScriptSetGUIElementHoverEnabled }
procedure DScriptSetGUIElementHoverEnabled(index: Integer; value: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then
    TXButton(Control).FHoverEnabled := value;
end;
{ @end $677BFC }

{ @routine $677C34 DScriptSetGUIElementCurrentProperty }
procedure DScriptSetGUIElementCurrentProperty(index: Integer; const sprop: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then
    if SameText(sprop, 'DownProperty') then
      TXButton(Control).SetCurrentProperty(TXButton(Control).FDown)
    else if SameText(sprop, 'CheckOnProperty') then
      TXButton(Control).SetCurrentProperty(TXButton(Control).FCheckOn)
    else if SameText(sprop, 'UpProperty') then
      TXButton(Control).SetCurrentProperty(TXButton(Control).FUp)
    else TXButton(Control).SetCurrentProperty(TXButton(Control).FDisabled);
end;
{ @end $677C34 }

{ @routine $677D14 DScriptSetGUIElementVisibleProperties }
procedure DScriptSetGUIElementVisibleProperties(index: Integer; const visprop, matname: AnsiString; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
  VisibleProperties: TXButtonVisibleProperties;
  Color: TVector4f;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then
  begin
    if SameText(visprop, 'DownProperty') then VisibleProperties := TXButton(Control).FDown
    else if SameText(visprop, 'CheckOnProperty') then VisibleProperties := TXButton(Control).FCheckOn
    else if SameText(visprop, 'UpProperty') then VisibleProperties := TXButton(Control).FUp
    else if SameText(visprop, 'HoverProperty') then VisibleProperties := TXButton(Control).FHover
    else VisibleProperties := TXButton(Control).FDisabled;
    if VisibleProperties <> nil then
    begin
      VisibleProperties.SetTextureName(matname);
      VisibleProperties.FXOffset := xoffset;
      VisibleProperties.FYOffset := yoffset;
      VisibleProperties.FTextXOffset := textxoffset;
      VisibleProperties.FTextYOffset := textyoffset;
      VisibleProperties.FCursorIndex := cursorind;
      SetVector(Color, textcolorr, textcolorg, textcolorb, textcolora);
      VisibleProperties.FTextColor := Color;
    end;
  end;
end;
{ @end $677D14 }

{ @routine $677E64 DScriptGetGUIElementHoverEnabled }
function DScriptGetGUIElementHoverEnabled(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then
    Result := TXButton(Control).FHoverEnabled
  else
    Result := False;
end;
{ @end $677E64 }

{ @routine $677E9C DScriptSetGUIElementButtonStyle }
procedure DScriptSetGUIElementButtonStyle(index: Integer; const astyle: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if (Control is TXButton) then
      TXButton(Control).FButtonStyle := StringToButtonStyle(astyle);
end;
{ @end $677E9C }

{ @routine $677ED8 DScriptGetGUIElementButtonStyle }
function DScriptGetGUIElementButtonStyle(index: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then Result := ButtonStyleToString(TXButton(Control).FButtonStyle)
  else Result := SysUtils.EmptyStr;
end;
{ @end $677ED8 }

{ @routine $677F28 DScriptSetGUIElementChecked }
procedure DScriptSetGUIElementChecked(index: Integer; const avalue: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then
    TXButton(Control).FChecked := avalue;
end;
{ @end $677F28 }

{ @routine $677F60 DScriptGetGUIElementChecked }
function DScriptGetGUIElementChecked(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXButton) then
    Result := TXButton(Control).FChecked
  else
    Result := False;
end;
{ @end $677F60 }

{ @routine $677F98 DScriptSetGUIScrollButtonSource }
procedure DScriptSetGUIScrollButtonSource(index: Integer; buttonid: Integer;
  const source: AnsiString; autoalign: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiLayer) then
    case buttonid of
      0: TXGuiLayer(Control).GetHScroll.SetScrollUpSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      1: TXGuiLayer(Control).GetHScroll.SetScrollerSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      2: TXGuiLayer(Control).GetHScroll.SetScrollDownSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      3: TXGuiLayer(Control).GetVScroll.SetScrollUpSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      4: TXGuiLayer(Control).GetVScroll.SetScrollerSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      5: TXGuiLayer(Control).GetVScroll.SetScrollDownSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
    end
  else if (Control <> nil) and (Control is TXGuiScroll) then
    case buttonid of
      0: TXGuiScroll(Control).SetScrollUpSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      1: TXGuiScroll(Control).SetScrollerSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      2: TXGuiScroll(Control).SetScrollDownSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
    end
  else if (Control <> nil) and (Control is TXGuiListBox) then
    case buttonid of
      0: TXGuiListBox(Control).FScrollBar.SetScrollUpSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      1: TXGuiListBox(Control).FScrollBar.SetScrollerSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
      2: TXGuiListBox(Control).FScrollBar.SetScrollDownSource(DMScript.FProject.GetGuiBaseControl.FButtons.GetButtonByName(source), autoalign);
    end;
end;
{ @end $677F98 }

{ @routine $6782A0 DScriptSetGUIScrollBarPosition }
procedure DScriptSetGUIScrollBarPosition(index: Integer; apos: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiScroll) then
    TXGuiScroll(Control).SetScrollPosition(apos);
end;
{ @end $6782A0 }

{ @routine $6782D8 DScriptGetGUIScrollBarPosition }
function DScriptGetGUIScrollBarPosition(index: Integer): Single; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiScroll) then
    Result := TXGuiScroll(Control).GetScrollPosition
  else
    Result := 0.0;
end;
{ @end $6782D8 }

{ @routine $67831C DScriptSetGUIScrollBarAutoScrollSpeed }
procedure DScriptSetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiScroll) then
    TXGuiScroll(Control).FBarAutoScrollSpeed := aspeed;
end;
{ @end $67831C }

{ @routine $678354 DScriptGetGUIScrollBarAutoScrollSpeed }
function DScriptGetGUIScrollBarAutoScrollSpeed(index: Integer): Single; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiScroll) then
    Result := TXGuiScroll(Control).FBarAutoScrollSpeed
  else
    Result := 0.0;
end;
{ @end $678354 }

{ @routine $678398 DScriptGetGUIElementVScroll }
function DScriptGetGUIElementVScroll(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiLayer) then Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetVScroll)
  else Result := 0;
end;
{ @end $678398 }

{ @routine $6783D0 DScriptGetGUIElementHScroll }
function DScriptGetGUIElementHScroll(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiLayer) then Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetHScroll)
  else Result := 0;
end;
{ @end $6783D0 }

{ @routine $678408 DScriptSetGUIElementAllowScroll }
procedure DScriptSetGUIElementAllowScroll(index: Integer; allow: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
    Control.FAllowScroll := allow;
end;
{ @end $678408 }

{ @routine $678430 DScriptGetGUIElementAllowScroll }
function DScriptGetGUIElementAllowScroll(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiControl) then
    Result := Control.FAllowScroll
  else
    Result := True;
end;
{ @end $678430 }

{ @routine $678458 DScriptSetGUIScrollEnabled }
procedure DScriptSetGUIScrollEnabled(index: Integer; enabled: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiLayer) then
    TXGuiLayer(Control).FScrollEnabled := enabled;
end;
{ @end $678458 }

{ @routine $678490 DScriptGetGUIScrollEnabled }
function DScriptGetGUIScrollEnabled(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiLayer) then
    Result := TXGuiLayer(Control).FScrollEnabled
  else
    Result := False;
end;
{ @end $678490 }

{ @routine $6784C8 DScriptSetGUIElementName }
procedure DScriptSetGUIElementName(index: Integer; const name: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.FName := name;
end;
{ @end $6784C8 }

{ @routine $6784F4 DScriptSetGUIElementZOrder }
procedure DScriptSetGUIElementZOrder(index: Integer; z: Integer); stdcall;
var
  Control: TOSWBaseSceneObject;
  Order: Integer;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control.FParent <> nil) then
  begin
    Order := z;
    if Order < 0 then Order := 0;
    if Order >= Control.FParent.GetCount then Order := Control.FParent.GetCount - 1;
    Control.FParent.Insert(Order, Control);
  end;
end;
{ @end $6784F4 }

{ @routine $678544 DScriptGetGUIElementZOrder }
function DScriptGetGUIElementZOrder(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control.FParent <> nil) then
    Result := Control.GetIndex
  else
    Result := 0;
end;
{ @end $678544 }

{ @routine $67856C DScriptGetGUIElementScrollButtonIndex }
function DScriptGetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(wndindex);
  if (Control <> nil) and (Control is TXGuiLayer) then
    case buttonid of
      0: Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetHScroll.FStartButton);
      1: Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetHScroll.FThumb);
      2: Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetHScroll.FEndButton);
      3: Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetVScroll.FStartButton);
      4: Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetVScroll.FThumb);
      5: Result := GuiObjToScriptHandle(TXGuiLayer(Control).GetVScroll.FEndButton);
    else Result := 0;
    end
  else if (Control <> nil) and (Control is TXGuiScroll) then
    case buttonid of
      0: Result := GuiObjToScriptHandle(TXGuiScroll(Control).FStartButton);
      1: Result := GuiObjToScriptHandle(TXGuiScroll(Control).FThumb);
      2: Result := GuiObjToScriptHandle(TXGuiScroll(Control).FEndButton);
    else Result := 0;
    end
  else Result := 0;
end;
{ @end $67856C }

{ @routine $678670 DScriptGUIElementBringToFront }
procedure DScriptGUIElementBringToFront(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.BringToFront;
end;
{ @end $678670 }

{ @routine $678690 DScriptGUIElementSendToBack }
procedure DScriptGUIElementSendToBack(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    Control.SendToBack;
end;
{ @end $678690 }

{ @routine $6786B0 DScriptGetGUIScrollWindowScrollerVisible }
function DScriptGetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiLayer) then
  begin
    if byhoriz = True then
      with TXGuiLayer(Control) do Result := FScrollEnabled and (FWidth > FLogicWidth)
    else
      with TXGuiLayer(Control) do Result := FScrollEnabled and (FHeight > FLogicHeight);
  end
  else Result := False;
end;
{ @end $6786B0 }

{ @routine $678728 DScriptGetGUIElementFadeStarted }
function DScriptGetGUIElementFadeStarted(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWImageGuiControl) then
    Result := TOSWImageGuiControl(Control).FFadeStarted
  else
    Result := False;
end;
{ @end $678728 }

{ @routine $678760 DScriptSetGUICameraControl }
procedure DScriptSetGUICameraControl(index: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FCameraControl := DMScript.GetElementByHandle(index);
end;
{ @end $678760 }

{ @routine $67878C DScriptGetGUIPreviousMouseCoord }
procedure DScriptGetGUIPreviousMouseCoord(var ax, ay: Integer); stdcall;
begin
  with DMScript.FProject.GetGuiBaseControl do
  begin
    ax := FPreviousMouseX;
    ay := FPreviousMouseY;
  end;
end;
{ @end $67878C }

{ @routine $6787B8 DScriptGetGUICurrentMouseCoord }
procedure DScriptGetGUICurrentMouseCoord(var ax, ay: Integer); stdcall;
begin
  with DMScript.FProject.GetGuiBaseControl do
  begin
    ax := FMouseX;
    ay := FMouseY;
  end;
end;
{ @end $6787B8 }

{ @routine $6787E4 DScriptGetCurrentMouseWorldCoord }
procedure DScriptGetCurrentMouseWorldCoord(var arayx, arayy, arayz: Single); stdcall;
begin
  arayx := DMScript.FProject.FMouseTerrainPosition[0];
  arayy := DMScript.FProject.FMouseTerrainPosition[2];
  arayz := -DMScript.FProject.FMouseTerrainPosition[1];
end;
{ @end $6787E4 }

{ @routine $678828 DScriptGetGUIElementUnderMouse }
function DScriptGetGUIElementUnderMouse: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.ElementUnderMouse);
end;
{ @end $678828 }

{ @routine $67883C DScriptGetGUIMinimapUnderMouse }
function DScriptGetGUIMinimapUnderMouse: Boolean; stdcall;
begin
  with DMScript.FProject.GetGuiBaseControl do Result := IsMiniMapUnderPoint(FMouseX, FMouseY);
end;
{ @end $67883C }

{ @routine $67885C DScriptSetGUIElementFocusedHandle }
procedure DScriptSetGUIElementFocusedHandle(aindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then Control.SetFocused(True)
  else if GetFocusedControl <> nil then GetFocusedControl.SetFocused(False);
end;
{ @end $67885C }

{ @routine $678894 DScriptGetGUIFocusedElementHandle }
function DScriptGetGUIFocusedElementHandle: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(GetFocusedControl);
end;
{ @end $678894 }

{ @routine $67889C DScriptGetGUIElementFocusedByHandle }
function DScriptGetGUIElementFocusedByHandle(aindex: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then
    Result := Control.GetFocused
  else
    Result := False;
end;
{ @end $67889C }

{ @routine $6788C0 DScriptGUIInvalidateChildrenPositions }
procedure DScriptGUIInvalidateChildrenPositions(aindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then Control.InvalidateChildrenPositions
  else DMScript.FProject.GetGuiBaseControl.InvalidateChildrenPositions;
end;
{ @end $6788C0 }

{ @routine $6788F4 DScriptGUIInvalidateParentPositions }
procedure DScriptGUIInvalidateParentPositions(aindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then
    Control.InvalidateParentPositions;
end;
{ @end $6788F4 }

{ @routine $678914 DScriptSetGUIElementBackgroundMaterial }
procedure DScriptSetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Assigned(Control) and (Control is TXGuiBackground) then
    case side of
      0: TXGuiBackground(Control).SetMatTile(matname);
      1: TXGuiBackground(Control).SetMatSideLeft(matname);
      2: TXGuiBackground(Control).SetMatSideTop(matname);
      3: TXGuiBackground(Control).SetMatSideRight(matname);
      4: TXGuiBackground(Control).SetMatSideBottom(matname);
      -1: TXGuiBackground(Control).SetMatCornerLT(matname);
      -2: TXGuiBackground(Control).SetMatCornerRT(matname);
      -3: TXGuiBackground(Control).SetMatCornerRB(matname);
      -4: TXGuiBackground(Control).SetMatCornerLB(matname);
    end;
end;
{ @end $678914 }

{ @routine $6789F0 DScriptSetGUIElementBackgroundSideOffset }
procedure DScriptSetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGuiBackground) then
    TXGuiBackground(Control).FBackgroundSideOffset := offset;
end;
{ @end $6789F0 }

{ @routine $678A28 DScriptSetGUIElementBackgroundCornerOffset }
procedure DScriptSetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGuiBackground) then
    TXGuiBackground(Control).FBackgroundCornerOffset := offset;
end;
{ @end $678A28 }

{ @routine $678A60 DScriptSetGUIElementBackgroundTextureOffset }
procedure DScriptSetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
  Tile: TTexPoint;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGuiBackground) then
  begin
    TXGuiBackground(Control).FLeftT := left;
    TXGuiBackground(Control).FRightT := right;
    TXGuiBackground(Control).FTopS := top;
    TXGuiBackground(Control).FBottomS := bottom;
    Tile := TexPointMake(tilex, tiley);
    TXGuiBackground(Control).FTileS := Tile.S;
    TXGuiBackground(Control).FTileT := Tile.T;
  end;
end;
{ @end $678A60 }

{ @routine $678ADC DScriptGetGUIElementBackgroundTextureOffset }
procedure DScriptGetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then
    if (Control is TXGuiBackground) then
    begin
      left := TXGuiBackground(Control).FLeftT;
      right := TXGuiBackground(Control).FRightT;
      top := TXGuiBackground(Control).FTopS;
      bottom := TXGuiBackground(Control).FBottomS;
      tilex := TXGuiBackground(Control).FTileS;
      tiley := TXGuiBackground(Control).FTileT;
    end;
end;
{ @end $678ADC }

{ @routine $678B50 DScriptGUISetGroupDataViewerMatName }
procedure DScriptGUISetGroupDataViewerMatName(const matname: AnsiString); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerMaterialIndex :=
    DMScript.FProject.RenderTree.FGroupDataViewer.FMaterialLibrary.GetLibMaterialIndex(matname);
end;
{ @end $678B50 }

{ @routine $678B98 DScriptGUISetGroupDataViewerBlinked }
procedure DScriptGUISetGroupDataViewerBlinked(avalue: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerBlinked := avalue;
end;
{ @end $678B98 }

{ @routine $678BBC DScriptGUISetGroupDataViewerBlinkingCount }
procedure DScriptGUISetGroupDataViewerBlinkingCount(avalue: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerBlinkingCount := avalue;
end;
{ @end $678BBC }

{ @routine $678BE0 DScriptGUISetGroupDataViewerBlinkingFreq }
procedure DScriptGUISetGroupDataViewerBlinkingFreq(avalue: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerBlinkingFreq := avalue;
end;
{ @end $678BE0 }

{ @routine $678C04 DScriptGUISetGroupDataViewerFade }
procedure DScriptGUISetGroupDataViewerFade(avalue: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerFade := avalue;
end;
{ @end $678C04 }

{ @routine $678C28 DScriptGUISetGroupDataViewerFadeCount }
procedure DScriptGUISetGroupDataViewerFadeCount(avalue: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerFadeCount := avalue;
end;
{ @end $678C28 }

{ @routine $678C4C DScriptGUISetGroupDataViewerFadeFreq }
procedure DScriptGUISetGroupDataViewerFadeFreq(avalue: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerFadeFreq := avalue;
end;
{ @end $678C4C }

{ @routine $678C70 DScriptGUISetGroupDataViewerSize }
procedure DScriptGUISetGroupDataViewerSize(avalue: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerSize := avalue;
end;
{ @end $678C70 }

{ @routine $678C94 DScriptGUISetGroupDataViewerMinDistance }
procedure DScriptGUISetGroupDataViewerMinDistance(avalue: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerMinDistance := avalue;
end;
{ @end $678C94 }

{ @routine $678CB8 DScriptGUISetGroupDataViewerMidDistance }
procedure DScriptGUISetGroupDataViewerMidDistance(avalue: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerMidDistance := avalue;
end;
{ @end $678CB8 }

{ @routine $678CDC DScriptGUISetGroupDataViewerMaxDistance }
procedure DScriptGUISetGroupDataViewerMaxDistance(avalue: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerMaxDistance := avalue;
end;
{ @end $678CDC }

{ @routine $678D00 DScriptGUISetGroupDataViewerAutoDestroy }
procedure DScriptGUISetGroupDataViewerAutoDestroy(avalue: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupDataViewerAutoDestroy := avalue;
end;
{ @end $678D00 }

{ @routine $678D24 DScriptGUIAddGroupDataViewer }
procedure DScriptGUIAddGroupDataViewer(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then DMScript.FProject.RenderTree.FGroupDataViewer.FGroups.AddGroupDataViewerItem.FGroup := Group;
end;
{ @end $678D24 }

{ @routine $678D64 DScriptGUIDeleteGroupDataViewer }
procedure DScriptGUIDeleteGroupDataViewer(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then DMScript.FProject.RenderTree.FGroupDataViewer.FGroups.DeleteGroup(Group);
end;
{ @end $678D64 }

{ @routine $678DA0 DScriptGUIGetGroupDataViewerExist }
function DScriptGUIGetGroupDataViewerExist(agrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then Result := DMScript.FProject.RenderTree.FGroupDataViewer.FGroups.GetGroupDataViewerItemIndexByGroup(Group) >= 0
  else Result := False;
end;
{ @end $678DA0 }

{ @routine $678DE8 DScriptGUIAddGroupDataViewerFixed }
procedure DScriptGUIAddGroupDataViewerFixed(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then DMScript.FProject.RenderTree.FGroupDataViewer.FFixedGroups.AddGroupDataViewerItem.FGroup := Group;
end;
{ @end $678DE8 }

{ @routine $678E28 DScriptGUIDeleteGroupDataViewerFixed }
procedure DScriptGUIDeleteGroupDataViewerFixed(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
  Index: Integer;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then
  begin
    Index := DMScript.FProject.RenderTree.FGroupDataViewer.FFixedGroups.GetGroupDataViewerItemIndexByGroup(Group);
    if Index >= 0 then DMScript.FProject.RenderTree.FGroupDataViewer.FFixedGroups.Delete(Index);
  end;
end;
{ @end $678E28 }

{ @routine $678E8C DScriptGUIGetGroupDataViewerFixedExist }
function DScriptGUIGetGroupDataViewerFixedExist(agrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then Result := DMScript.FProject.RenderTree.FGroupDataViewer.FFixedGroups.GetGroupDataViewerItemIndexByGroup(Group) >= 0
  else Result := False;
end;
{ @end $678E8C }

{ @routine $678ED4 DScriptGUIClearGroupDataViewerFixed }
procedure DScriptGUIClearGroupDataViewerFixed; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FFixedGroups.Clear;
end;
{ @end $678ED4 }

{ @routine $678EF4 DScriptGUIClearGroupDataViewer }
procedure DScriptGUIClearGroupDataViewer; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroups.Clear;
end;
{ @end $678EF4 }

{ @routine $678F14 DScriptGUIFullClearGroupDataViewer }
procedure DScriptGUIFullClearGroupDataViewer; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.Clear;
end;
{ @end $678F14 }

{ @routine $678F30 DScriptGUIAddGroupDataViewerZone }
procedure DScriptGUIAddGroupDataViewerZone(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.Add(Group);
end;
{ @end $678F30 }

{ @routine $678F6C DScriptGUIDeleteGroupDataViewerZone }
procedure DScriptGUIDeleteGroupDataViewerZone(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.GetZoneByGroup(Group).Free;
end;
{ @end $678F6C }

{ @routine $678FB0 DScriptGUIGetGroupDataViewerZoneExist }
function DScriptGUIGetGroupDataViewerZoneExist(agrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if Group <> nil then Result := DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.GetZoneByGroup(Group) <> nil
  else Result := False;
end;
{ @end $678FB0 }

{ @routine $678FF8 DScriptGUIClearGroupDataViewerZones }
procedure DScriptGUIClearGroupDataViewerZones; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.Clear;
end;
{ @end $678FF8 }

{ @routine $679018 DScriptGUISetCurrentGroupDataViewerSelectionByPlayerHandle }
procedure DScriptGUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(aplhandle);
  DMScript.FProject.RenderTree.FGroupDataViewer.SetSelectionViewer(Player);
end;
{ @end $679018 }

{ @routine $67904C DScriptGUIClearAllPlayersGroupDataViewerSelection }
procedure DScriptGUIClearAllPlayersGroupDataViewerSelection; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.ClearSelections;
end;
{ @end $67904C }

{ @routine $679068 DScriptGUIClearGroupDataViewerCurrentSelection }
procedure DScriptGUIClearGroupDataViewerCurrentSelection; stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection.Clear;
end;
{ @end $679068 }

{ @routine $6790A4 DScriptGUIAddGroupDataViewerCurrentSelection }
procedure DScriptGUIAddGroupDataViewerCurrentSelection(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection.AddGroup(Group);
end;
{ @end $6790A4 }

{ @routine $6790F8 DScriptGUIDeleteGroupDataViewerCurrentSelection }
procedure DScriptGUIDeleteGroupDataViewerCurrentSelection(agrhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection.DeleteGroup(Group);
end;
{ @end $6790F8 }

{ @routine $67914C DScriptGUIGetGroupDataViewerCurrentSelectionExist }
function DScriptGUIGetGroupDataViewerCurrentSelectionExist(agrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(agrhandle);
  if DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection <> nil then
    Result := DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection.GroupIndex(Group) >= 0;
end;
{ @end $67914C }

{ @routine $6791AC DScriptGUICurrentGroupDataViewerSelectionApplyProperties }
procedure DScriptGUICurrentGroupDataViewerSelectionApplyProperties; stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection.ApplyProperties;
end;
{ @end $6791AC }

{ @routine $6791E8 DScriptGUISetGroupDataViewerCurrentSelectionEnabled }
procedure DScriptGUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FCurrentSelection.FEnabled := avalue;
end;
{ @end $6791E8 }

{ @routine $67922C DScriptGUICurrentGroupDataViewerSelectionBorderRayCastEnabled }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: Boolean); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FBorderRayCastEnabled := araycastenabled;
end;
{ @end $67922C }

{ @routine $679270 DScriptGUICurrentGroupDataViewerSelectionBorderColorInside }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderColorInside(r: Single; g: Single; b: Single; a: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FOuterColor := VectorMake(r, g, b, a);
end;
{ @end $679270 }

{ @routine $6792D4 DScriptGUICurrentGroupDataViewerSelectionBorderColorOutside }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderColorOutside(r: Single; g: Single; b: Single; a: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FInnerColor := VectorMake(r, g, b, a);
end;
{ @end $6792D4 }

{ @routine $679338 DScriptGUICurrentGroupDataViewerSelectionBorderSize }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderSize(asize: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FCurrentGroupDataViewerSelectionBorderSize := asize;
end;
{ @end $679338 }

{ @routine $67937C DScriptGUICurrentGroupDataViewerSelectionBorderOffset }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FCurrentGroupDataViewerSelectionBorderOffset := aoffset;
end;
{ @end $67937C }

{ @routine $6793C0 DScriptGUICurrentGroupDataViewerSelectionBorderAngleStep }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FCurrentGroupDataViewerSelectionBorderAngleStep := aanglestep;
end;
{ @end $6793C0 }

{ @routine $679404 DScriptGUICurrentGroupDataViewerSelectionBorderTouchLength }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FCurrentGroupDataViewerSelectionBorderTouchLength := atouchlength;
end;
{ @end $679404 }

{ @routine $679448 DScriptGUICurrentGroupDataViewerSelectionBorderTouchEmptyLength }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Single); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FCurrentGroupDataViewerSelectionBorderTouchEmptyLength := atouchemptylength;
end;
{ @end $679448 }

{ @routine $67948C DScriptGUICurrentGroupDataViewerSelectionBorderTouchEnabled }
procedure DScriptGUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: Boolean); stdcall;
begin
  if DMScript.FProject.RenderTree.FGroupDataViewer.FGroups <> nil then
    DMScript.FProject.RenderTree.FGroupDataViewer.FGroupZones.FCurrentGroupDataViewerSelectionBorderTouchEnabled := atouchenabled;
end;
{ @end $67948C }

{ @routine $6794D0 DScriptSetGUIListBoxWideMode }
procedure DScriptSetGUIListBoxWideMode(index: Integer; amode: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).SetIsWideList(amode);
end;
{ @end $6794D0 }

{ @routine $679524 DScriptGetGUIListBoxWideMode }
function DScriptGetGUIListBoxWideMode(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).FWideMode
  else Result := False;
end;
{ @end $679524 }

{ @routine $679578 DScriptSetGUIListBoxSelectedMaterialName }
procedure DScriptSetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).FSelectionMaterial.SetLibMaterialName(amaterial);
end;
{ @end $679578 }

{ @routine $6795D0 DScriptSetGUIListBoxScrollerMaterialName }
procedure DScriptSetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).FScrollBar.SetMaterialName(amaterial);
end;
{ @end $6795D0 }

{ @routine $67962C DScriptSetGUIListBoxMouseTrackMaterialName }
procedure DScriptSetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).FHoverMaterial.SetLibMaterialName(amaterial);
end;
{ @end $67962C }

{ @routine $679684 DScriptSetGUIListBoxMouseTrackFontColor }
procedure DScriptSetGUIListBoxMouseTrackFontColor(index: Integer; r: Single; g: Single; b: Single; a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).FHoverFontColor := VectorMake(r, g, b, a);
end;
{ @end $679684 }

{ @routine $6796F8 DScriptGetGUIListBoxItemsCount }
function DScriptGetGUIListBoxItemsCount(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).GetItemsCount
  else Result := 0;
end;
{ @end $6796F8 }

{ @routine $67974C DScriptGUIListBoxClear }
procedure DScriptGUIListBoxClear(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).ClearItems;
end;
{ @end $67974C }

{ @routine $67979C DScriptGUIListBoxClearSilent }
procedure DScriptGUIListBoxClearSilent(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  SavedOnChange: TNotifyEvent;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    with TXGuiListBox(Control) do
    begin
      SavedOnChange := FOnChange;
      FOnChange := nil;
      ClearItems;
      FOnChange := SavedOnChange;
    end;
end;
{ @end $67979C }

{ @routine $679828 DScriptGUIListBoxAddItem }
procedure DScriptGUIListBoxAddItem(index: Integer; const avalue: AnsiString; atag: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).AddItemA(avalue, atag);
end;
{ @end $679828 }

{ @routine $679880 DScriptGUIListBoxAddWideItem }
procedure DScriptGUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
  begin
    arg := ClampValue(arg, 0, 255);
    TXGuiListBox(Control).AddItemW(gWideStrings[arg], atag);
  end;
end;
{ @end $679880 }

{ @routine $6798F0 DScriptGUIListBoxInsertItem }
procedure DScriptGUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: AnsiString; atag: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).InsertItemA(avalue, atag, aitemindex);
end;
{ @end $6798F0 }

{ @routine $67994C DScriptGUIListBoxInsertWideItem }
procedure DScriptGUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
  begin
    arg := ClampValue(arg, 0, 255);
    TXGuiListBox(Control).InsertItemW(gWideStrings[arg], atag, aitemindex);
  end;
end;
{ @end $67994C }

{ @routine $6799C0 DScriptGUIListBoxDeleteItem }
procedure DScriptGUIListBoxDeleteItem(index: Integer; aitemindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).DeleteItem(aitemindex);
end;
{ @end $6799C0 }

{ @routine $679A14 DScriptGUIListBoxDeleteItemSilent }
procedure DScriptGUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  SavedOnChange: TNotifyEvent;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    with TXGuiListBox(Control) do
    begin
      SavedOnChange := FOnChange;
      FOnChange := nil;
      DeleteItem(aitemindex);
      FOnChange := SavedOnChange;
    end;
end;
{ @end $679A14 }

{ @routine $679AA4 DScriptSetGUIListBoxItemValue }
procedure DScriptSetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).SetItemAByIndex(aitemindex, aitemvalue);
end;
{ @end $679AA4 }

{ @routine $679AFC DScriptSetGUIListBoxItemWideValue }
procedure DScriptSetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
  begin
    arg := ClampValue(arg, 0, 255);
    TXGuiListBox(Control).SetItemWByIndex(aitemindex, gWideStrings[arg]);
  end;
end;
{ @end $679AFC }

{ @routine $679B6C DScriptGetGUIListBoxItemValue }
function DScriptGetGUIListBoxItemValue(index: Integer; aitemindex: Integer): AnsiString; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).GetItemAByIndex(aitemindex)
  else Result := SysUtils.EmptyStr;
end;
{ @end $679B6C }

{ @routine $679BD8 DScriptGetGUIListBoxItemWideValue }
procedure DScriptGetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  arg := ClampValue(arg, 0, 255);
  if (Control <> nil) and (Control is TXGuiListBox) then
    gWideStrings[arg] := TXGuiListBox(Control).GetItemWByIndex(aitemindex)
  else
    gWideStrings[arg] := EmptyWideStr;
end;
{ @end $679BD8 }

{ @routine $679C98 DScriptSetGUIListBoxItemTag }
procedure DScriptSetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).SetItemTagByIndex(aitemindex, aitemtag);
end;
{ @end $679C98 }

{ @routine $679CF0 DScriptGetGUIListBoxItemTag }
function DScriptGetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).GetItemTagByIndex(aitemindex)
  else Result := 0;
end;
{ @end $679CF0 }

{ @routine $679D48 DScriptSetGUIListBoxTopIndex }
procedure DScriptSetGUIListBoxTopIndex(index: Integer; aitemindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).SetTopRow(aitemindex);
end;
{ @end $679D48 }

{ @routine $679D9C DScriptGetGUIListBoxTopIndex }
function DScriptGetGUIListBoxTopIndex(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).FTopIndex
  else Result := 0;
end;
{ @end $679D9C }

{ @routine $679DF0 DScriptSetGUIListBoxItemIndex }
procedure DScriptSetGUIListBoxItemIndex(index: Integer; aitemindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    with TXGuiListBox(Control) do
    begin
      SetSelected(aitemindex);
      if FComboBox <> nil then FComboBox.CloseUp;
      DoGuiHookEvent(TXGuiListBox(Control), geSelect);
    end;
end;
{ @end $679DF0 }

{ @routine $679E60 DScriptSetGUIListBoxItemIndexSilent }
procedure DScriptSetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  SavedOnChange: TNotifyEvent;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    with TXGuiListBox(Control) do
    begin
      SavedOnChange := FOnChange;
      FOnChange := nil;
      SetSelected(aitemindex);
      FOnChange := SavedOnChange;
    end;
end;
{ @end $679E60 }

{ @routine $679EF0 DScriptGetGUIListBoxItemIndex }
function DScriptGetGUIListBoxItemIndex(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).FItemIndex
  else Result := -1;
end;
{ @end $679EF0 }

{ @routine $679F44 DScriptGetGUIListBoxItemIndexOfValue }
function DScriptGetGUIListBoxItemIndexOfValue(index: Integer; const avalue: AnsiString): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).IndexOfValueA(avalue)
  else Result := -1;
end;
{ @end $679F44 }

{ @routine $679F9C DScriptGetGUIListBoxItemIndexOfWideValue }
function DScriptGetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  arg := ClampValue(arg, 0, 255);
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).IndexOfValueW(gWideStrings[arg])
  else
    Result := -1;
end;
{ @end $679F9C }

{ @routine $67A010 DScriptGetGUIListBoxItemIndexOfTag }
function DScriptGetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).IndexOfTag(atag)
  else Result := -1;
end;
{ @end $67A010 }

{ @routine $67A068 DScriptSetGUIComboBoxDropDown }
procedure DScriptSetGUIComboBoxDropDown(index: Integer; adropdown: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then
    if (Control is TXGuiComboBox) then
      if adropdown then
        TXGuiComboBox(Control).DropDown
      else
        TXGuiComboBox(Control).CloseUp;
end;
{ @end $67A068 }

{ @routine $67A0AC DScriptGetGUIComboBoxDropDown }
function DScriptGetGUIComboBoxDropDown(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and ((Control is TXGuiComboBox)) then
    Result := TXGuiComboBox(Control).GetIsDropped
  else
    Result := False;
end;
{ @end $67A0AC }

{ @routine $67A0E4 DScriptSetGUIListBoxRowHeight }
procedure DScriptSetGUIListBoxRowHeight(index: Integer; arowheight: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).SetRowHeight(arowheight);
end;
{ @end $67A0E4 }

{ @routine $67A138 DScriptGetGUIListBoxRowHeight }
function DScriptGetGUIListBoxRowHeight(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).FRowHeight
  else Result := 1;
end;
{ @end $67A138 }

{ @routine $67A190 DScriptSetGUIListBoxVisibleRows }
procedure DScriptSetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).SetVisibleRows(avisiblerows);
end;
{ @end $67A190 }

{ @routine $67A1E4 DScriptGetGUIListBoxVisibleRows }
function DScriptGetGUIListBoxVisibleRows(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).FVisibleRows
  else Result := 1;
end;
{ @end $67A1E4 }

{ @routine $67A23C DScriptGetGUIComboBoxListBoxHandle }
function DScriptGetGUIComboBoxListBoxHandle(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := GuiObjToScriptHandle(Control)
  else
    Result := 0;
end;
{ @end $67A23C }

{ @routine $67A28C DScriptGetGUIListBoxComboBoxHandle }
function DScriptGetGUIListBoxComboBoxHandle(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiListBox) then
    Control := TXGuiListBox(Control).FComboBox;
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Result := GuiObjToScriptHandle(Control)
  else
    Result := 0;
end;
{ @end $67A28C }

{ @routine $67A2DC DScriptGetGUIListBoxScrollerHandle }
function DScriptGetGUIListBoxScrollerHandle(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := GuiObjToScriptHandle(TXGuiListBox(Control).FScrollBar)
  else Result := 0;
end;
{ @end $67A2DC }

{ @routine $67A330 DScriptSetGUIListBoxMouseTrack }
procedure DScriptSetGUIListBoxMouseTrack(index: Integer; atrack: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).FMouseTrack := TXMouseTrackStyle(atrack);
end;
{ @end $67A330 }

{ @routine $67A384 DScriptGetGUIComboBoxCurrent }
function DScriptGetGUIComboBoxCurrent: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(ActiveDropDownComboBox);
end;
{ @end $67A384 }

{ @routine $67A38C DScriptSetGUIListBoxItemsFromActiveParser }
procedure DScriptSetGUIListBoxItemsFromActiveParser(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  I: Integer;
  Item: TOSWParserStruct;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
  begin
    TXGuiListBox(Control).ClearItems;
    if DMScript.FActiveParser <> nil then
      for I := 0 to DMScript.FActiveParser.GetCount - 1 do
      begin
        Item := DMScript.FActiveParser.GetChildByIndex(I);
        TXGuiListBox(Control).AddItemA(Item.Value, Item.ReadAsInteger('tag', 0));
      end;
  end;
end;
{ @end $67A38C }

{ @routine $67A448 DScriptGetGUIListBoxItemsToActiveParser }
procedure DScriptGetGUIListBoxItemsToActiveParser(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  I: Integer;
  Item: TOSWParserStruct;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    if DMScript.FActiveParser <> nil then
    begin
      DMScript.FActiveParser.Clear;
      for I := 0 to TXGuiListBox(Control).GetItemsCount - 1 do
      begin
        Item := DMScript.FActiveParser.AddChild('*');
        Item.Value := TXGuiListBox(Control).GetItemAByIndex(I);
        Item.WriteAsInteger('tag', TXGuiListBox(Control).GetItemTagByIndex(I));
      end;
    end;
end;
{ @end $67A448 }

{ @routine $67A558 DScriptGetGUIListBoxTabsCount }
function DScriptGetGUIListBoxTabsCount(index: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Result := TXGuiListBox(Control).GetCount
  else Result := 0;
end;
{ @end $67A558 }

{ @routine $67A5AC DScriptGetGUIListBoxTabProperty }
procedure DScriptGetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Single; var width: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
  Tab: TXGuiListTab;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    Tab := TXGuiListBox(Control).GetTabsByIndex(atabindex)
  else Tab := nil;
  if Tab = nil then
  begin
    cr := 1;
    cb := 1;
    cg := 1;
    ca := 1;
    width := 0;
  end
  else
  begin
    cr := Tab.FColor[0];
    cg := Tab.FColor[1];
    cb := Tab.FColor[2];
    ca := Tab.FColor[3];
    width := Tab.FWidth;
  end;
end;
{ @end $67A5AC }

{ @routine $67A65C DScriptAddGUIListBoxTabProperty }
procedure DScriptAddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Single; width: Integer; const atabstyle: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
  TabStyle: TXGuiListBoxTabStyle;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  TabStyle := TXGuiListBoxTabStyle(GetEnumByName(cTXGUIListBoxTabStyle, atabstyle, 0));
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).AddTab(VectorMake(cr, cb, cg, ca), width, TabStyle);
end;
{ @end $67A65C }

{ @routine $67A6E4 DScriptDeleteGUIListBoxTab }
procedure DScriptDeleteGUIListBoxTab(index: Integer; atabindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TXGuiComboBox) then
    Control := TXGuiComboBox(Control).FListBox;
  if (Control <> nil) and (Control is TXGuiListBox) then
    TXGuiListBox(Control).DeleteTab(atabindex);
end;
{ @end $67A6E4 }

{ @routine $67A738 DScriptGetGUIPageControlAddNewPage }
function DScriptGetGUIPageControlAddNewPage(aindex: Integer; const sname: AnsiString; atag: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
  Page: TXGuiPageControlItem;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGuiPageControl) then
  begin
    Page := TXGuiPageControl(Control).AddPage(sname);
    if Page <> nil then Page.Tag := atag;
    Result := GuiObjToScriptHandle(Page);
  end
  else Result := 0;
end;
{ @end $67A738 }

{ @routine $67A780 DScriptGUIPageControlRemovePage }
procedure DScriptGUIPageControlRemovePage(aindex: Integer; const sname: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGuiPageControl) then
    TXGuiPageControl(Control).RemovePage(sname);
end;
{ @end $67A780 }

{ @routine $67A7B8 DScriptGetGUIPageControlActivePage }
function DScriptGetGUIPageControlActivePage(aindex: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and ((Control is TXGuiPageControl)) then
    Result := GuiObjToScriptHandle(TXGuiPageControl(Control).GetActivePage)
  else
    Result := 0;
end;
{ @end $67A7B8 }

{ @routine $67A7F0 DScriptSetGUIPageControlActivePageByName }
procedure DScriptSetGUIPageControlActivePageByName(aindex: Integer; const spagename: AnsiString); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGuiPageControl) then
    TXGuiPageControl(Control).SetActivePageName(spagename);
end;
{ @end $67A7F0 }

{ @routine $67A828 DScriptSetGUIPageControlActivePage }
procedure DScriptSetGUIPageControlActivePage(aindex: Integer; apageindex: Integer); stdcall;
var
  Control, Page: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  Page := DMScript.GetElementByHandle(apageindex);
  if (Control <> nil) and (Control is TXGuiPageControl) and
     ((Page = nil) or (Page is TXGuiPageControlItem)) then
    TXGuiPageControl(Control).SetActivePage(TXGuiPageControlItem(Page));
end;
{ @end $67A828 }

{ @routine $67A884 DScriptSetGUIGroupHUDReset }
procedure DScriptSetGUIGroupHUDReset(aindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).ResetProperties
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).ResetProperties;
end;
{ @end $67A884 }

{ @routine $67A8D8 DScriptSetGUIGroupHUDAutoDestroy }
procedure DScriptSetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDAutoDestroy := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDAutoDestroy := avalue;
end;
{ @end $67A8D8 }

{ @routine $67A930 DScriptSetGUIGroupHUDMinDistance }
procedure DScriptSetGUIGroupHUDMinDistance(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMinDistance := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMinDistance := avalue;
end;
{ @end $67A930 }

{ @routine $67A988 DScriptSetGUIGroupHUDMidDistance }
procedure DScriptSetGUIGroupHUDMidDistance(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMidDistance := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMidDistance := avalue;
end;
{ @end $67A988 }

{ @routine $67A9E0 DScriptSetGUIGroupHUDMaxDistance }
procedure DScriptSetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMaxDistance := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMaxDistance := avalue;
end;
{ @end $67A9E0 }

{ @routine $67AA38 DScriptSetGUIGroupHUDMaxScaleDistance }
procedure DScriptSetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMaxScaleDistance := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMaxScaleDistance := avalue;
end;
{ @end $67AA38 }

{ @routine $67AA90 DScriptSetGUIGroupHUDMinScaleDistance }
procedure DScriptSetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMinScaleDistance := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMinScaleDistance := avalue;
end;
{ @end $67AA90 }

{ @routine $67AAE8 DScriptSetGUIGroupHUDMinScale }
procedure DScriptSetGUIGroupHUDMinScale(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMinScale := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMinScale := avalue;
end;
{ @end $67AAE8 }

{ @routine $67AB40 DScriptSetGUIGroupHUDMaxScale }
procedure DScriptSetGUIGroupHUDMaxScale(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDMaxScale := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDMaxScale := avalue;
end;
{ @end $67AB40 }

{ @routine $67AB98 DScriptSetGUIGroupHUDAlwaysShow }
procedure DScriptSetGUIGroupHUDAlwaysShow(aindex: Integer; avalue: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDAlwaysShow := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDAlwaysShow := avalue;
end;
{ @end $67AB98 }

{ @routine $67ABF0 DScriptSetGUIGroupHUDTerrainOffset }
procedure DScriptSetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).FGroupHUDTerrainOffset := avalue
  else if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDTerrainOffset := avalue;
end;
{ @end $67ABF0 }

{ @routine $67AC48 DScriptGetGUIGroupHUDCollectionItemByGroup }
function DScriptGetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and ((Control is TXGroupHUDCollection)) then
    Result := GuiObjToScriptHandle(TXGroupHUDCollection(Control).GetGroupHUDItemByHandle(DMScript.GetGroupByHandle(agroup)))
  else
    Result := 0;
end;
{ @end $67AC48 }

{ @routine $67AC90 DScriptGUIGroupHUDCollectionAddGroup }
function DScriptGUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and ((Control is TXGroupHUDCollection)) then
    Result := GuiObjToScriptHandle(TXGroupHUDCollection(Control).AddGroup(DMScript.GetGroupByHandle(agroup)))
  else
    Result := 0;
end;
{ @end $67AC90 }

{ @routine $67ACD8 DScriptGUIGroupHUDCollectionDeleteGroup }
procedure DScriptGUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then
    if (Control is TXGroupHUDCollection) then
      TXGroupHUDCollection(Control).DeleteGroup(DMScript.GetGroupByHandle(agroup));
end;
{ @end $67ACD8 }

{ @routine $67AD1C DScriptGUIGroupHUDCollectionDeletePlayer }
procedure DScriptGUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if Control <> nil then
    if (Control is TXGroupHUDCollection) then
      TXGroupHUDCollection(Control).DeletePlayer(DMScript.GetPlayerByHandle(aplayer));
end;
{ @end $67AD1C }

{ @routine $67AD60 DScriptGUIGroupHUDCollectionClear }
procedure DScriptGUIGroupHUDCollectionClear(aindex: Integer); stdcall;
var
  Control: TOSWBaseSceneObject;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    Control.DeleteChildren;
end;
{ @end $67AD60 }

{ @routine $67AD94 DScriptGetGUIGroupHUDCollectionItemByGameObject }
function DScriptGetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and ((Control is TXGroupHUDCollection)) then
    Result := GuiObjToScriptHandle(TXGroupHUDCollection(Control).GetGameObjectHUDItemByHandle(DMScript.GetGameObjectByHandle(agameobject)))
  else
    Result := 0;
end;
{ @end $67AD94 }

{ @routine $67ADD0 DScriptGUIGroupHUDCollectionAddGameObject }
function DScriptGUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer): Integer; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Result := 0;
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    Result := GuiObjToScriptHandle(TXGroupHUDCollection(Control).AddGameObject(DMScript.GetGameObjectByHandle(agameobject)));
end;
{ @end $67ADD0 }

{ @routine $67AE10 DScriptGUIGroupHUDCollectionDeleteGameObject }
procedure DScriptGUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).DeleteGameObject(DMScript.GetGameObjectByHandle(agameobject));
end;
{ @end $67AE10 }

{ @routine $67AE48 DScriptSetGUIGroupHUDEnabled }
procedure DScriptSetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDItem) then
    TXGroupHUDItem(Control).FGroupHUDEnabled := avalue;
end;
{ @end $67AE48 }

{ @routine $67AE80 DScriptGUIGroupHUDRestrictLinesClear }
procedure DScriptGUIGroupHUDRestrictLinesClear(aindex: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).RestrictLinesClear;
end;
{ @end $67AE80 }

{ @routine $67AEB4 DScriptSetGUIGroupHUDRestrictLinesAddBottom }
procedure DScriptSetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).RestrictLinesAddBottom(x1, x2, y);
end;
{ @end $67AEB4 }

{ @routine $67AEF4 DScriptSetGUIGroupHUDRestrictLinesAddTop }
procedure DScriptSetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).RestrictLinesAddTop(x1, x2, y);
end;
{ @end $67AEF4 }

{ @routine $67AF34 DScriptSetGUIGroupHUDRestrictLinesAddLeft }
procedure DScriptSetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).RestrictLinesAddLeft(y1, y2, x);
end;
{ @end $67AF34 }

{ @routine $67AF74 DScriptSetGUIGroupHUDRestrictLinesAddRight }
procedure DScriptSetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(aindex);
  if (Control <> nil) and (Control is TXGroupHUDCollection) then
    TXGroupHUDCollection(Control).RestrictLinesAddRight(y1, y2, x);
end;
{ @end $67AF74 }

{ @routine $67AFB4 DScriptGetGUIDeltaTime }
function DScriptGetGUIDeltaTime: Single; stdcall;
begin
  Result := DMScript.FProject.FDeltaTime;
end;
{ @end $67AFB4 }

{ @routine $67AFCC DScriptCreateSnapShot }
procedure DScriptCreateSnapShot(ashowgui: Boolean); stdcall;
var
  Bitmap: Graphics.TBitmap;
  OutputFileName, BaseFileName: AnsiString;
  Suffix: Char;
  Visible: Boolean;
begin
  Visible := DMScript.FProject.GetGuiBaseControl.FVisible;
  Bitmap := nil;
  try
    DMScript.FProject.GetGuiBaseControl.SetVisible(ashowgui);
    DMScript.FProject.FViewer.GetBuffer.Render(nil);
    Bitmap := DMScript.FProject.FViewer.GetBuffer.CreateSnapshotBitmap;
    if DMScript.FProject.FUseLocalDataDirectory then
      BaseFileName := '.\screenshots\' + FormatDateTime('dd.mm.yy', Now) + PathDelim
    else
      BaseFileName := OSWGetAppSaveDirectoryPath + 'screenshots' + PathDelim + FormatDateTime('dd.mm.yy', Now) + PathDelim;
    BaseFileName := BaseFileName + 'shot ' + FormatDateTime('hh.nn.ss', Now);
    if FileStreamExists(BaseFileName + '.bmp') then
    begin
      for Suffix := 'a' to 'z' do
      begin
        OutputFileName := BaseFileName + ' ' + Suffix + '.bmp';
        if not FileStreamExists(OutputFileName) then Break;
      end;
    end
    else OutputFileName := BaseFileName + '.bmp';
    CreateDirectories(ExtractFilePath(OutputFileName));
    Bitmap.SaveToFile({$IFDEF FPC}{$IFNDEF LINUX}OSWPathToSystemEncoding{$ENDIF}{$ENDIF}(OutputFileName));
    LastSnapshotFileName := OutputFileName;
  finally
    DMScript.FProject.GetGuiBaseControl.SetVisible(Visible);
    Bitmap.Free;
  end;
end;
{ @end $67AFCC }

{ @routine $67B298 DScriptCreateSnapShotExt }
procedure DScriptCreateSnapShotExt(const showgui: Boolean; const filename: AnsiString; const w, h: Integer); stdcall;
var
  Bitmap: Graphics.TBitmap;
  OutputFileName, BaseFileName: AnsiString;
  Suffix: Char;
  Visible: Boolean;
begin
  Visible := DMScript.FProject.GetGuiBaseControl.FVisible;
  Bitmap := nil;
  try
    DMScript.FProject.GetGuiBaseControl.SetVisible(showgui);
    DMScript.FProject.FViewer.GetBuffer.Render(nil);
    Bitmap := DMScript.FProject.FViewer.GetBuffer.CreateSnapshotBitmap;
    if filename = '' then
    begin
      if DMScript.FProject.FUseLocalDataDirectory then
        BaseFileName := '.\screenshots\' + FormatDateTime('dd.mm.yy', Now) + PathDelim
      else
        BaseFileName := OSWGetAppSaveDirectoryPath + 'screenshots' + PathDelim + FormatDateTime('dd.mm.yy', Now) + PathDelim;
      BaseFileName := BaseFileName + 'shot ' + FormatDateTime('hh.nn.ss', Now);
      if FileStreamExists(BaseFileName + '.bmp') then
      begin
        for Suffix := 'a' to 'z' do
        begin
          OutputFileName := BaseFileName + ' ' + Suffix + '.bmp';
          if not FileStreamExists(OutputFileName) then Break;
        end;
      end
      else OutputFileName := BaseFileName + '.bmp';
    end
    else OutputFileName := filename;
    if (w > 0) and (h > 0) then
    begin
      Bitmap.Width := w;
      Bitmap.Height := h;
    end;
    CreateDirectories(ExtractFilePath(OutputFileName));
    Bitmap.SaveToFile({$IFDEF FPC}{$IFNDEF LINUX}OSWPathToSystemEncoding{$ENDIF}{$ENDIF}(OutputFileName));
    LastSnapshotFileName := OutputFileName;
  finally
    DMScript.FProject.GetGuiBaseControl.SetVisible(Visible);
    Bitmap.Free;
  end;
end;
{ @end $67B298 }

{ @routine $67B5A0 DScriptGetLastCreateSnapShotFileName }
function DScriptGetLastCreateSnapShotFileName: AnsiString; stdcall;
begin
  Result := LastSnapshotFileName;
end;
{ @end $67B5A0 }

{ @routine $67B5B8 DScriptLoadMapSnapShotToMaterial }
function DScriptLoadMapSnapShotToMaterial(const smapfile: AnsiString; const smaterial: AnsiString): Boolean; stdcall;
var
  Bitmap: Graphics.TBitmap;
  Stream: TStream;
begin
  Result := False;
  Stream := nil;
  Bitmap := nil;
  try
    if FileStreamExists(smapfile) then
    begin
      Stream := CreateFileStream(smapfile, fmOpenRead or fmShareDenyNone, False);
      Bitmap := Graphics.TBitmap.Create;
      if DMScript.FProject.LoadSnapshotFromStreamGameMap(Stream, Bitmap) then
        Result := DMScript.FProject.GetGuiBaseControl.LoadBitmapToMaterial(smaterial, Bitmap);
    end;
  finally
    Stream.Free;
    Bitmap.Free;
  end;
end;
{ @end $67B5B8 }

{ @routine $67B66C DScriptLoadImageToMaterial }
function DScriptLoadImageToMaterial(const simagefile: AnsiString; const smaterial: AnsiString): Boolean; stdcall;
var
  Picture: TPicture;
begin
  Result := False;
  Picture := nil;
  try
    Picture := TPicture.Create;
    if TOSWGraphicFormats.LoadPictureFromFileStream(simagefile, Picture, nil) then
      Result := DMScript.FProject.GetGuiBaseControl.LoadBitmapToMaterial(smaterial, Picture.Graphic);
  finally
    Picture.Free;
  end;
end;
{ @end $67B66C }

{ @routine $67B6F4 DScriptSetMinimapTextureToMaterial }
function DScriptSetMinimapTextureToMaterial(const material: AnsiString): Boolean; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.SetMiniMapTextureToMaterial(material);
end;
{ @end $67B6F4 }

{ @routine $67B714 DScriptSetGUIPlayerByHandle }
procedure DScriptSetGUIPlayerByHandle(plhandle: Integer); stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  DMScript.FProject.FGameManager.Player := DMScript.GetPlayerByHandle(plhandle);
  {$ELSE}
  DMScript.FProject.FGameManager.Player := TXPlayer(PtrInt(plhandle));
  {$ENDIF}{$ELSE}
  DMScript.FProject.FGameManager.Player := TXPlayer(PtrInt(plhandle));
  {$ENDIF}
end;
{ @end $67B714 }

{ @routine $67B730 DScriptNeedRestartGUI }
procedure DScriptNeedRestartGUI; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.Restart;
end;
{ @end $67B730 }

{ @routine $67B744 DScriptSetStateOnCameraRotate }
procedure DScriptSetStateOnCameraRotate(const state: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnCameraRotate := state;
end;
{ @end $67B744 }

{ @routine $67B768 DScriptSetStateOnCameraDistance }
procedure DScriptSetStateOnCameraDistance(const state: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnCameraDistance := state;
end;
{ @end $67B768 }

{ @routine $67B78C DScriptGUIAddPlayerDataViewerZone }
procedure DScriptGUIAddPlayerDataViewerZone(cplhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(cplhandle);
  if Player <> nil then DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.Add(Player);
end;
{ @end $67B78C }

{ @routine $67B7C8 DScriptGUIAddPlayerWithColorDataViewerZone }
procedure DScriptGUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single); stdcall;
var
  Zone: TXPlayerZoneItem;
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(cplhandle);
  if Player <> nil then
  begin
    Zone := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.Add(Player);
    Zone.FOuterColor := VectorMake(cinr, cing, cinb, cina);
    Zone.FInnerColor := VectorMake(coutr, coutg, coutb, couta);
  end;
end;
{ @end $67B7C8 }

{ @routine $67B84C DScriptGUIDeletePlayerDataViewerZone }
procedure DScriptGUIDeletePlayerDataViewerZone(cplhandle: Integer); stdcall;
var
  Player: TXPlayer;
  PlayerZoneItem: TXPlayerZoneItem;
begin
  Player := DMScript.GetPlayerByHandle(cplhandle);
  if Player <> nil then
  begin
    PlayerZoneItem := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByPlayer(Player);
    if PlayerZoneItem <> nil then
      DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByPlayer(Player).Free;
  end;
end;
{ @end $67B84C }

{ @routine $67B8B4 DScriptGUIGetPlayerDataViewerZoneExist }
function DScriptGUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(cplhandle);
  if Player <> nil then
    Result := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByPlayer(Player) <> nil
  else
    Result := False;
end;
{ @end $67B8B4 }

{ @routine $67B8FC DScriptGUIClearPlayerDataViewerZones }
procedure DScriptGUIClearPlayerDataViewerZones; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.Clear;
end;
{ @end $67B8FC }

{ @routine $67B91C DScriptGUIBuildRestrictPlayerDataViewerZones }
procedure DScriptGUIBuildRestrictPlayerDataViewerZones; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.BuildRestrictPointList;
end;
{ @end $67B91C }

{ @routine $67B93C DScriptGUIAddDataViewerZone }
function DScriptGUIAddDataViewerZone: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.AddZone.Index;
end;
{ @end $67B93C }

{ @routine $67B960 DScriptGUIAddDataViewerZoneColor }
function DScriptGUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single): Integer; stdcall;
var
  Zone: TXPlayerZoneItem;
begin
  Zone := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.AddZone;
    Zone.FOuterColor := VectorMake(cinr, cing, cinb, cina);
    Zone.FInnerColor := VectorMake(coutr, coutg, coutb, couta);
  Result := Zone.Index;
end;
{ @end $67B960 }

{ @routine $67B9D8 DScriptGUISetDataViewerZoneColor }
procedure DScriptGUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single); stdcall;
var
  Zone: TXPlayerZoneItem;
begin
  Zone := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByIndex(cindex);
  if Zone <> nil then
  begin
    Zone.FOuterColor := VectorMake(cinr, cing, cinb, cina);
    Zone.FInnerColor := VectorMake(coutr, coutg, coutb, couta);
  end;
end;
{ @end $67B9D8 }

{ @routine $67BA50 DScriptGUIAddDataViewerZoneColorExt }
function DScriptGUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single): Integer; stdcall;
var
  Zone: TXPlayerZoneItem;
begin
  Zone := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.AddZone;
    Zone.FWidthScale := csizescale;
    Zone.FOuterColor := VectorMake(cinr, cing, cinb, cina);
    Zone.FInnerColor := VectorMake(coutr, coutg, coutb, couta);
  Result := Zone.Index;
end;
{ @end $67BA50 }

{ @routine $67BACC DScriptGUISetDataViewerZoneColorExt }
procedure DScriptGUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Single); stdcall;
var
  Zone: TXPlayerZoneItem;
begin
  Zone := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByIndex(cindex);
  if Zone <> nil then
  begin
    Zone.FWidthScale := csizescale;
    Zone.FOuterColor := VectorMake(cinr, cing, cinb, cina);
    Zone.FInnerColor := VectorMake(coutr, coutg, coutb, couta);
  end;
end;
{ @end $67BACC }

{ @routine $67BB48 DScriptGUIDeleteDataViewerZone }
procedure DScriptGUIDeleteDataViewerZone(cindex: Integer); stdcall;
var
  PlayerZoneItem: TXPlayerZoneItem;
begin
  PlayerZoneItem := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByIndex(cindex);
  if PlayerZoneItem <> nil then
    PlayerZoneItem.Free;
end;
{ @end $67BB48 }

{ @routine $67BB7C DScriptGUIGetDataViewerZoneCount }
function DScriptGUIGetDataViewerZoneCount: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.Count;
end;
{ @end $67BB7C }

{ @routine $67BB9C DScriptGUIClearDataViewerZones }
procedure DScriptGUIClearDataViewerZones; stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.Clear;
end;
{ @end $67BB9C }

{ @routine $67BBBC DScriptGUIDataViewerZonePointListClear }
procedure DScriptGUIDataViewerZonePointListClear(cindex: Integer); stdcall;
var
  PlayerZoneItem: TXPlayerZoneItem;
begin
  PlayerZoneItem := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByIndex(cindex);
  if PlayerZoneItem <> nil then
    PlayerZoneItem.FVertices.Clear;
end;
{ @end $67BBBC }

{ @routine $67BBF0 DScriptGUIDataViewerZonePointListAdd }
procedure DScriptGUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Single); stdcall;
var
  Zone: TXPlayerZoneItem;
begin
  Zone := DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.GetZoneByIndex(cindex);
  if Zone <> nil then Zone.FVertices.Add(x, y, z);
end;
{ @end $67BBF0 }

{ @routine $67BC30 DScriptGUISetupDataViewerZone }
procedure DScriptGUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.FBorderRayCastEnabled := raycastenabled;
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.FBorderWidth := size;
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.FBorderOffset := offset;
  DMScript.FProject.RenderTree.FGroupDataViewer.FPlayerZones.FSampleStep := step;
end;
{ @end $67BC30 }

{ @routine $67BCB4 DScriptGetGUIEventStateOnCreateGUI }
function DScriptGetGUIEventStateOnCreateGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnCreateGUI;
end;
{ @end $67BCB4 }

{ @routine $67BCD8 DScriptGetGUIEventStateOnDestroyGUI }
function DScriptGetGUIEventStateOnDestroyGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnDestroyGUI;
end;
{ @end $67BCD8 }

{ @routine $67BCFC DScriptGetGUIEventStateOnUpdateGUI }
function DScriptGetGUIEventStateOnUpdateGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnUpdateGUI;
end;
{ @end $67BCFC }

{ @routine $67BD20 DScriptGetGUIEventStateOnPressGUI }
function DScriptGetGUIEventStateOnPressGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnPressGUI;
end;
{ @end $67BD20 }

{ @routine $67BD44 DScriptGetGUIEventStateOnUnPressGUI }
function DScriptGetGUIEventStateOnUnPressGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnUnPressGUI;
end;
{ @end $67BD44 }

{ @routine $67BD68 DScriptGetGUIEventStateOnClickGUI }
function DScriptGetGUIEventStateOnClickGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnClickGUI;
end;
{ @end $67BD68 }

{ @routine $67BD8C DScriptGetGUIEventStateOnMouseEnterGUI }
function DScriptGetGUIEventStateOnMouseEnterGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnMouseEnterGUI;
end;
{ @end $67BD8C }

{ @routine $67BDB0 DScriptGetGUIEventStateOnMouseLeaveGUI }
function DScriptGetGUIEventStateOnMouseLeaveGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnMouseLeaveGUI;
end;
{ @end $67BDB0 }

{ @routine $67BDD4 DScriptGetGUIEventStateOnMouseMove }
function DScriptGetGUIEventStateOnMouseMove: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnMouseMove;
end;
{ @end $67BDD4 }

{ @routine $67BDF8 DScriptGetGUIEventStateOnMouseDown }
function DScriptGetGUIEventStateOnMouseDown: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnMouseDown;
end;
{ @end $67BDF8 }

{ @routine $67BE1C DScriptGetGUIEventStateOnMouseUp }
function DScriptGetGUIEventStateOnMouseUp: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnMouseUp;
end;
{ @end $67BE1C }

{ @routine $67BE40 DScriptGetGUIEventStateOnHintGUI }
function DScriptGetGUIEventStateOnHintGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnHintGUI;
end;
{ @end $67BE40 }

{ @routine $67BE64 DScriptGetGUIEventStateOnProcessSelection }
function DScriptGetGUIEventStateOnProcessSelection: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnProcessSelection;
end;
{ @end $67BE64 }

{ @routine $67BE88 DScriptGetGUIEventStateOnBeginSelection }
function DScriptGetGUIEventStateOnBeginSelection: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnBeginSelection;
end;
{ @end $67BE88 }

{ @routine $67BEAC DScriptGetGUIEventStateOnEndSelection }
function DScriptGetGUIEventStateOnEndSelection: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnEndSelection;
end;
{ @end $67BEAC }

{ @routine $67BED0 DScriptGetGUIEventStateOnCameraRotate }
function DScriptGetGUIEventStateOnCameraRotate: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnCameraRotate;
end;
{ @end $67BED0 }

{ @routine $67BEF4 DScriptGetGUIEventStateOnCameraDistance }
function DScriptGetGUIEventStateOnCameraDistance: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnCameraDistance;
end;
{ @end $67BEF4 }

{ @routine $67BF18 DScriptGetGUIEventStateOnCmdExecute }
function DScriptGetGUIEventStateOnCmdExecute: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnCmdExecute;
end;
{ @end $67BF18 }

{ @routine $67BF3C DScriptGetGUIEventStateOnBeforeCmdExecute }
function DScriptGetGUIEventStateOnBeforeCmdExecute: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnBeforeCmdExecute;
end;
{ @end $67BF3C }

{ @routine $67BF60 DScriptGetGUIEventStateOnProgressGUI }
function DScriptGetGUIEventStateOnProgressGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnProgressGUI;
end;
{ @end $67BF60 }

{ @routine $67BF84 DScriptGetGUIEventStateOnPressMiniMap }
function DScriptGetGUIEventStateOnPressMiniMap: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnPressMiniMap;
end;
{ @end $67BF84 }

{ @routine $67BFA8 DScriptGetGUIEventStateOnResizeGUI }
function DScriptGetGUIEventStateOnResizeGUI: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnResizeGUI;
end;
{ @end $67BFA8 }

{ @routine $67BFCC DScriptGetGUIEventStateOnKeyDown }
function DScriptGetGUIEventStateOnKeyDown: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnKeyDown;
end;
{ @end $67BFCC }

{ @routine $67BFF0 DScriptGetGUIEventStateOnChange }
function DScriptGetGUIEventStateOnChange: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnChange;
end;
{ @end $67BFF0 }

{ @routine $67C014 DScriptGetGUIEventStateOnLanChange }
function DScriptGetGUIEventStateOnLanChange: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnLanChange;
end;
{ @end $67C014 }

{ @routine $67C038 DScriptGetGUIEventStateOnGUIHookEvent }
function DScriptGetGUIEventStateOnGUIHookEvent: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnGUIHookEvent;
end;
{ @end $67C038 }

{ @routine $67C05C DScriptGetGUIEventStateOnBeforeLoadMap }
function DScriptGetGUIEventStateOnBeforeLoadMap: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnBeforeLoadMap;
end;
{ @end $67C05C }

{ @routine $67C080 DScriptGetGUIEventStateOnAfterLoadMap }
function DScriptGetGUIEventStateOnAfterLoadMap: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnAfterLoadMap;
end;
{ @end $67C080 }

{ @routine $67C0A4 DScriptGetGUIEventStateOnAfterFullLoadMap }
function DScriptGetGUIEventStateOnAfterFullLoadMap: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnAfterFullLoadMap;
end;
{ @end $67C0A4 }

{ @routine $67C0C8 DScriptGetGUIEventStateOnBeforeSaveMap }
function DScriptGetGUIEventStateOnBeforeSaveMap: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnBeforeSaveMap;
end;
{ @end $67C0C8 }

{ @routine $67C0EC DScriptGetGUIEventStateOnAfterSaveMap }
function DScriptGetGUIEventStateOnAfterSaveMap: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnAfterSaveMap;
end;
{ @end $67C0EC }

{ @routine $67C110 DScriptSetGUIEventStateOnCreateGUI }
procedure DScriptSetGUIEventStateOnCreateGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnCreateGUI := aname;
end;
{ @end $67C110 }

{ @routine $67C134 DScriptSetGUIEventStateOnDestroyGUI }
procedure DScriptSetGUIEventStateOnDestroyGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnDestroyGUI := aname;
end;
{ @end $67C134 }

{ @routine $67C158 DScriptSetGUIEventStateOnUpdateGUI }
procedure DScriptSetGUIEventStateOnUpdateGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnUpdateGUI := aname;
end;
{ @end $67C158 }

{ @routine $67C17C DScriptSetGUIEventStateOnPressGUI }
procedure DScriptSetGUIEventStateOnPressGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnPressGUI := aname;
end;
{ @end $67C17C }

{ @routine $67C1A0 DScriptSetGUIEventStateOnUnPressGUI }
procedure DScriptSetGUIEventStateOnUnPressGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnUnPressGUI := aname;
end;
{ @end $67C1A0 }

{ @routine $67C1C4 DScriptSetGUIEventStateOnClickGUI }
procedure DScriptSetGUIEventStateOnClickGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnClickGUI := aname;
end;
{ @end $67C1C4 }

{ @routine $67C1E8 DScriptSetGUIEventStateOnMouseEnterGUI }
procedure DScriptSetGUIEventStateOnMouseEnterGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnMouseEnterGUI := aname;
end;
{ @end $67C1E8 }

{ @routine $67C20C DScriptSetGUIEventStateOnMouseLeaveGUI }
procedure DScriptSetGUIEventStateOnMouseLeaveGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnMouseLeaveGUI := aname;
end;
{ @end $67C20C }

{ @routine $67C230 DScriptSetGUIEventStateOnMouseMove }
procedure DScriptSetGUIEventStateOnMouseMove(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnMouseMove := aname;
end;
{ @end $67C230 }

{ @routine $67C254 DScriptSetGUIEventStateOnMouseDown }
procedure DScriptSetGUIEventStateOnMouseDown(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnMouseDown := aname;
end;
{ @end $67C254 }

{ @routine $67C278 DScriptSetGUIEventStateOnMouseUp }
procedure DScriptSetGUIEventStateOnMouseUp(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnMouseDown := aname;
end;
{ @end $67C278 }

{ @routine $67C29C DScriptSetGUIEventStateOnHintGUI }
procedure DScriptSetGUIEventStateOnHintGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnHintGUI := aname;
end;
{ @end $67C29C }

{ @routine $67C2C0 DScriptSetGUIEventStateOnProcessSelection }
procedure DScriptSetGUIEventStateOnProcessSelection(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnProcessSelection := aname;
end;
{ @end $67C2C0 }

{ @routine $67C2E4 DScriptSetGUIEventStateOnBeginSelection }
procedure DScriptSetGUIEventStateOnBeginSelection(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnBeginSelection := aname;
end;
{ @end $67C2E4 }

{ @routine $67C308 DScriptSetGUIEventStateOnEndSelection }
procedure DScriptSetGUIEventStateOnEndSelection(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnEndSelection := aname;
end;
{ @end $67C308 }

{ @routine $67C32C DScriptSetGUIEventStateOnCameraRotate }
procedure DScriptSetGUIEventStateOnCameraRotate(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnCameraRotate := aname;
end;
{ @end $67C32C }

{ @routine $67C350 DScriptSetGUIEventStateOnCameraDistance }
procedure DScriptSetGUIEventStateOnCameraDistance(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnCameraDistance := aname;
end;
{ @end $67C350 }

{ @routine $67C374 DScriptSetGUIEventStateOnCmdExecute }
procedure DScriptSetGUIEventStateOnCmdExecute(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnCmdExecute := aname;
end;
{ @end $67C374 }

{ @routine $67C398 DScriptSetGUIEventStateOnBeforeCmdExecute }
procedure DScriptSetGUIEventStateOnBeforeCmdExecute(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnBeforeCmdExecute := aname;
end;
{ @end $67C398 }

{ @routine $67C3BC DScriptSetGUIEventStateOnProgressGUI }
procedure DScriptSetGUIEventStateOnProgressGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnProgressGUI := aname;
end;
{ @end $67C3BC }

{ @routine $67C3E0 DScriptSetGUIEventStateOnPressMiniMap }
procedure DScriptSetGUIEventStateOnPressMiniMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnPressMiniMap := aname;
end;
{ @end $67C3E0 }

{ @routine $67C404 DScriptSetGUIEventStateOnResizeGUI }
procedure DScriptSetGUIEventStateOnResizeGUI(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnResizeGUI := aname;
end;
{ @end $67C404 }

{ @routine $67C428 DScriptSetGUIEventStateOnKeyDown }
procedure DScriptSetGUIEventStateOnKeyDown(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnKeyDown := aname;
end;
{ @end $67C428 }

{ @routine $67C44C DScriptSetGUIEventStateOnChange }
procedure DScriptSetGUIEventStateOnChange(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnChange := aname;
end;
{ @end $67C44C }

{ @routine $67C470 DScriptSetGUIEventStateOnLanChange }
procedure DScriptSetGUIEventStateOnLanChange(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnLanChange := aname;
end;
{ @end $67C470 }

{ @routine $67C494 DScriptSetGUIEventStateOnGUIHookEvent }
procedure DScriptSetGUIEventStateOnGUIHookEvent(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnGUIHookEvent := aname;
end;
{ @end $67C494 }

{ @routine $67C4B8 DScriptSetGUIEventStateOnBeforeLoadMap }
procedure DScriptSetGUIEventStateOnBeforeLoadMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnBeforeLoadMap := aname;
end;
{ @end $67C4B8 }

{ @routine $67C4DC DScriptSetGUIEventStateOnAfterLoadMap }
procedure DScriptSetGUIEventStateOnAfterLoadMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnAfterLoadMap := aname;
end;
{ @end $67C4DC }

{ @routine $67C500 DScriptSetGUIEventStateOnAfterFullLoadMap }
procedure DScriptSetGUIEventStateOnAfterFullLoadMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnAfterFullLoadMap := aname;
end;
{ @end $67C500 }

{ @routine $67C524 DScriptSetGUIEventStateOnBeforeSaveMap }
procedure DScriptSetGUIEventStateOnBeforeSaveMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnBeforeSaveMap := aname;
end;
{ @end $67C524 }

{ @routine $67C548 DScriptSetGUIEventStateOnAfterSaveMap }
procedure DScriptSetGUIEventStateOnAfterSaveMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnAfterSaveMap := aname;
end;
{ @end $67C548 }

{ @routine $67C56C DScriptGUIPrepareLoad }
procedure DScriptGUIPrepareLoad; stdcall;
begin
  if CurrentOSWContext <> nil then
    DMScript.FProject.GetGuiBaseControl.PrepareLoad;
end;
{ @end $67C56C }

{ @routine $67C58C DScriptGetGUICursorIndexByName }
function DScriptGetGUICursorIndexByName(const cursor: AnsiString): Integer; stdcall;
var
  CursorItem: TXCursorItem;
begin
  CursorItem := DMScript.FProject.Resources.FCursorsCollection.GetItemByName(cursor);
  if CursorItem <> nil then
    Result := CursorItem.FCursorIndex
  else
    Result := -1;
end;
{ @end $67C58C }

{ @routine $67C5B8 DScriptSetGUIKeyRepeatDelay }
procedure DScriptSetGUIKeyRepeatDelay(const val: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FKeyRepeatDelay := val;
end;
{ @end $67C5B8 }

{ @routine $67C5D8 DScriptGetGUIKeyRepeatDelay }
function DScriptGetGUIKeyRepeatDelay: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FKeyRepeatDelay;
end;
{ @end $67C5D8 }

{ @routine $67C5F4 DScriptSetGUIKeyDoubleDelay }
procedure DScriptSetGUIKeyDoubleDelay(const val: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FKeyDoubleDelay := val;
end;
{ @end $67C5F4 }

{ @routine $67C614 DScriptGetGUIKeyDoubleDelay }
function DScriptGetGUIKeyDoubleDelay: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FKeyDoubleDelay;
end;
{ @end $67C614 }

{ @routine $67C630 DScriptSetGUIHintWaitDelay }
procedure DScriptSetGUIHintWaitDelay(const val: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FHintWaitDelay := val;
end;
{ @end $67C630 }

{ @routine $67C650 DScriptGetGUIHintWaitDelay }
function DScriptGetGUIHintWaitDelay: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FHintWaitDelay;
end;
{ @end $67C650 }

{ @routine $67C66C DScriptGetGUIProgressInterval }
function DScriptGetGUIProgressInterval: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FProgressInterval;
end;
{ @end $67C66C }

{ @routine $67C680 DScriptSetGUIProgressInterval }
procedure DScriptSetGUIProgressInterval(const val: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FProgressInterval := val;
end;
{ @end $67C680 }

{ @routine $67C6A0 DScriptGUILoadTextures }
procedure DScriptGUILoadTextures; stdcall;
begin
  DMScript.FProject.Resources.FButtonCollection.MaterialLibraryInterface.LoadTex;
end;
{ @end $67C6A0 }

{ @routine $67C6B8 DScriptGUIUnloadTextures }
procedure DScriptGUIUnloadTextures; stdcall;
begin
  DMScript.FProject.Resources.FButtonCollection.MaterialLibraryInterface.UnloadTex;
end;
{ @end $67C6B8 }

{ @routine $67C6D0 DScriptGUIReloadTextures }
procedure DScriptGUIReloadTextures; stdcall;
begin
  DMScript.FProject.Resources.FButtonCollection.MaterialLibraryInterface.MaterialLibrary.ReloadTextures;
end;
{ @end $67C6D0 }

{ @routine $67C6EC DScriptGUIInvokeMouseMove }
procedure DScriptGUIInvokeMouseMove; stdcall;
begin
  DMScript.FProject.FInvokeMouseMove := True;
end;
{ @end $67C6EC }

{ @routine $67C6FC DScriptGUIMouseMove }
procedure DScriptGUIMouseMove(x, y: Integer); stdcall;
begin
  {$IFDEF LINUX}
  x := System.Round(65535 * Application.MainForm.ClientToScreen(Classes.Point(x, y)).X / Screen.Width);
  y := System.Round(65535 * Application.MainForm.ClientToScreen(Classes.Point(x, y)).Y / Screen.Height);
  MouseInput.Move([], x, y);
  {$ELSE}
  {$IFNDEF UTILITY}
  x := OSWGeometry.Round(65535 * Application.MainForm.ClientToScreen(Classes.Point(x, y)).X / Screen.Width);
  y := OSWGeometry.Round(65535 * Application.MainForm.ClientToScreen(Classes.Point(x, y)).Y / Screen.Height);
  {$ENDIF}
  mouse_event($8001, x, y, 0, 0);
  {$ENDIF}
end;
{ @end $67C6FC }

{ @routine $67C7D8 DScriptGetGUITextureWidth }
function DScriptGetGUITextureWidth(const libmaterialname: AnsiString): Integer; stdcall;
var
  Material: TOSWLibMaterial;
  Context: TOSWContext;
begin
  Material := DMScript.FProject.Resources.FButtonCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetLibMaterialByName(libmaterialname);
  if Material <> nil then
  begin
    if not Material.Material.GetTexture.IsHandleAllocated then
    begin
      if (CurrentOSWContext = nil) and (DMScript.FProject.GetScene.CurrentBuffer <> nil) then
        Context := DMScript.FProject.GetScene.CurrentBuffer.RenderingContext
      else Context := nil;
      if Context <> nil then Context.Activate;
      Material.Material.GetTexture.GetHandle;
      if Context <> nil then Context.Deactivate;
    end;
    Result := OSWGeometry.Round(Material.Material.GetTexture.FTextureWidth * Material.TextureScale.FCoords[0]);
  end
  else Result := 0;
end;
{ @end $67C7D8 }

{ @routine $67C894 DScriptGetGUITextureHeight }
function DScriptGetGUITextureHeight(const libmaterialname: AnsiString): Integer; stdcall;
var
  Material: TOSWLibMaterial;
  Context: TOSWContext;
begin
  Material := DMScript.FProject.Resources.FButtonCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetLibMaterialByName(libmaterialname);
  if Material <> nil then
  begin
    if not Material.Material.GetTexture.IsHandleAllocated then
    begin
      if (CurrentOSWContext = nil) and (DMScript.FProject.GetScene.CurrentBuffer <> nil) then
        Context := DMScript.FProject.GetScene.CurrentBuffer.RenderingContext
      else Context := nil;
      if Context <> nil then Context.Activate;
      Material.Material.GetTexture.GetHandle;
      if Context <> nil then Context.Deactivate;
    end;
    Result := OSWGeometry.Round(Material.Material.GetTexture.FTextureHeight * Material.TextureScale.FCoords[1]);
  end
  else Result := 0;
end;
{ @end $67C894 }

{ @routine $67C950 DScriptGUIDelayExecuteState }
procedure DScriptGUIDelayExecuteState(const state: AnsiString; const time: Single); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.AddDelayTimeExec(state, time, False);
end;
{ @end $67C950 }

{ @routine $67C974 DScriptGetGUIDelayExecuteState }
function DScriptGetGUIDelayExecuteState: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.NextStateDelayTimeExec;
end;
{ @end $67C974 }

{ @routine $67C990 DScriptGetGUIDelayExecuteTime }
function DScriptGetGUIDelayExecuteTime: Single; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.NextTimeDelayTimeExec;
end;
{ @end $67C990 }

{ @routine $67C9AC DScriptGUIAddDelayState }
procedure DScriptGUIAddDelayState(const state: AnsiString; unique, first: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.AddDelayState(state, unique, first);
end;
{ @end $67C9AC }

{ @routine $67C9D0 DScriptGUIRemoveDelayState }
procedure DScriptGUIRemoveDelayState(const state: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.RemoveDelayState(state);
end;
{ @end $67C9D0 }

{ @routine $67C9EC DScriptGUIClearDelayStates }
procedure DScriptGUIClearDelayStates; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.ClearDelayStates;
end;
{ @end $67C9EC }

{ @routine $67CA00 DScriptGUICountDelayStates }
function DScriptGUICountDelayStates: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.CountDelayStates;
end;
{ @end $67CA00 }

{ @routine $67CA14 DScriptGUIFindDelayState }
function DScriptGUIFindDelayState(const state: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FindDelayState(state);
end;
{ @end $67CA14 }

{ @routine $67CA30 DScriptGUIEvaluateDelayStates }
procedure DScriptGUIEvaluateDelayStates; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.EvaluateDelayStates;
end;
{ @end $67CA30 }

{ @routine $67CA44 DScriptGUIElementInternalMouseMove }
procedure DScriptGUIElementInternalMouseMove(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Control.MouseMove(DMScript.FProject, [], DMScript.FProject.GetGuiBaseControl.FMouseX, DMScript.FProject.GetGuiBaseControl.FMouseY);
end;
{ @end $67CA44 }

{ @routine $67CAA4 DScriptGUIInternalMouseEnter }
procedure DScriptGUIInternalMouseEnter(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Control.MouseEnter([], DMScript.FProject.GetGuiBaseControl.FMouseX, DMScript.FProject.GetGuiBaseControl.FMouseY);
end;
{ @end $67CAA4 }

{ @routine $67CAF8 DScriptGUITestElementUnderMouse }
function DScriptGUITestElementUnderMouse: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.TestElementUnderMouse);
end;
{ @end $67CAF8 }

{ @routine $67CB0C DScriptGUIUpdateElementUnderMouse }
function DScriptGUIUpdateElementUnderMouse: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.UpdateElementUnderMouse);
end;
{ @end $67CB0C }

{ @routine $67CB20 DScriptGetGUIElementFontTextFormatRect }
procedure DScriptGetGUIElementFontTextFormatRect(const fontname, text: AnsiString; var width: Integer; var height: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
  TextWidth, TextHeight: Single;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Bitmap.Font.CalcStringRect(text, width, height, True)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
    begin
      Wide.GetFont.TextMetrics(text, TextWidth, TextHeight);
      width := OSWGeometry.Round(TextWidth);
      height := OSWGeometry.Round(TextHeight);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;
{ @end $67CB20 }

{ @routine $67CBC4 DScriptGetGUIElementFontWideTextFormatRect }
procedure DScriptGetGUIElementFontWideTextFormatRect(const fontname: AnsiString; arg: Integer; var width: Integer; var height: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
  TextWidth, TextHeight: Single;
begin
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  arg := ClampValue(arg, 0, 255);
  if Bitmap <> nil then
    Bitmap.Font.CalcStringRect(gWideStrings[arg], width, height, True)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
    begin
      Wide.GetFont.WTextMetrics(gWideStrings[arg], TextWidth, TextHeight);
      width := OSWGeometry.Round(TextWidth);
      height := OSWGeometry.Round(TextHeight);
    end
    else
    begin
      width := 0;
      height := 0;
    end;
  end;
end;
{ @end $67CBC4 }

{ @routine $67CCC8 DScriptGetGUIWrappedTextFormatByFont }
function DScriptGetGUIWrappedTextFormatByFont(const fontname, text: AnsiString; width: Integer): AnsiString; stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  Result := text;
  if (text = '') or (width < 1) then Exit;
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    Result := Bitmap.Font.WrapString(text, width, True)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      Result := Wide.GetFont.TextWrap(text, width, #13);
  end;
end;
{ @end $67CCC8 }

{ @routine $67CD68 DScriptGetGUIWrappedWideTextFormatByFont }
procedure DScriptGetGUIWrappedWideTextFormatByFont(const fontname: AnsiString; arg, width: Integer); stdcall;
var
  Bitmap: TXFontItem;
  Wide: TXWideFontItem;
begin
  arg := ClampValue(arg, 0, 255);
  if width < 1 then Exit;
  Bitmap := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if Bitmap <> nil then
    gWideStrings[arg] := Bitmap.Font.WrapString(gWideStrings[arg], width, True)
  else
  begin
    Wide := DMScript.FProject.Resources.FWideFontCollection.GetItemByID(fontname);
    if Wide <> nil then
      gWideStrings[arg] := Wide.GetFont.WTextWrap(gWideStrings[arg], width, #13);
  end;
end;
{ @end $67CD68 }

{ @routine $67CE84 DScriptSetGUIElementColorAttention }
procedure DScriptSetGUIElementColorAttention(index: Integer; r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FColorAttention := VectorMake(r, g, b, a);
end;
{ @end $67CE84 }

{ @routine $67CEDC DScriptSetGUIElementColorInfo }
procedure DScriptSetGUIElementColorInfo(index: Integer; r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FColorInfo := VectorMake(r, g, b, a);
end;
{ @end $67CEDC }

{ @routine $67CF34 DScriptSetGUIElementColorExtraInfo }
procedure DScriptSetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FColorExtraInfo := VectorMake(r, g, b, a);
end;
{ @end $67CF34 }

{ @routine $67CF8C DScriptSetGUIElementColorWarning }
procedure DScriptSetGUIElementColorWarning(index: Integer; r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FColorWarning := VectorMake(r, g, b, a);
end;
{ @end $67CF8C }

{ @routine $67CFE4 DScriptGetGUIElementColorAttention }
procedure DScriptGetGUIElementColorAttention(index: Integer; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      r := FColorAttention[0];
      g := FColorAttention[1];
      b := FColorAttention[2];
      a := FColorAttention[3];
    end;
end;
{ @end $67CFE4 }

{ @routine $67D040 DScriptGetGUIElementColorInfo }
procedure DScriptGetGUIElementColorInfo(index: Integer; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      r := FColorInfo[0];
      g := FColorInfo[1];
      b := FColorInfo[2];
      a := FColorInfo[3];
    end;
end;
{ @end $67D040 }

{ @routine $67D09C DScriptGetGUIElementColorExtraInfo }
procedure DScriptGetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      r := FColorExtraInfo[0];
      g := FColorExtraInfo[1];
      b := FColorExtraInfo[2];
      a := FColorExtraInfo[3];
    end;
end;
{ @end $67D09C }

{ @routine $67D0F8 DScriptGetGUIElementColorWarning }
procedure DScriptGetGUIElementColorWarning(index: Integer; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      r := FColorWarning[0];
      g := FColorWarning[1];
      b := FColorWarning[2];
      a := FColorWarning[3];
    end;
end;
{ @end $67D0F8 }

{ @routine $67D154 DScriptGetGUIElementColor }
procedure DScriptGetGUIElementColor(index: Integer; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      r := FColor[0];
      g := FColor[1];
      b := FColor[2];
      a := FColor[3];
    end;
end;
{ @end $67D154 }

{ @routine $67D1B0 DScriptSetGUIElementTextFormatted }
procedure DScriptSetGUIElementTextFormatted(index: Integer; formatted: Boolean); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    TOSWBaseGuiTextControl(Control).FTextFormatted := formatted;
end;
{ @end $67D1B0 }

{ @routine $67D1E8 DScriptGetGUIElementTextFormatted }
function DScriptGetGUIElementTextFormatted(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) then
    Result := TOSWBaseGuiTextControl(Control).FTextFormatted
  else
    Result := False;
end;
{ @end $67D1E8 }

{ @routine $67D220 DScriptGetFormatFontFamilyCount }
function DScriptGetFormatFontFamilyCount(const fontname: AnsiString): Integer; stdcall;
var
  FontItem: TXFontItem;
begin
  FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if FontItem <> nil then
    Result := FontItem.Font.FFamily.Count
  else
    Result := 0;
end;
{ @end $67D220 }

{ @routine $67D258 DScriptGetFormatFontFamilyNameByIndex }
function DScriptGetFormatFontFamilyNameByIndex(const fontname: AnsiString; const idx: Integer): AnsiString; stdcall;
var
  FontItem: TXFontItem;
begin
  FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if FontItem <> nil then
    Result := FontItem.Font.GetFamilyNameByIndex(idx)
  else
    Result := '';
end;
{ @end $67D258 }

{ @routine $67D2A0 DScriptGetFormatFontFamilyStyleByIndex }
function DScriptGetFormatFontFamilyStyleByIndex(const fontname: AnsiString; const idx: Integer): AnsiString; stdcall;
var
  FontItem: TXFontItem;
begin
  FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if FontItem <> nil then
    Result := FontItem.Font.GetFamilyStyleByIndex(idx)
  else
    Result := '';
end;
{ @end $67D2A0 }

{ @routine $67D2E8 DScriptGetFormatFontFamilyIndexByStyle }
function DScriptGetFormatFontFamilyIndexByStyle(const fontname: AnsiString; const style: AnsiString): Integer; stdcall;
var
  FontItem: TXFontItem;
begin
  FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if FontItem <> nil then
    Result := FontItem.Font.GetFamilyIndexByStyle(style)
  else
    Result := -1;
end;
{ @end $67D2E8 }

{ @routine $67D320 DScriptGetFormatFontFamilyNameByStyle }
function DScriptGetFormatFontFamilyNameByStyle(const fontname: AnsiString; const style: AnsiString): AnsiString; stdcall;
var
  FontItem: TXFontItem;
begin
  FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByName(fontname);
  if FontItem <> nil then
    Result := FontItem.Font.GetFamilyNameByStyle(style)
  else
    Result := '';
end;
{ @end $67D320 }

{ @routine $67D368 DScriptGetFormatSyntaxTagStyle }
function DScriptGetFormatSyntaxTagStyle: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxTagStyle;
end;
{ @end $67D368 }

{ @routine $67D378 DScriptSetFormatSyntaxTagStyle }
procedure DScriptSetFormatSyntaxTagStyle(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxTagStyle(val);
end;
{ @end $67D378 }

{ @routine $67D388 DScriptGetFormatSyntaxTagColor }
function DScriptGetFormatSyntaxTagColor: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxTagColor;
end;
{ @end $67D388 }

{ @routine $67D398 DScriptSetFormatSyntaxTagColor }
procedure DScriptSetFormatSyntaxTagColor(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxTagColor(val);
end;
{ @end $67D398 }

{ @routine $67D3A8 DScriptGetFormatSyntaxTagRefOpen }
function DScriptGetFormatSyntaxTagRefOpen: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxTagRefOpen;
end;
{ @end $67D3A8 }

{ @routine $67D3B8 DScriptSetFormatSyntaxTagRefOpen }
procedure DScriptSetFormatSyntaxTagRefOpen(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxTagRefOpen(val);
end;
{ @end $67D3B8 }

{ @routine $67D3C8 DScriptGetFormatSyntaxTagRefClose }
function DScriptGetFormatSyntaxTagRefClose: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxTagRefClose;
end;
{ @end $67D3C8 }

{ @routine $67D3D8 DScriptSetFormatSyntaxTagRefClose }
procedure DScriptSetFormatSyntaxTagRefClose(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxTagRefClose(val);
end;
{ @end $67D3D8 }

{ @routine $67D3E8 DScriptGetFormatSyntaxArgAttention }
function DScriptGetFormatSyntaxArgAttention: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgAttention;
end;
{ @end $67D3E8 }

{ @routine $67D3F8 DScriptSetFormatSyntaxArgAttention }
procedure DScriptSetFormatSyntaxArgAttention(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgAttention(val);
end;
{ @end $67D3F8 }

{ @routine $67D408 DScriptGetFormatSyntaxArgInfo }
function DScriptGetFormatSyntaxArgInfo: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgInfo;
end;
{ @end $67D408 }

{ @routine $67D418 DScriptSetFormatSyntaxArgInfo }
procedure DScriptSetFormatSyntaxArgInfo(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgInfo(val);
end;
{ @end $67D418 }

{ @routine $67D428 DScriptGetFormatSyntaxArgExtraInfo }
function DScriptGetFormatSyntaxArgExtraInfo: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgExtraInfo;
end;
{ @end $67D428 }

{ @routine $67D438 DScriptSetFormatSyntaxArgExtraInfo }
procedure DScriptSetFormatSyntaxArgExtraInfo(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgExtraInfo(val);
end;
{ @end $67D438 }

{ @routine $67D448 DScriptGetFormatSyntaxArgWarning }
function DScriptGetFormatSyntaxArgWarning: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgWarning;
end;
{ @end $67D448 }

{ @routine $67D458 DScriptSetFormatSyntaxArgWarning }
procedure DScriptSetFormatSyntaxArgWarning(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgWarning(val);
end;
{ @end $67D458 }

{ @routine $67D468 DScriptGetFormatSyntaxArgDefault }
function DScriptGetFormatSyntaxArgDefault: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgDefault;
end;
{ @end $67D468 }

{ @routine $67D478 DScriptSetFormatSyntaxArgDefault }
procedure DScriptSetFormatSyntaxArgDefault(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgDefault(val);
end;
{ @end $67D478 }

{ @routine $67D488 DScriptGetFormatSyntaxArgIgnore }
function DScriptGetFormatSyntaxArgIgnore: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgIgnore;
end;
{ @end $67D488 }

{ @routine $67D498 DScriptSetFormatSyntaxArgIgnore }
procedure DScriptSetFormatSyntaxArgIgnore(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgIgnore(val);
end;
{ @end $67D498 }

{ @routine $67D4A8 DScriptGetFormatSyntaxArgRestore }
function DScriptGetFormatSyntaxArgRestore: AnsiString; stdcall;
begin
  Result := GetFormatSyntaxArgRestore;
end;
{ @end $67D4A8 }

{ @routine $67D4B8 DScriptSetFormatSyntaxArgRestore }
procedure DScriptSetFormatSyntaxArgRestore(const val: AnsiString); stdcall;
begin
  SetFormatSyntaxArgRestore(val);
end;
{ @end $67D4B8 }

{ @routine $67D4C8 DScriptFormatPosToTextPos }
function DScriptFormatPosToTextPos(const val: AnsiString; const pos: Integer): Integer; stdcall;
begin
  Result := FormatPosToTextPos(val, pos);
end;
{ @end $67D4C8 }

{ @routine $67D4DC DScriptFormatGetGUIElementTextPosData }
procedure DScriptFormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
  StyleIndex: Integer;
  Color: TVector;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) and
     (TOSWBaseGuiTextControl(Control).FBitmapFont <> nil) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      FormatPosData(FText, pos, FBitmapFont, True, FColor, FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, GetBitmapFontAlign, GetBitmapFontLayout, x, y, StyleIndex, Color);
      r := Color[0];
      g := Color[1];
      b := Color[2];
      a := Color[3];
      style := FBitmapFont.GetFamilyStyleByIndex(StyleIndex);
    end;
end;
{ @end $67D4DC }

{ @routine $67D5EC DScriptFormatRefCount }
function DScriptFormatRefCount(const val: AnsiString): Integer; stdcall;
begin
  Result := FormatRefCount(val);
end;
{ @end $67D5EC }

{ @routine $67D5FC DScriptFormatRefData }
function DScriptFormatRefData(const val: AnsiString; const refind: Integer; var refpos: Integer; var refarg, refval: AnsiString): Boolean; stdcall;
begin
  Result := FormatRefData(val, refind, refpos, refarg, refval);
end;
{ @end $67D5FC }

{ @routine $67D61C DScriptFormatGetGUIElementTextRefData }
function DScriptFormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: AnsiString; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
  StyleIndex: Integer;
  Color: TVector;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) and
     (TOSWBaseGuiTextControl(Control).FBitmapFont <> nil) then
    with TOSWBaseGuiTextControl(Control) do
    begin
      Result := FormatRefData(FText, refind, FBitmapFont, FColor, FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, GetBitmapFontAlign, GetBitmapFontLayout, refpos, refarg, refval, x, y, StyleIndex, Color);
      r := Color[0];
      g := Color[1];
      b := Color[2];
      a := Color[3];
      style := FBitmapFont.GetFamilyStyleByIndex(StyleIndex);
    end
  else Result := False;
end;
{ @end $67D61C }

{ @routine $67D740 DScriptFormatTagData }
function DScriptFormatTagData(const val: AnsiString; const tagind: Integer; var tag: AnsiString; var tagpos, taglen: Integer; var tagarg: AnsiString): Boolean; stdcall;
begin
  Result := FormatTagData(val, tagind, tag, tagpos, taglen, tagarg);
end;
{ @end $67D740 }

{ @routine $67D764 DScriptFormatGetGUIElementTextTagData }
function DScriptFormatGetGUIElementTextTagData(index, tagind: Integer; var tag: AnsiString; var tagpos, taglen: Integer; var tagarg: AnsiString; var x, y: Integer; var style: AnsiString; var r, g, b, a: Single): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
  StyleIndex: Integer;
  Color: TVector;
begin
  Control := DMScript.GetElementByHandle(index);
  if (Control <> nil) and (Control is TOSWBaseGuiTextControl) and
     (TOSWBaseGuiTextControl(Control).FBitmapFont <> nil) then
    begin
      Result := FormatTagData(TOSWBaseGuiTextControl(Control).FText, tagind, TOSWBaseGuiTextControl(Control).FBitmapFont, TOSWBaseGuiTextControl(Control).FColor, TOSWBaseGuiTextControl(Control).FColorAttention, TOSWBaseGuiTextControl(Control).FColorInfo, TOSWBaseGuiTextControl(Control).FColorExtraInfo, TOSWBaseGuiTextControl(Control).FColorWarning, TOSWBaseGuiTextControl(Control).GetBitmapFontAlign, TOSWBaseGuiTextControl(Control).GetBitmapFontLayout, tag, tagpos, taglen, tagarg, x, y, StyleIndex, Color);
      r := Color[0];
      g := Color[1];
      b := Color[2];
      a := Color[3];
      style := TOSWBaseGuiTextControl(Control).FBitmapFont.GetFamilyStyleByIndex(StyleIndex);
    end
  else Result := False;
end;
{ @end $67D764 }

{ @routine $67D88C DScriptFormatTagCount }
function DScriptFormatTagCount(const val: AnsiString; tag: AnsiString): Integer; stdcall;
begin
  Result := FormatTagCount(val, tag);
end;
{ @end $67D88C }

{ @routine $67D8D8 DScriptFormatTagCountData }
function DScriptFormatTagCountData(const val: AnsiString; var color, style, refer: Integer; var justtext: AnsiString): Integer; stdcall;
begin
  Result := FormatTagCount(val, color, style, refer, justtext);
end;
{ @end $67D8D8 }

{ @routine $67D8F8 DScriptFormatStyleTagCount }
function DScriptFormatStyleTagCount(const val: AnsiString): Integer; stdcall;
begin
  Result := FormatStyleTagCount(val);
end;
{ @end $67D8F8 }

{ @routine $67D908 DScriptFormatColorTagCount }
function DScriptFormatColorTagCount(const val: AnsiString): Integer; stdcall;
begin
  Result := FormatColorTagCount(val);
end;
{ @end $67D908 }

{ @routine $67D918 DScriptFormatGetJustTextWithoutTags }
function DScriptFormatGetJustTextWithoutTags(const val: AnsiString; tag: AnsiString): AnsiString; stdcall;
begin
  Result := FormatGetJustTextWithoutTags(val, tag);
end;
{ @end $67D918 }

{ @routine $67D960 DScriptFormatIsHexString }
function DScriptFormatIsHexString(hex: AnsiString): Boolean; stdcall;
begin
  Result := IsHexString(hex);
end;
{ @end $67D960 }

{ @routine $67D9A8 DScriptFormatColorToHex3 }
function DScriptFormatColorToHex3(c0, c1, c2: Single): AnsiString; stdcall;
begin
  Result := ColorToHex(VectorMake(c0, c1, c2, 0));
end;
{ @end $67D9A8 }

{ @routine $67D9D4 DScriptFormatColorToHex4 }
function DScriptFormatColorToHex4(c0, c1, c2, c3: Single): AnsiString; stdcall;
begin
  Result := ColorToHex(VectorMake(c0, c1, c2, c3));
end;
{ @end $67D9D4 }

{ @routine $67DA00 DScriptFormatHexToColor3 }
procedure DScriptFormatHexToColor3(hex: AnsiString; var c0, c1, c2: Single); stdcall;
var
  DefaultColor, Color: TAffineVector;
begin
  DefaultColor := AffineVectorMake(c0, c1, c2);
  Color := HexToColor3(hex, DefaultColor);
  c0 := Color[0];
  c1 := Color[1];
  c2 := Color[2];
end;
{ @end $67DA00 }

{ @routine $67DA7C DScriptFormatHexToColor4 }
procedure DScriptFormatHexToColor4(hex: AnsiString; var c0, c1, c2, c3: Single); stdcall;
var
  DefaultColor, Color: TVector;
begin
  DefaultColor := VectorMake(c0, c1, c2, c3);
  Color := HexToColor4(hex, DefaultColor);
  c0 := Color[0];
  c1 := Color[1];
  c2 := Color[2];
  c3 := Color[3];
end;
{ @end $67DA7C }

{ @routine $67DB04 DScriptGUIElementAddDelayTimeFree }
procedure DScriptGUIElementAddDelayTimeFree(index: Integer; time: Single); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then DMScript.FProject.GetGuiBaseControl.AddDelayTimeFree(Control, time);
end;
{ @end $67DB04 }

{ @routine $67DB38 DScriptGUIElementIsDelayTimeFree }
function DScriptGUIElementIsDelayTimeFree(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Result := DMScript.FProject.GetGuiBaseControl.IsDelayTimeFree(Control);
end;
{ @end $67DB38 }

{ @routine $67DB70 DScriptGUIElementRemoveDelayTimeFree }
procedure DScriptGUIElementRemoveDelayTimeFree(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then DMScript.FProject.GetGuiBaseControl.RemoveDelayTimeFree(Control);
end;
{ @end $67DB70 }

{ @routine $67DBA0 DScriptGUIEventToParent }
function DScriptGUIEventToParent(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Result := DMScript.FProject.GetGuiBaseControl.EventToParent(Control)
  else Result := False;
end;
{ @end $67DBA0 }

{ @routine $67DBD4 DScriptGUIEventToInherited }
function DScriptGUIEventToInherited(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Result := DMScript.FProject.GetGuiBaseControl.EventToInherited(Control)
  else Result := False;
end;
{ @end $67DBD4 }

{ @routine $67DC08 DScriptGUIEventAccepted }
procedure DScriptGUIEventAccepted(index: Integer); stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then DMScript.FProject.GetGuiBaseControl.EventAccepted(Control);
end;
{ @end $67DC08 }

{ @routine $67DC38 DScriptGUIIsEventAccepted }
function DScriptGUIIsEventAccepted(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetElementByHandle(index);
  if Control <> nil then Result := DMScript.FProject.GetGuiBaseControl.IsEventAccepted(Control)
  else Result := False;
end;
{ @end $67DC38 }

{ @routine $67DC6C DScriptGUIEventInfo }
function DScriptGUIEventInfo: AnsiString; stdcall;
begin
  Result := cTOSWGUIEvent[DMScript.FProject.GetGuiBaseControl.FEventKind];
end;
{ @end $67DC6C }

{ @routine $67DC98 DScriptGUIEventSender }
function DScriptGUIEventSender: Integer; stdcall;
begin
  Result := GuiObjToScriptHandle(TObject(DMScript.FProject.GetGuiBaseControl.FSender));
end;
{ @end $67DC98 }

{ @routine $67DCAC DScriptGUIDelayTimeExecAdd }
function DScriptGUIDelayTimeExecAdd(const state: AnsiString; const time: Single; const uniq: Boolean): Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.AddDelayTimeExec(state, time, uniq);
end;
{ @end $67DCAC }

{ @routine $67DCD0 DScriptGUIDelayTimeExecDelete }
procedure DScriptGUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.DeleteDelayTimeExec(ind, evaluate);
end;
{ @end $67DCD0 }

{ @routine $67DCF0 DScriptGUIDelayTimeExecClear }
procedure DScriptGUIDelayTimeExecClear(const evaluate: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.ClearDelayTimeExec(evaluate);
end;
{ @end $67DCF0 }

{ @routine $67DD0C DScriptGUIDelayTimeExecCount }
function DScriptGUIDelayTimeExecCount: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.CountDelayTimeExec;
end;
{ @end $67DD0C }

{ @routine $67DD20 DScriptGUIDelayTimeExecFind }
function DScriptGUIDelayTimeExecFind(const state: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FindDelayTimeExec(state);
end;
{ @end $67DD20 }

{ @routine $67DD3C DScriptGUIDelayTimeExecEvaluate }
procedure DScriptGUIDelayTimeExecEvaluate(const ind: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.EvaluateDelayTimeExec(ind);
end;
{ @end $67DD3C }

{ @routine $67DD58 DScriptGUIDelayTimeExecNextIndex }
function DScriptGUIDelayTimeExecNextIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.NextIndexDelayTimeExec;
end;
{ @end $67DD58 }

{ @routine $67DD6C DScriptGUIDelayTimeExecGet }
procedure DScriptGUIDelayTimeExecGet(const ind: Integer; var state: AnsiString; var time: Single); stdcall;
var
  DelayTimeExec: TDelayTimeExec;
begin
  DelayTimeExec := DMScript.FProject.GetGuiBaseControl.GetDelayTimeExec(ind);
  if DelayTimeExec = nil then
  begin
    state := '';
    time := 0;
  end
  else
  begin
    state := DelayTimeExec.State;
    time := DelayTimeExec.RemainingTime;
  end;
end;
{ @end $67DD6C }

{ @routine $67DDB8 DScriptGetGUIEventStateOnMouseWheel }
function DScriptGetGUIEventStateOnMouseWheel: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FStateOnMouseWheel;
end;
{ @end $67DDB8 }

{ @routine $67DDDC DScriptSetGUIEventStateOnMouseWheel }
procedure DScriptSetGUIEventStateOnMouseWheel(const state: AnsiString); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FStateOnMouseWheel := state;
end;
{ @end $67DDDC }

{ @routine $67DE00 DScriptGetGUIEventMouseWheelDelta }
function DScriptGetGUIEventMouseWheelDelta: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMouseWheelDelta;
end;
{ @end $67DE00 }

{ @routine $67DE14 DScriptGetGUIFontCollectionFileName }
function DScriptGetGUIFontCollectionFileName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.FFontCollectionFileName;
end;
{ @end $67DE14 }

{ @routine $67DE34 DScriptSetGUIFontCollectionFileName }
procedure DScriptSetGUIFontCollectionFileName(const val: AnsiString); stdcall;
begin
  DMScript.FProject.Resources.SetFontCollectionFileName(val);
end;
{ @end $67DE34 }

{ @routine $67DE50 DScriptGUIResetFonts }
procedure DScriptGUIResetFonts; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.ResetFonts(nil);
end;
{ @end $67DE50 }

{ @routine $67DE68 DScriptGUIShowCursor }
procedure DScriptGUIShowCursor(show: Boolean); stdcall;
begin
  OSWShowCursor(show);
end;
{ @end $67DE68 }

{ @routine $67DE78 DScriptGUISetCursorPos }
procedure DScriptGUISetCursorPos(screenx, screeny: Integer); stdcall;
begin
  OSWSetCursorPos(screenx, screeny);
end;
{ @end $67DE78 }

{ @routine $67DE8C DScriptGUIGetCursorPos }
procedure DScriptGUIGetCursorPos(var screenx: Integer; var screeny: Integer); stdcall;
var
  Position: TPoint;
begin
  OSWGetCursorPos(Position);
  screenx := Position.X;
  screeny := Position.Y;
end;
{ @end $67DE8C }

{ @routine $67DEB0 DScriptGUIGetScreenWidth }
function DScriptGUIGetScreenWidth: Integer; stdcall;
begin
  Result := OSWGetScreenWidth;
end;
{ @end $67DEB0 }

{ @routine $67DEB8 DScriptGUIGetScreenHeight }
function DScriptGUIGetScreenHeight: Integer; stdcall;
begin
  Result := OSWGetScreenHeight;
end;
{ @end $67DEB8 }

{ @routine $67DEC0 DScriptGUIMiniMapExcludePlayersClear }
procedure DScriptGUIMiniMapExcludePlayersClear; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.ExcludePlayers.Clear;
end;
{ @end $67DEC0 }

{ @routine $67DEE0 DScriptGUIMiniMapExcludePlayersAdd }
procedure DScriptGUIMiniMapExcludePlayersAdd(const playername: AnsiString); stdcall;
begin
  if DMScript.FProject.GetGuiBaseControl.FMiniMap.ExcludePlayers.IndexOf(Trim(LowerCase(playername))) = -1 then
    DMScript.FProject.GetGuiBaseControl.FMiniMap.ExcludePlayers.Add(Trim(LowerCase(playername)));
end;
{ @end $67DEE0 }

{ @routine $67DF98 DScriptGUIMiniMapIncludePlayersClear }
procedure DScriptGUIMiniMapIncludePlayersClear; stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.IncludePlayers.Clear;
end;
{ @end $67DF98 }

{ @routine $67DFB8 DScriptGUIMiniMapIncludePlayersAdd }
procedure DScriptGUIMiniMapIncludePlayersAdd(const playername: AnsiString); stdcall;
begin
  if DMScript.FProject.GetGuiBaseControl.FMiniMap.IncludePlayers.IndexOf(Trim(LowerCase(playername))) = -1 then
    DMScript.FProject.GetGuiBaseControl.FMiniMap.IncludePlayers.Add(Trim(LowerCase(playername)));
end;
{ @end $67DFB8 }

{ @routine $67E070 DScriptGetGUIMiniMapLayer }
function DScriptGetGUIMiniMapLayer: Integer; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.FMiniMap.GetIndex;
end;
{ @end $67E070 }

{ @routine $67E08C DScriptSetGUIMiniMapLayer }
procedure DScriptSetGUIMiniMapLayer(i: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.FMiniMap.SetIndex(i);
end;
{ @end $67E08C }

{ @routine $67E0B0 DScriptGetGUIClipboardAsText }
function DScriptGetGUIClipboardAsText: AnsiString; stdcall;
begin
  Result := Clipboard.AsText;
end;
{ @end $67E0B0 }

{ @routine $67E0C4 DScriptSetGUIClipboardAsText }
procedure DScriptSetGUIClipboardAsText(const v: AnsiString); stdcall;
begin
  Clipboard.AsText := v;
end;
{ @end $67E0C4 }

{ @routine $67E0D8 DScriptGetGUIProgressControlThread }
function DScriptGetGUIProgressControlThread: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetGuiBaseControl.GetProgressControlThread;
end;
{ @end $67E0D8 }

{ @routine $67E0EC DScriptSetGUIProgressControlThread }
procedure DScriptSetGUIProgressControlThread(const v: Boolean); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.SetProgressControlThread(v);
end;
{ @end $67E0EC }

{ @routine $67E108 DScriptGetGUIProgressControlPriority }
function DScriptGetGUIProgressControlPriority: Integer; stdcall;
begin
  Result := Ord(DMScript.FProject.GetGuiBaseControl.GetProgressControlPriority);
end;
{ @end $67E108 }

{ @routine $67E120 DScriptSetGUIProgressControlPriority }
procedure DScriptSetGUIProgressControlPriority(const v: Integer); stdcall;
begin
  DMScript.FProject.GetGuiBaseControl.SetProgressControlPriority(TThreadPriority(v));
end;
{ @end $67E120 }

// @unit-initialization $67E178
// @unit-finalization $67E13C
initialization
finalization
end.
