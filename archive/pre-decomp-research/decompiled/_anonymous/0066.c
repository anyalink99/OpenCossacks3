// =============================================================== //
// Anonymous bucket: 0x0066xxxx  (1 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_00665cc8             @ 00665cc8  body=10821, c=1/0
//
// =============================================================== //

// --- FUN_00665cc8  @00665cc8  body=10821  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_00665cc8(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIValue(const key: String; const value: String)",SetGUIValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIValue(const key: String): String",GetGUIValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIIntValue(const key: String; value: Integer)",SetGUIIntValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIIntValue(const key: String): Integer",GetGUIIntValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIFloatValue(const key: String; value: Float)",SetGUIFloatValue)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIFloatValue(const key: String): Float",GetGUIFloatValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIBoolValue(const key: String): Boolean",GetGUIBoolValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIBoolValue(const key: String; value: Boolean)",SetGUIBoolValue)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIValueInd(index: Integer; const value: String)",SetGUIValueInd)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIValueInd(index: Integer): String",GetGUIValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIIntValueInd(index: Integer): Integer",GetGUIIntValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIIntValueInd(index: Integer; value: Integer)",SetGUIIntValueInd
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIFloatValueInd(index: Integer): Float",GetGUIFloatValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIFloatValueInd(index: Integer; value: Float)",
             SetGUIFloatValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIBoolValueInd(index: Integer): Boolean",GetGUIBoolValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIBoolValueInd(index: Integer; value: Boolean)",
             SetGUIBoolValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIExecuteState(const state: String)",GUIExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIBaseControlVisible(): Boolean",GetGUIBaseControlVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIBaseControlVisible(visible: Boolean)",SetGUIBaseControlVisible
            );
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIBaseControlClear()",GUIBaseControlClear);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIClearElements()",GUIClearElements);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIDelayClearElements()",GUIDelayClearElements);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementParentByIndex(aindex: Integer): Integer",
             GetGUIElementParentByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer",
             GetGUIElementChildrenByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementChildrenCount(ahandle: Integer): Integer",
             GetGUIElementChildrenCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewElementTop(const buttonname: String; const elementname: String; tag: Integer): Integer"
             ,AddNewElementTop);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer"
             ,AddNewElementParent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewElementContainer(const elementname: String; parent: Integer): Integer"
             ,AddNewElementContainer);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer"
             ,AddNewElementTopByClassName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer"
             ,AddNewElementByClassNameParent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewElementLayer(index: Integer; const buttonname: String): Integer",
             AddNewElementLayer);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer): Integer"
             ,GetGUIElementIndexByNameParent);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementTopIndexByName(const elementname: String): Integer",
             GetGUIElementTopIndexByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementNameByIndex(index: Integer): String",
             GetGUIElementNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementPositionX(index: Integer): Integer",
             GetGUIElementPositionX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementPositionY(index: Integer): Integer",
             GetGUIElementPositionY);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementPositionX(index: Integer; x: Integer)",
             SetGUIElementPositionX);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementPositionY(index: Integer; y: Integer)",
             SetGUIElementPositionY);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer)",
             SetGUIElementPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementScale(index: Integer; x: Float; y: Float)",
             SetGUIElementScale);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float)",
             GetGUIElementScale);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementScaleX(index: Integer): Float",GetGUIElementScaleX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementScaleY(index: Integer): Float",GetGUIElementScaleY);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementScaleX(index: Integer; x: Float)",SetGUIElementScaleX);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementScaleY(index: Integer; y: Float)",SetGUIElementScaleY);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementVAlign(index: Integer): String",GetGUIElementVAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementHAlign(index: Integer): String",GetGUIElementHAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementVAlign(index: Integer; const valign: String)",
             SetGUIElementVAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementHAlign(index: Integer; const halign: String)",
             SetGUIElementHAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementAlign(index: Integer; const halign: String; const valign: String)"
             ,SetGUIElementAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer)"
             ,SetGUIElementTextAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer)"
             ,GetGUIElementTextAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)",
             GetGUIElementAlignPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RemoveGUIElement(index: Integer)",RemoveGUIElement);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RemoveGUIChildren(index: Integer)",RemoveGUIChildren);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyGUIElement(index: Integer)",DestroyGUIElement);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyGUIChildren(index: Integer)",DestroyGUIChildren);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer)",
             AttachGUIElementToElement);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapVisible(): Boolean",GetGUIMiniMapVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapVisible(visible: Boolean)",SetGUIMiniMapVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementVisible(index: Integer): Boolean",GetGUIElementVisible)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementVisible(index: Integer; visible: Boolean)",
             SetGUIElementVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementInstanced(index: Integer): Boolean",
             GetGUIElementInstanced);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementInstanced(index: Integer; instanced: Boolean)",
             SetGUIElementInstanced);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementAbsScaled(index: Integer): Boolean",
             GetGUIElementAbsScaled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean)",
             SetGUIElementAbsScaled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer)"
             ,SetGUIElementBlink);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementBlink(index: Integer): Boolean",GetGUIElementBlink);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementBlinkMode(index: Integer; mode: Integer)",
             SetGUIElementBlinkMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementBlinkMode(index: Integer): Integer",
             GetGUIElementBlinkMode);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIMiniMapUpdate()",GUIMiniMapUpdate);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGUIMiniMapWidth(): Float",GetGUIMiniMapWidth)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapHeight(): Float",GetGUIMiniMapHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapWidth(width: Float)",SetGUIMiniMapWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapHeight(height: Float)",SetGUIMiniMapHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapTextureSize(width, height: Integer)",
             SetGUIMiniMapTextureSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapTextureWidth(): Integer",GetGUIMiniMapTextureWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapTextureHeight(): Integer",GetGUIMiniMapTextureHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapSaveToBitmap(const filename: String)",
             GUIMiniMapSaveToBitmap);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapUseCustomMaterial: Boolean",
             GetGUIMiniMapUseCustomMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean)",
             SetGUIMiniMapUseCustomMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String)",
             GUIMiniMapLoadCustomMaterialFromTextFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String)",
             GUIMiniMapLoadCustomTextureFromImageFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapVAlign(): String",GetGUIMiniMapVAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapHAlign(): String",GetGUIMiniMapHAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapVAlign(const valign: String)",SetGUIMiniMapVAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapHAlign(const halign: String)",SetGUIMiniMapHAlign);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPositionX(): Float",GetGUIMiniMapPositionX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPositionY(): Float",GetGUIMiniMapPositionY);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPositionZ(): Float",GetGUIMiniMapPositionZ);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float)",
             SetGUIMiniMapPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMiniMapFrustumVisible(): Boolean",GetMiniMapFrustumVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMiniMapFrustumVisible(frustumvisible: Boolean)",
             SetMiniMapFrustumVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementWidth(index: Integer): Integer",GetGUIElementWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementHeight(index: Integer): Integer",GetGUIElementHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementWidth(index: Integer; width: Integer)",
             SetGUIElementWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementHeight(index: Integer; height: Integer)",
             SetGUIElementHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementLogicWidth(index: Integer): Integer",
             GetGUIElementLogicWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementLogicHeight(index: Integer): Integer",
             GetGUIElementLogicHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementLogicWidth(index: Integer; width: Integer)",
             SetGUIElementLogicWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementLogicHeight(index: Integer; height: Integer)",
             SetGUIElementLogicHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer)",
             SetGUIElementRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer)",
             SetGUIElementLogicRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer)",
             SetGUIElementAllRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)"
             ,SetGUIElementPositionRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)"
             ,SetGUIElementLogicPositionRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)"
             ,SetGUIElementAllPositionRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)"
             ,GetGUIElementBoundingBox);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)"
             ,GetGUIElementBoundingLogicBox);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float)",
             SetGUIElementTileScales);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float)"
             ,GetGUIElementTileScales);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateLeft(): Boolean",GetGUIShiftStateLeft);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateRight(): Boolean",GetGUIShiftStateRight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateMiddle(): Boolean",GetGUIShiftStateMiddle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateDouble(): Boolean",GetGUIShiftStateDouble);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateShift(): Boolean",GetGUIShiftStateShift);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateAlt(): Boolean",GetGUIShiftStateAlt);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIShiftStateCtrl(): Boolean",GetGUIShiftStateCtrl);
  (**(code **)(*param_1 + 0x30))(param_1," function IsKeyDown(vk: Integer): Boolean",IsKeyDown);
  (**(code **)(*param_1 + 0x30))
            (param_1," function KeyPressed(minvkcode: Integer): Integer",KeyPressed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsKeyDownByName(const sname: String): Boolean",IsKeyDownByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetKeyCodeByName(const sname: String): Integer",GetKeyCodeByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetKeyNameByCode(code: Integer): String",GetKeyNameByCode);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIUpdateKeys",GUIUpdateKeys);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIUpdateKeysUpState: Boolean",GUIUpdateKeysUpState);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIProgressShortcuts",GUIProgressShortcuts);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementCursorByName(index: Integer; const cursor: String)",
             SetGUIElementCursorByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer)",
             SetGUIElementCursorByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementCursorByName(index: Integer): String",
             GetGUIElementCursorByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementCursorByIndex(index: Integer): Integer",
             GetGUIElementCursorByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUICursorByName(const cursor: String)",SetGUICursorByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUICursorByIndex(cursor: Integer)",SetGUICursorByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICursorByName(): String",GetGUICursorByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICursorByIndex(): Integer",GetGUICursorByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIDirectCursorByName(const value: String)",
             SetGUIDirectCursorByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIDirectCursorByIndex(value: Integer)",SetGUIDirectCursorByIndex
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIDirectCursorByName(): String",GetGUIDirectCursorByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIDirectCursorByIndex(): Integer",GetGUIDirectCursorByIndex);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIDirectCursorUpdate",GUIDirectCursorUpdate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUISelectionEnable(enable: Boolean)",SetGUISelectionEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUISelectionEnable(): Boolean",GetGUISelectionEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementPressState(index: Integer; const statename: String)",
             SetGUIElementPressState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementPressState(index: Integer): String",
             GetGUIElementPressState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIElementEmulatePress(index: Integer)",GUIElementEmulatePress);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementFont(index: Integer): String",GetGUIElementFont);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFont(index: Integer; const font: String)",
             SetGUIElementFont);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementText(index: Integer; const text: String)",
             SetGUIElementText);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementText(index: Integer): String",GetGUIElementText);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer)",
             SetGUIElementWideText);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementWideText(index: Integer; atowidearg: Integer)",
             GetGUIElementWideText);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean"
             ,GetGUIElementTextRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean"
             ,GetGUIElementWideTextRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)",
             SetGUIElementColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float)"
             ,SetGUIElementBlinkColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementUserBlend(index: Integer; aalpha: Float)",
             SetGUIElementUserBlend);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementUserBlend(index: Integer): Float",
             GetGUIElementUserBlend);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean)"
             ,SetGUIElementUseUserColor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementUseUserColor(const index: Integer): Boolean",
             GetGUIElementUseUserColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float)",
             SetGUIElementUserColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float)"
             ,GetGUIElementUserColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime: Float)"
             ,SetGUIElementFadingTimes);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean)",
             SetGUIElementFadeInEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean)",
             SetGUIElementFadeOutEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean)"
             ,SetGUIElementFadeRecursiveEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFadeCount(index: Integer; acount: Integer)",
             SetGUIElementFadeCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean)",
             SetGUIElementFreezeEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean)",
             SetGUIElementFadeAutoDestroy);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean)",
             SetGUIElementFadeStart);
  (**(code **)(*param_1 + 0x30))
            (param_1," function CreateGUIMiniMapPrimitive(const name: String): Integer",
             CreateGUIMiniMapPrimitive);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float)",
             SetGUIMiniMapPrimitivePosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float)"
             ,SetGUIMiniMapPrimitiveDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer)",
             SetGUIMiniMapPrimitiveTag);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String)",
             SetGUIMiniMapPrimitiveName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount: Integer)"
             ,SetGUIMiniMapPrimitiveBlink);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean)",
             SetGUIMiniMapPrimitiveVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapPrimitivesClear()",GUIMiniMapPrimitivesClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RemoveGUIMiniMapPrimitive(index: Integer)",RemoveGUIMiniMapPrimitive
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPrimitiveTag(index: Integer): Integer",
             GetGUIMiniMapPrimitiveTag);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean",
             GetGUIMiniMapPrimitiveVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPrimitivesCount(): Integer",
             GetGUIMiniMapPrimitivesCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer",
             GetGUIMiniMapPrimitiveIndexOfTag);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMinimapZoom(zoom: Float)",SetGUIMinimapZoom);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGUIMinimapZoom(): Float",GetGUIMinimapZoom);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUILoadProgressBarActiveIndex(index: Integer)",
             SetGUILoadProgressBarActiveIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUILoadProgressBarActiveName(const name: String)",
             SetGUILoadProgressBarActiveName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUISaveProgressBarActiveIndex(index: Integer)",
             SetGUISaveProgressBarActiveIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUISaveProgressBarActiveName(const name: String)",
             SetGUISaveProgressBarActiveName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUISaveProgressBarActiveIndex(): Integer",
             GetGUISaveProgressBarActiveIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUISaveProgressBarActiveName(): String",
             GetGUISaveProgressBarActiveName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUILoadProgressBarActiveIndex(): Integer",
             GetGUILoadProgressBarActiveIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUILoadProgressBarActiveName(): String",
             GetGUILoadProgressBarActiveName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIProgressBarElementHandle(): Integer",
             GetGUIProgressBarElementHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUPProgressBarFullScreen(value: Boolean)",
             SetGUPProgressBarFullScreen);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUPProgressBarFullScreen(): Boolean",GetGUPProgressBarFullScreen)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ReloadGUILoadProgressBar()",ReloadGUILoadProgressBar);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ReloadGUISaveProgressBar()",ReloadGUISaveProgressBar);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementSelStart(index: Integer; selstart: Integer)",
             SetGUIElementSelStart);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementEditChar(index: Integer; const editchar: String)",
             SetGUIElementEditChar);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementEditFilter(index: Integer; const editchar: String)",
             SetGUIElementEditFilter);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean)",
             SetGUIElementEditMultiLineMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementEditMultiLineMode(index: Integer): Boolean",
             GetGUIElementEditMultiLineMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer)",
             SetGUIElementMaxTextLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integer)"
             ,RegisterGUIShortcut);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetRegisterGUIShortcut(const name: String): String",
             GetRegisterGUIShortcut);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsGUIShortcutPressed(const name: String): Boolean",
             IsGUIShortcutPressed);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String; const shortcut: String; const signoreshift: String; const presstype: String; const executestate: String; tag: Integer)"
             ,RegisterGUIShortcutIgnoreShift);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure UnregisterGUIShortcut(const name: String)",UnregisterGUIShortcut);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure UnregisterGUIAllShortcuts()",UnregisterGUIAllShortcuts);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EmulateGUIShortcut(const name: String)",EmulateGUIShortcut);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIStoreElementToFile(index: Integer; const filename: String)",
             GUIStoreElementToFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetupElementFromFile(index: Integer; const filename: String)",
             GUISetupElementFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUISetupElementFromCollection(index: Integer; const itemname: String)",
             GUISetupElementFromCollection);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)"
             ,SetGUIVisibleStretchBrushVisualizer);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIVisibleStretchBrushVisualizer(): Boolean",
             GetGUIVisibleStretchBrushVisualizer);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIVisibleStretchBrushRender(brender: Boolean)",
             SetGUIVisibleStretchBrushRender);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean)",
             SetGUIStretchBrushRenderAddMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementTag(index: Integer; tag: Integer)",SetGUIElementTag);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementTag(index: Integer): Integer",GetGUIElementTag);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementStringTag(index: Integer; const tag: String)",
             SetGUIElementStringTag);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementStringTag(index: Integer): String",
             GetGUIElementStringTag);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementHint(index: Integer): String",GetGUIElementHint);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementHint(index: Integer; const hint: String)",
             SetGUIElementHint);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIClickStretchLogicByIndex(logicindex: Integer)",
             SetGUIClickStretchLogicByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIClickStretchLogicIndex(): Integer",
             GetGUIClickStretchLogicIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean)"
             ,SetGUIAllowEvents);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIAllowDrag(index: Integer; drag: Boolean)",SetGUIAllowDrag);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean)"
             ,GetGUIAllowEvents);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean)"
             ,SetGUIAllowMouseButtons);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementMaterial(index: Integer; const material: String)",
             SetGUIElementMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementMaterial(index: Integer): String",GetGUIElementMaterial
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: String)"
             ,SetGUIElementStateMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementStateNormalMaterial(index: Integer): String",
             GetGUIElementStateNormalMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementStateHoverMaterial(index: Integer): String",
             GetGUIElementStateHoverMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer)",
             SetGUIElementMaterialOffset);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGUICmdCount(): Integer",GetGUICmdCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer",
             GetGUICmdButtonHandleByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdIndexByCmdName(const cmdname: String): Integer",
             GetGUICmdIndexByCmdName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdNameByCmdIndex(cmdindex: Integer): String",
             GetGUICmdNameByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String",
             GetGUICmdButtonNameByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean",
             GetGUICmdVisibleByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean",
             GetGUICmdEnabledByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String",
             GetGUICmdStateNameByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean",
             GetGUICmdStateRunByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String)",
             SetGUICmdStateNameByCmdIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementEnabled(index: Integer; value: Boolean)",
             SetGUIElementEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementEnabled(index: Integer): Boolean",GetGUIElementEnabled)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var width: Integer; var height: Integer)"
             ,GetGUIElementFontTextRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)"
             ,GetGUIElementFontWideTextRect);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementFontHeight(const fontname: String): Integer",
             GetGUIElementFontHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFontHeight(const fontname: String; const val: Integer)"
             ,SetGUIElementFontHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer",
             GetGUIFontCharOffsetX);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer)",
             SetGUIFontCharOffsetX);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer",
             GetGUIFontCharWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer)"
             ,SetGUIFontCharWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIWrappedTextByFont(const fontname: String; const text: String; width: Integer): String"
             ,GetGUIWrappedTextByFont);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width: Integer)"
             ,GetGUIWrappedWideTextByFont);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean)",
             SetGUIElementHoverEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementHoverEnabled(index: Integer): Boolean",
             GetGUIElementHoverEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementButtonStyle(index: Integer; const astyle: String)",
             SetGUIElementButtonStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementButtonStyle(index: Integer): String",
             GetGUIElementButtonStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementChecked(index: Integer; const avalue: Boolean)",
             SetGUIElementChecked);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementChecked(index: Integer): Boolean",GetGUIElementChecked)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String)",
             SetGUIElementCurrentProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname: String; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Float)"
             ,SetGUIElementVisibleProperties);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: String; autoalign: Boolean)"
             ,SetGUIScrollButtonSource);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIScrollBarPosition(index: Integer; apos: Float)",
             SetGUIScrollBarPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIScrollBarPosition(index: Integer): Float",
             GetGUIScrollBarPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float)",
             SetGUIScrollBarAutoScrollSpeed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float",
             GetGUIScrollBarAutoScrollSpeed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementVScroll(index: Integer): Integer",GetGUIElementVScroll)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementHScroll(index: Integer): Integer",GetGUIElementHScroll)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean)",
             SetGUIElementAllowScroll);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementAllowScroll(index: Integer): Boolean",
             GetGUIElementAllowScroll);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean)",
             SetGUIScrollEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIScrollEnabled(index: Integer): Boolean",GetGUIScrollEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementName(index: Integer; const name: String)",
             SetGUIElementName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementZOrder(index: Integer; z: Integer)",SetGUIElementZOrder
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementZOrder(index: Integer): Integer",GetGUIElementZOrder);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer"
             ,GetGUIElementScrollButtonIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIElementBringToFront(index: Integer)",GUIElementBringToFront);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIElementSendToBack(index: Integer)",GUIElementSendToBack);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean"
             ,GetGUIScrollWindowScrollerVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementFadeStarted(index: Integer): Boolean",
             GetGUIElementFadeStarted);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUICameraControl(index: Integer)",SetGUICameraControl);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIPreviousMouseCoord(var ax, ay: Integer)",
             GetGUIPreviousMouseCoord);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUICurrentMouseCoord(var ax, ay: Integer)",
             GetGUICurrentMouseCoord);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float)",
             GetCurrentMouseWorldCoord);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementUnderMouse:Integer",GetGUIElementUnderMouse);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIMinimapUnderMouse:Boolean",GetGUIMinimapUnderMouse);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementFocusedHandle(aindex: Integer)",
             SetGUIElementFocusedHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementFocusedByHandle(aindex: Integer): Boolean",
             GetGUIElementFocusedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIFocusedElementHandle: Integer",GetGUIFocusedElementHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIInvalidateChildrenPositions(aindex: Integer)",
             GUIInvalidateChildrenPositions);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIInvalidateParentPositions(aindex: Integer)",
             GUIInvalidateParentPositions);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: String)"
             ,SetGUIElementBackgroundMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer)"
             ,SetGUIElementBackgroundSideOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer)",
             SetGUIElementBackgroundCornerOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Float)"
             ,SetGUIElementBackgroundTextureOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float)"
             ,GetGUIElementBackgroundTextureOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerMatName(const matname:String)",
             GUISetGroupDataViewerMatName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerBlinked(avalue:boolean)",
             GUISetGroupDataViewerBlinked);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerBlinkingCount(avalue:integer)",
             GUISetGroupDataViewerBlinkingCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float)",
             GUISetGroupDataViewerBlinkingFreq);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerFade(avalue:boolean)",GUISetGroupDataViewerFade
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerFadeCount(avalue:integer)",
             GUISetGroupDataViewerFadeCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerFadeFreq(avalue:Float)",
             GUISetGroupDataViewerFadeFreq);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerSize(avalue:Float)",GUISetGroupDataViewerSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerMinDistance(avalue:Float)",
             GUISetGroupDataViewerMinDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerMidDistance(avalue:Float)",
             GUISetGroupDataViewerMidDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerMaxDistance(avalue:Float)",
             GUISetGroupDataViewerMaxDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean)",
             GUISetGroupDataViewerAutoDestroy);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIAddGroupDataViewer(agrhandle:integer)",GUIAddGroupDataViewer);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDeleteGroupDataViewer(agrhandle:integer)",
             GUIDeleteGroupDataViewer);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean",
             GUIGetGroupDataViewerExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearGroupDataViewer()",GUIClearGroupDataViewer);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIFullClearGroupDataViewer",GUIFullClearGroupDataViewer);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIAddGroupDataViewerFixed(agrhandle:integer)",
             GUIAddGroupDataViewerFixed);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer)",
             GUIDeleteGroupDataViewerFixed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean",
             GUIGetGroupDataViewerFixedExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearGroupDataViewerFixed",GUIClearGroupDataViewerFixed);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIAddGroupDataViewerZone(agrhandle:integer)",
             GUIAddGroupDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDeleteGroupDataViewerZone(agrhandle:integer)",
             GUIDeleteGroupDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean",
             GUIGetGroupDataViewerZoneExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearGroupDataViewerZones",GUIClearGroupDataViewerZones);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer)",
             GUISetCurrentGroupDataViewerSelectionByPlayerHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearAllPlayersGroupDataViewerSelection",
             GUIClearAllPlayersGroupDataViewerSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearGroupDataViewerCurrentSelection",
             GUIClearGroupDataViewerCurrentSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer)",
             GUIAddGroupDataViewerCurrentSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer)",
             GUIDeleteGroupDataViewerCurrentSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean",
             GUIGetGroupDataViewerCurrentSelectionExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUICurrentGroupDataViewerSelectionApplyProperties",
             GUICurrentGroupDataViewerSelectionApplyProperties);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean)",
             GUISetGroupDataViewerCurrentSelectionEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: boolean)"
             ,GUICurrentGroupDataViewerSelectionBorderRayCastEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b: Float; a: Float)"
             ,GUICurrentGroupDataViewerSelectionBorderColorInside);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b: Float; a: Float)"
             ,GUICurrentGroupDataViewerSelectionBorderColorOutside);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float)",
             GUICurrentGroupDataViewerSelectionBorderSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float)",
             GUICurrentGroupDataViewerSelectionBorderOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float)",
             GUICurrentGroupDataViewerSelectionBorderTouchLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float)"
             ,GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean)"
             ,GUICurrentGroupDataViewerSelectionBorderTouchEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float)",
             GUICurrentGroupDataViewerSelectionBorderAngleStep);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean)",
             SetGUIListBoxWideMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxWideMode(index: Integer): Boolean",
             GetGUIListBoxWideMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)",
             SetGUIListBoxSelectedMaterialName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)",
             SetGUIListBoxScrollerMaterialName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String)"
             ,SetGUIListBoxMouseTrackMaterialName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b: Float; a: Float)"
             ,SetGUIListBoxMouseTrackFontColor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxItemsCount(index: Integer): Integer",
             GetGUIListBoxItemsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIListBoxClear(index: Integer)",GUIListBoxClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIListBoxClearSilent(index: Integer)",GUIListBoxClearSilent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer)",
             GUIListBoxAddItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer)",
             GUIListBoxAddWideItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer)"
             ,GUIListBoxInsertItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer)"
             ,GUIListBoxInsertWideItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer)",
             GUIListBoxDeleteItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer)",
             GUIListBoxDeleteItemSilent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String)"
             ,SetGUIListBoxItemValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)"
             ,SetGUIListBoxItemWideValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String"
             ,GetGUIListBoxItemValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)"
             ,GetGUIListBoxItemWideValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer)"
             ,SetGUIListBoxItemTag);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer",
             GetGUIListBoxItemTag);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer)",
             SetGUIListBoxTopIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxTopIndex(index: Integer): Integer",
             GetGUIListBoxTopIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer)",
             SetGUIListBoxItemIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer)",
             SetGUIListBoxItemIndexSilent);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxItemIndex(index: Integer): Integer",
             GetGUIListBoxItemIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer"
             ,GetGUIListBoxItemIndexOfValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer",
             GetGUIListBoxItemIndexOfWideValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer"
             ,GetGUIListBoxItemIndexOfTag);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer)",
             SetGUIListBoxRowHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxRowHeight(index: Integer): Integer",
             GetGUIListBoxRowHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer)",
             SetGUIListBoxVisibleRows);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxVisibleRows(index: Integer): Integer",
             GetGUIListBoxVisibleRows);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer)",
             SetGUIListBoxMouseTrack);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIComboBoxListBoxHandle(index: Integer): Integer",
             GetGUIComboBoxListBoxHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxComboBoxHandle(index: Integer): Integer",
             GetGUIListBoxComboBoxHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxScrollerHandle(index: Integer): Integer",
             GetGUIListBoxScrollerHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean)",
             SetGUIComboBoxDropDown);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIComboBoxDropDown(index: Integer): Boolean",
             GetGUIComboBoxDropDown);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIComboBoxCurrent: Integer",GetGUIComboBoxCurrent);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIListBoxItemsFromActiveParser(index: Integer)",
             SetGUIListBoxItemsFromActiveParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIListBoxItemsToActiveParser(index: Integer)",
             GetGUIListBoxItemsToActiveParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIListBoxTabsCount(index: Integer): Integer",
             GetGUIListBoxTabsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Float; var width: Integer)"
             ,GetGUIListBoxTabProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String)"
             ,AddGUIListBoxTabProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer)",
             DeleteGUIListBoxTab);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag: Integer): Integer"
             ,GetGUIPageControlAddNewPage);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIPageControlRemovePage(aindex: Integer; const sname: String)",
             GUIPageControlRemovePage);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIPageControlActivePage(aindex: Integer): Integer",
             GetGUIPageControlActivePage);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)"
             ,SetGUIPageControlActivePageByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer)",
             SetGUIPageControlActivePage);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDReset(aindex: Integer)",SetGUIGroupHUDReset);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean)",
             SetGUIGroupHUDAutoDestroy);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMinDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMidDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMaxDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMaxScaleDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMinScaleDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMinScale);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDMaxScale);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean)",
             SetGUIGroupHUDAlwaysShow);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float)",
             SetGUIGroupHUDTerrainOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer"
             ,GetGUIGroupHUDCollectionItemByGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer",
             GUIGroupHUDCollectionAddGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer)",
             GUIGroupHUDCollectionDeleteGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer)",
             GUIGroupHUDCollectionDeletePlayer);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIGroupHUDCollectionClear(aindex: Integer)",
             GUIGroupHUDCollectionClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer"
             ,GetGUIGroupHUDCollectionItemByGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer"
             ,GUIGroupHUDCollectionAddGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer)"
             ,GUIGroupHUDCollectionDeleteGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean)",
             SetGUIGroupHUDEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIGroupHUDRestrictLinesClear(aindex: Integer)",
             GUIGroupHUDRestrictLinesClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)",
             SetGUIGroupHUDRestrictLinesAddBottom);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer)",
             SetGUIGroupHUDRestrictLinesAddTop);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer)",
             SetGUIGroupHUDRestrictLinesAddLeft);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer)",
             SetGUIGroupHUDRestrictLinesAddRight);
  (**(code **)(*param_1 + 0x30))(param_1,"function  GetGUIDeltaTime:Float",GetGUIDeltaTime);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure CreateSnapShot(ashowgui: Boolean)",CreateSnapShot);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w, h: Integer)"
             ,CreateSnapShotExt);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLastCreateSnapShotFileName: String",GetLastCreateSnapShotFileName
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String): Boolean"
             ,LoadMapSnapShotToMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LoadImageToMaterial(const simagefile: String; const smaterial: String): Boolean"
             ,LoadImageToMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SetMinimapTextureToMaterial(const material: String): Boolean",
             SetMinimapTextureToMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIPlayerByHandle(plhandle: Integer)",SetGUIPlayerByHandle);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure NeedRestartGUI",NeedRestartGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStateOnCameraRotate(const state: String)",SetStateOnCameraRotate)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStateOnCameraDistance(const state: String)",
             SetStateOnCameraDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIAddPlayerDataViewerZone(cplhandle: Integer)",
             GUIAddPlayerDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)"
             ,GUIAddPlayerWithColorDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer)",
             GUIDeletePlayerDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean",
             GUIGetPlayerDataViewerZoneExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearPlayerDataViewerZones",GUIClearPlayerDataViewerZones);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIBuildRestrictPlayerDataViewerZones",
             GUIBuildRestrictPlayerDataViewerZones);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIAddDataViewerZone: Integer",GUIAddDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer"
             ,GUIAddDataViewerZoneColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)"
             ,GUISetDataViewerZoneColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer"
             ,GUIAddDataViewerZoneColorExt);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)"
             ,GUISetDataViewerZoneColorExt);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDeleteDataViewerZone(cindex: Integer)",GUIDeleteDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIGetDataViewerZoneCount: Integer",GUIGetDataViewerZoneCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIClearDataViewerZones",GUIClearDataViewerZones);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDataViewerZonePointListClear(cindex: Integer)",
             GUIDataViewerZonePointListClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float)",
             GUIDataViewerZonePointListAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)",
             GUISetupDataViewerZone);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnCreateGUI: String",GetGUIEventStateOnCreateGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnDestroyGUI: String",GetGUIEventStateOnDestroyGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnUpdateGUI: String",GetGUIEventStateOnUpdateGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnPressGUI: String",GetGUIEventStateOnPressGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnUnPressGUI: String",GetGUIEventStateOnUnPressGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnClickGUI: String",GetGUIEventStateOnClickGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnMouseEnterGUI: String",
             GetGUIEventStateOnMouseEnterGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnMouseLeaveGUI: String",
             GetGUIEventStateOnMouseLeaveGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnMouseMove: String",GetGUIEventStateOnMouseMove);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnMouseDown: String",GetGUIEventStateOnMouseDown);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnMouseUp: String",GetGUIEventStateOnMouseUp);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnHintGUI: String",GetGUIEventStateOnHintGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnProcessSelection: String",
             GetGUIEventStateOnProcessSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnBeginSelection: String",
             GetGUIEventStateOnBeginSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnEndSelection: String",
             GetGUIEventStateOnEndSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnCameraRotate: String",
             GetGUIEventStateOnCameraRotate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnCameraDistance: String",
             GetGUIEventStateOnCameraDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnCmdExecute: String",GetGUIEventStateOnCmdExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnBeforeCmdExecute: String",
             GetGUIEventStateOnBeforeCmdExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnProgressGUI: String",GetGUIEventStateOnProgressGUI
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnPressMiniMap: String",
             GetGUIEventStateOnPressMiniMap);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnResizeGUI: String",GetGUIEventStateOnResizeGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnKeyDown: String",GetGUIEventStateOnKeyDown);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnChange: String",GetGUIEventStateOnChange);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnLanChange: String",GetGUIEventStateOnLanChange);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnGUIHookEvent: String",
             GetGUIEventStateOnGUIHookEvent);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnBeforeLoadMap: String",
             GetGUIEventStateOnBeforeLoadMap);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnAfterLoadMap: String",
             GetGUIEventStateOnAfterLoadMap);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnAfterFullLoadMap: String",
             GetGUIEventStateOnAfterFullLoadMap);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnBeforeSaveMap: String",
             GetGUIEventStateOnBeforeSaveMap);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnAfterSaveMap: String",
             GetGUIEventStateOnAfterSaveMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnCreateGUI(const aname: String)",
             SetGUIEventStateOnCreateGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnDestroyGUI(const aname: String)",
             SetGUIEventStateOnDestroyGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnUpdateGUI(const aname: String)",
             SetGUIEventStateOnUpdateGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnPressGUI(const aname: String)",
             SetGUIEventStateOnPressGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnUnPressGUI(const aname: String)",
             SetGUIEventStateOnUnPressGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnClickGUI(const aname: String)",
             SetGUIEventStateOnClickGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnMouseEnterGUI(const aname: String)",
             SetGUIEventStateOnMouseEnterGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String)",
             SetGUIEventStateOnMouseLeaveGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnMouseMove(const aname: String)",
             SetGUIEventStateOnMouseMove);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnMouseDown(const aname: String)",
             SetGUIEventStateOnMouseDown);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnMouseUp(const aname: String)",
             SetGUIEventStateOnMouseUp);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnHintGUI(const aname: String)",
             SetGUIEventStateOnHintGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnProcessSelection(const aname: String)",
             SetGUIEventStateOnProcessSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnBeginSelection(const aname: String)",
             SetGUIEventStateOnBeginSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnEndSelection(const aname: String)",
             SetGUIEventStateOnEndSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnCameraRotate(const aname: String)",
             SetGUIEventStateOnCameraRotate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnCameraDistance(const aname: String)",
             SetGUIEventStateOnCameraDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnCmdExecute(const aname: String)",
             SetGUIEventStateOnCmdExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String)",
             SetGUIEventStateOnBeforeCmdExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnProgressGUI(const aname: String)",
             SetGUIEventStateOnProgressGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnPressMiniMap(const aname: String)",
             SetGUIEventStateOnPressMiniMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnResizeGUI(const aname: String)",
             SetGUIEventStateOnResizeGUI);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnKeyDown(const aname: String)",
             SetGUIEventStateOnKeyDown);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnChange(const aname: String)",
             SetGUIEventStateOnChange);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnLanChange(const aname: String)",
             SetGUIEventStateOnLanChange);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnGUIHookEvent(const aname: String)",
             SetGUIEventStateOnGUIHookEvent);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnBeforeLoadMap(const aname: String)",
             SetGUIEventStateOnBeforeLoadMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnAfterLoadMap(const aname: String)",
             SetGUIEventStateOnAfterLoadMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String)",
             SetGUIEventStateOnAfterFullLoadMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnBeforeSaveMap(const aname: String)",
             SetGUIEventStateOnBeforeSaveMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnAfterSaveMap(const aname: String)",
             SetGUIEventStateOnAfterSaveMap);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIPrepareLoad",GUIPrepareLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUICursorIndexByName(const cursor: String): Integer",
             GetGUICursorIndexByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIKeyRepeatDelay(const val: Float)",SetGUIKeyRepeatDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIKeyRepeatDelay: Float",GetGUIKeyRepeatDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIKeyDoubleDelay(const val: Float)",SetGUIKeyDoubleDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIKeyDoubleDelay: Float",GetGUIKeyDoubleDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIHintWaitDelay(const val: Float)",SetGUIHintWaitDelay);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGUIHintWaitDelay: Float",GetGUIHintWaitDelay)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIProgressInterval: Integer",GetGUIProgressInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIProgressInterval(const val: Integer)",SetGUIProgressInterval);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUILoadTextures",GUILoadTextures);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIUnloadTextures",GUIUnloadTextures);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIReloadTextures",GUIReloadTextures);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIInvokeMouseMove",GUIInvokeMouseMove);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIMouseMove(x, y: Integer)",GUIMouseMove);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUITextureWidth(const libmaterialname: String): Integer",
             GetGUITextureWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUITextureHeight(const libmaterialname: String): Integer",
             GetGUITextureHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDelayExecuteState(const state: String; const time: Float)",
             GUIDelayExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIDelayExecuteState: String",GetGUIDelayExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIDelayExecuteTime: Float",GetGUIDelayExecuteTime);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIAddDelayState(const state: String; unique, first: Boolean)",
             GUIAddDelayState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIRemoveDelayState(const state: String)",GUIRemoveDelayState);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIClearDelayStates",GUIClearDelayStates);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUICountDelayStates: Integer",GUICountDelayStates);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIFindDelayState(const state: String): Integer",GUIFindDelayState);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIEvaluateDelayStates",GUIEvaluateDelayStates);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIElementInternalMouseMove(index: Integer)",
             GUIElementInternalMouseMove);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIInternalMouseEnter(index: Integer)",GUIInternalMouseEnter);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUITestElementUnderMouse: Integer",GUITestElementUnderMouse);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIUpdateElementUnderMouse: Integer",GUIUpdateElementUnderMouse);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width: Integer; var height: Integer)"
             ,GetGUIElementFontTextFormatRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)"
             ,GetGUIElementFontWideTextFormatRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer): String"
             ,GetGUIWrappedTextFormatByFont);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width: Integer)"
             ,GetGUIWrappedWideTextFormatByFont);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float)",
             SetGUIElementColorAttention);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float)",
             SetGUIElementColorInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float)",
             SetGUIElementColorExtraInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float)",
             SetGUIElementColorWarning);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float)",
             GetGUIElementColorAttention);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float)",
             GetGUIElementColorInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float)",
             GetGUIElementColorExtraInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float)",
             GetGUIElementColorWarning);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float)",
             GetGUIElementColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean)",
             SetGUIElementTextFormatted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIElementTextFormatted(index: Integer): Boolean",
             GetGUIElementTextFormatted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatFontFamilyCount(const fontname: String): Integer",
             GetFormatFontFamilyCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer): String"
             ,GetFormatFontFamilyNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer): String"
             ,GetFormatFontFamilyStyleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetFormatFontFamilyIndexByStyle(const fontname: String; const style: String): Integer"
             ,GetFormatFontFamilyIndexByStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String): String"
             ,GetFormatFontFamilyNameByStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxTagStyle: String",GetFormatSyntaxTagStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxTagStyle(const val: String)",SetFormatSyntaxTagStyle)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxTagColor: String",GetFormatSyntaxTagColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxTagColor(const val: String)",SetFormatSyntaxTagColor)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxTagRefOpen: String",GetFormatSyntaxTagRefOpen);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxTagRefOpen(const val: String)",
             SetFormatSyntaxTagRefOpen);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxTagRefClose: String",GetFormatSyntaxTagRefClose);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxTagRefClose(const val: String)",
             SetFormatSyntaxTagRefClose);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgAttention: String",GetFormatSyntaxArgAttention);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgAttention(const val: String)",
             SetFormatSyntaxArgAttention);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgInfo: String",GetFormatSyntaxArgInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgInfo(const val: String)",SetFormatSyntaxArgInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgExtraInfo: String",GetFormatSyntaxArgExtraInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgExtraInfo(const val: String)",
             SetFormatSyntaxArgExtraInfo);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgWarning: String",GetFormatSyntaxArgWarning);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgWarning(const val: String)",
             SetFormatSyntaxArgWarning);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgDefault: String",GetFormatSyntaxArgDefault);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgDefault(const val: String)",
             SetFormatSyntaxArgDefault);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgIgnore: String",GetFormatSyntaxArgIgnore);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgIgnore(const val: String)",
             SetFormatSyntaxArgIgnore);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFormatSyntaxArgRestore: String",GetFormatSyntaxArgRestore);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFormatSyntaxArgRestore(const val: String)",
             SetFormatSyntaxArgRestore);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatPosToTextPos(const val: String; const pos: Integer): Integer",
             FormatPosToTextPos);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: String; var r, g, b, a: Float)"
             ,FormatGetGUIElementTextPosData);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatRefCount(const val: String): Integer",FormatRefCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function FormatRefData(const val: String; const refind: Integer; var refpos: Integer; var refarg, refval: String): Boolean"
             ,FormatRefData);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean"
             ,FormatGetGUIElementTextRefData);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function FormatTagData(const val: String; const tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String): Boolean"
             ,FormatTagData);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean"
             ,FormatGetGUIElementTextTagData);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatTagCount(const val: String; tag: String): Integer",
             FormatTagCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function FormatTagCountData(const val: String; var color, style, refer: Integer; var justtext: String): Integer"
             ,FormatTagCountData);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatStyleTagCount(const val: String): Integer",FormatStyleTagCount
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatColorTagCount(const val: String): Integer",FormatColorTagCount
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function FormatGetJustTextWithoutTags(const val: String; tag: String): String",
             FormatGetJustTextWithoutTags);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatIsHexString(hex: String): Boolean",FormatIsHexString);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatColorToHex3(c0, c1, c2: Float): String",FormatColorToHex3);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FormatColorToHex4(c0, c1, c2, c3: Float): String",FormatColorToHex4)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float)",
             FormatHexToColor3);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float)",
             FormatHexToColor4);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIElementAddDelayTimeFree(index: Integer; time: Float)",
             GUIElementAddDelayTimeFree);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIElementIsDelayTimeFree(index: Integer): Boolean",
             GUIElementIsDelayTimeFree);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIElementRemoveDelayTimeFree(index: Integer)",
             GUIElementRemoveDelayTimeFree);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIEventToParent(index: Integer): Boolean",GUIEventToParent);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIEventToInherited(index: Integer): Boolean",GUIEventToInherited);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIEventAccepted(index: Integer)",GUIEventAccepted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIIsEventAccepted(index: Integer): Boolean",GUIIsEventAccepted);
  (**(code **)(*param_1 + 0x30))(param_1," function GUIEventInfo: String",GUIEventInfo);
  (**(code **)(*param_1 + 0x30))(param_1," function GUIEventSender: Integer",GUIEventSender);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq: Boolean): Integer"
             ,GUIDelayTimeExecAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean)"
             ,GUIDelayTimeExecDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDelayTimeExecClear(const evaluate: Boolean)",
             GUIDelayTimeExecClear);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIDelayTimeExecCount: Integer",GUIDelayTimeExecCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIDelayTimeExecFind(const state: String): Integer",
             GUIDelayTimeExecFind);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIDelayTimeExecEvaluate(const ind: Integer)",
             GUIDelayTimeExecEvaluate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GUIDelayTimeExecNextIndex: Integer",GUIDelayTimeExecNextIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)"
             ,GUIDelayTimeExecGet);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventStateOnMouseWheel: String",GetGUIEventStateOnMouseWheel);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIEventStateOnMouseWheel(const state: String)",
             SetGUIEventStateOnMouseWheel);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIEventMouseWheelDelta: Integer",GetGUIEventMouseWheelDelta);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIFontCollectionFileName: String",GetGUIFontCollectionFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIFontCollectionFileName(const val: String)",
             SetGUIFontCollectionFileName);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIResetFonts",GUIResetFonts);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GUIShowCursor(show: Boolean)",GUIShowCursor);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUISetCursorPos(screenx, screeny: Integer)",GUISetCursorPos);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer)",
             GUIGetCursorPos);
  (**(code **)(*param_1 + 0x30))(param_1," function GUIGetScreenWidth: Integer",GUIGetScreenWidth);
  (**(code **)(*param_1 + 0x30))(param_1," function GUIGetScreenHeight: Integer",GUIGetScreenHeight)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapExcludePlayersClear",GUIMiniMapExcludePlayersClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapExcludePlayersAdd(const playername: String)",
             GUIMiniMapExcludePlayersAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapIncludePlayersClear",GUIMiniMapIncludePlayersClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GUIMiniMapIncludePlayersAdd(const playername: String)",
             GUIMiniMapIncludePlayersAdd);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGUIMiniMapLayer: Integer",GetGUIMiniMapLayer)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIMiniMapLayer(i: Integer)",SetGUIMiniMapLayer);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIClipboardAsText: String",GetGUIClipboardAsText);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIClipboardAsText(const v: String)",SetGUIClipboardAsText);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIProgressControlThread: Boolean",GetGUIProgressControlThread);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIProgressControlThread(const v: Boolean)",
             SetGUIProgressControlThread);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGUIProgressControlPriority: Integer",
             GetGUIProgressControlPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGUIProgressControlPriority(const v: Integer)",
             SetGUIProgressControlPriority);
  return 1;
}


