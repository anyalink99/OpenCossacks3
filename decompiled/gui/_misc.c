// =============================================================== //
// Bucket: gui/_misc
// Functions: 129
// =============================================================== //
//
// Table of contents:
//   GUIBaseControlClear                                          @ 0067416c  body=37, callers=0
//   GUIBuildRestrictPlayerDataViewerZones                        @ 0067b91c  body=31, callers=0
//   GUICountDelayStates                                          @ 0067ca00  body=19, callers=0
//   GUIDataViewerZonePointListAdd                                @ 0067bbf0  body=61, callers=0
//   GUIDataViewerZonePointListClear                              @ 0067bbbc  body=52, callers=0
//   GUIDeleteDataViewerZone                                      @ 0067bb48  body=49, callers=0
//   GUIDeleteGroupDataViewer                                     @ 00678d64  body=60, callers=0
//   GUIDeleteGroupDataViewerCurrentSelection                     @ 006790f8  body=84, callers=0
//   GUIDeleteGroupDataViewerFixed                                @ 00678e28  body=98, callers=0
//   GUIDeleteGroupDataViewerZone                                 @ 00678f6c  body=65, callers=0
//   GUIDeletePlayerDataViewerZone                                @ 0067b84c  body=101, callers=0
//   GUIDirectCursorUpdate                                        @ 00675834  body=19, callers=0
//   GUIEvaluateDelayStates                                       @ 0067ca30  body=19, callers=0
//   GUIExecuteState                                              @ 00674118  body=34, callers=0
//   GUIFindDelayState                                            @ 0067ca14  body=28, callers=0
//   GUIFullClearGroupDataViewer                                  @ 00678f14  body=25, callers=0
//   GUIInternalMouseEnter                                        @ 0067caa4  body=80, callers=0
//   GUIInvalidateChildrenPositions                               @ 006788c0  body=49, callers=0
//   GUIInvalidateParentPositions                                 @ 006788f4  body=29, callers=0
//   GUIInvokeMouseMove                                           @ 0067c6ec  body=16, callers=0
//   GUIIsEventAccepted                                           @ 0067dc38  body=52, callers=0
//   GUILoadTextures                                              @ 0067c6a0  body=23, callers=0
//   GUIMouseMove                                                 @ 0067c6fc  body=218, callers=0
//   GUIPageControlRemovePage                                     @ 0067a780  body=55, callers=0
//   GUIPrepareLoad                                               @ 0067c56c  body=31, callers=0
//   GUIReloadTextures                                            @ 0067c6d0  body=26, callers=0
//   GUIRemoveDelayState                                          @ 0067c9d0  body=28, callers=0
//   GUIResetFonts                                                @ 0067de50  body=21, callers=0
//   GUISetupDataViewerZone                                       @ 0067bc30  body=131, callers=0
//   GUISetupElementFromCollection                                @ 00676990  body=61, callers=0
//   GUISetupElementFromFile                                      @ 00676958  body=55, callers=0
//   GUIShowCursor                                                @ 0067de68  body=15, callers=0
//   GUIStoreElementToFile                                        @ 00676920  body=55, callers=0
//   GUITestElementUnderMouse                                     @ 0067caf8  body=19, callers=0
//   GUIUnloadTextures                                            @ 0067c6b8  body=23, callers=0
//   GUIUpdateElementUnderMouse                                   @ 0067cb0c  body=19, callers=0
//   GUIUpdateKeys                                                @ 006754b4  body=11, callers=0
//   GUIUpdateKeysUpState                                         @ 006754c0  body=11, callers=0
//   GetGUIAllowEvents                                            @ 00677028  body=86, callers=0
//   GetGUIBaseControlVisible                                     @ 0067413c  body=17, callers=0
//   GetGUIBoolValue                                              @ 00673f90  body=34, callers=0
//   GetGUIBoolValueInd                                           @ 006740cc  body=34, callers=0
//   GetGUIClickStretchLogicIndex                                 @ 00676dd8  body=339, callers=0
//   GetGUIClipboardAsText                                        @ 0067e0b0  body=20, callers=0
//   GetGUIComboBoxCurrent                                        @ 0067a384  body=6, callers=0
//   GetGUIComboBoxDropDown                                       @ 0067a0ac  body=56, callers=0
//   GetGUIComboBoxListBoxHandle                                  @ 0067a23c  body=78, callers=0
//   GetGUICursorByIndex                                          @ 006756f0  body=20, callers=0
//   GetGUICursorByName                                           @ 00675684  body=87, callers=0
//   GetGUICursorIndexByName                                      @ 0067c58c  body=44, callers=0
//   GetGUIDeltaTime                                              @ 0067afb4  body=24, callers=0
//   GetGUIDirectCursorByIndex                                    @ 00675820  body=20, callers=0
//   GetGUIDirectCursorByName                                     @ 006757b4  body=87, callers=0
//   GetGUIFloatValue                                             @ 00673f64  body=43, callers=0
//   GetGUIFloatValueInd                                          @ 00674078  body=43, callers=0
//   GetGUIFocusedElementHandle                                   @ 00678894  body=6, callers=0
//   GetGUIFontCharOffsetX                                        @ 006778b8  body=111, callers=0
//   GetGUIFontCharWidth                                          @ 00677994  body=120, callers=0
//   GetGUIFontCollectionFileName                                 @ 0067de14  body=32, callers=0
//   GetGUIHintWaitDelay                                          @ 0067c650  body=28, callers=0
//   GetGUIIntValue                                               @ 00673f18  body=34, callers=0
//   GetGUIIntValueInd                                            @ 0067402c  body=34, callers=0
//   GetGUIKeyDoubleDelay                                         @ 0067c614  body=28, callers=0
//   GetGUIKeyRepeatDelay                                         @ 0067c5d8  body=28, callers=0
//   GetGUILoadProgressBarActiveIndex                             @ 00676498  body=15, callers=0
//   GetGUILoadProgressBarActiveName                              @ 006764a8  body=48, callers=0
//   GetGUIMinimapUnderMouse                                      @ 0067883c  body=31, callers=0
//   GetGUIMinimapZoom                                            @ 0067639c  body=34, callers=0
//   GetGUIPageControlActivePage                                  @ 0067a7b8  body=56, callers=0
//   GetGUIPageControlAddNewPage                                  @ 0067a738  body=69, callers=0
//   GetGUIPreviousMouseCoord                                     @ 0067878c  body=42, callers=0
//   GetGUISaveProgressBarActiveIndex                             @ 00676458  body=15, callers=0
//   GetGUISaveProgressBarActiveName                              @ 00676468  body=48, callers=0
//   GetGUISelectionEnable                                        @ 00675850  body=3, callers=0
//   GetGUIShiftStateAlt                                          @ 00675400  body=26, callers=0
//   GetGUIShiftStateCtrl                                         @ 0067541c  body=26, callers=0
//   GetGUIShiftStateDouble                                       @ 006753c8  body=26, callers=0
//   GetGUIShiftStateLeft                                         @ 00675374  body=26, callers=0
//   GetGUIShiftStateMiddle                                       @ 006753ac  body=26, callers=0
//   GetGUIShiftStateRight                                        @ 00675390  body=26, callers=0
//   GetGUIShiftStateShift                                        @ 006753e4  body=26, callers=0
//   GetGUITextureHeight                                          @ 0067c894  body=188, callers=0
//   GetGUITextureWidth                                           @ 0067c7d8  body=188, callers=0
//   GetGUIValue                                                  @ 00673ec8  body=37, callers=0
//   GetGUIValueInd                                               @ 00674004  body=37, callers=0
//   GetGUIVisibleStretchBrushVisualizer                          @ 00676a60  body=20, callers=0
//   GetGUIWrappedTextByFont                                      @ 00677a40  body=157, callers=0
//   GetGUIWrappedTextFormatByFont                                @ 0067ccc8  body=157, callers=0
//   GetGUIWrappedWideTextByFont                                  @ 00677ae0  body=268, callers=0
//   GetGUIWrappedWideTextFormatByFont                            @ 0067cd68  body=268, callers=0
//   IsGUIShortcutPressed                                         @ 00676870  body=43, callers=0
//   SetGUIAllowDrag                                              @ 00676f2c  body=72, callers=0
//   SetGUIAllowEvents                                            @ 00676f78  body=164, callers=0
//   SetGUIAllowMouseButtons                                      @ 00677080  body=108, callers=0
//   SetGUIBaseControlVisible                                     @ 00674150  body=28, callers=0
//   SetGUIBoolValue                                              @ 00673fb4  body=37, callers=0
//   SetGUIBoolValueInd                                           @ 006740f0  body=37, callers=0
//   SetGUICameraControl                                          @ 00678760  body=43, callers=0
//   SetGUIClickStretchLogicByIndex                               @ 00676bec  body=444, callers=0
//   SetGUIClipboardAsText                                        @ 0067e0c4  body=20, callers=0
//   SetGUIComboBoxDropDown                                       @ 0067a068  body=67, callers=0
//   SetGUICursorByIndex                                          @ 00675664  body=29, callers=0
//   SetGUICursorByName                                           @ 0067560c  body=85, callers=0
//   SetGUIDirectCursorByIndex                                    @ 00675780  body=51, callers=0
//   SetGUIDirectCursorByName                                     @ 00675704  body=124, callers=0
//   SetGUIFloatValue                                             @ 00673f3c  body=37, callers=0
//   SetGUIFloatValueInd                                          @ 006740a4  body=37, callers=0
//   SetGUIFontCharOffsetX                                        @ 00677928  body=105, callers=0
//   SetGUIFontCharWidth                                          @ 00677a0c  body=52, callers=0
//   SetGUIFontCollectionFileName                                 @ 0067de34  body=26, callers=0
//   SetGUIHintWaitDelay                                          @ 0067c630  body=29, callers=0
//   SetGUIIntValue                                               @ 00673ef0  body=37, callers=0
//   SetGUIIntValueInd                                            @ 00674050  body=37, callers=0
//   SetGUIKeyDoubleDelay                                         @ 0067c5f4  body=29, callers=0
//   SetGUIKeyRepeatDelay                                         @ 0067c5b8  body=29, callers=0
//   SetGUILoadProgressBarActiveIndex                             @ 006763c0  body=24, callers=0
//   SetGUILoadProgressBarActiveName                              @ 006763d8  body=50, callers=0
//   SetGUIMinimapZoom                                            @ 00676378  body=35, callers=0
//   SetGUIPageControlActivePage                                  @ 0067a828  body=92, callers=0
//   SetGUIPageControlActivePageByName                            @ 0067a7f0  body=55, callers=0
//   SetGUIPlayerByHandle                                         @ 0067b714  body=26, callers=0
//   SetGUISaveProgressBarActiveIndex                             @ 0067640c  body=24, callers=0
//   SetGUISaveProgressBarActiveName                              @ 00676424  body=50, callers=0
//   SetGUISelectionEnable                                        @ 00675848  body=7, callers=0
//   SetGUIStretchBrushRenderAddMode                              @ 00676a90  body=32, callers=0
//   SetGUIValue                                                  @ 00673ea0  body=37, callers=0
//   SetGUIValueInd                                               @ 00673fdc  body=37, callers=0
//   SetGUIVisibleStretchBrushRender                              @ 00676a74  body=27, callers=0
//   SetGUIVisibleStretchBrushVisualizer                          @ 006769d0  body=143, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067416c
// name:      GUIBaseControlClear
// signature: DWS-native: procedure GUIBaseControlClear()
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076fd10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIBaseControlClear() */

void __stdcall GUIBaseControlClear(void)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(*piVar2 + 0x78))();
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076fd10();
  return;
}


// ====================================================================== //
// addr:      0067b91c
// name:      GUIBuildRestrictPlayerDataViewerZones
// signature: DWS-native: procedure GUIBuildRestrictPlayerDataViewerZones
// body_size: 31
// callers (0): (none)
// callees (3): FUN_005d957c, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIBuildRestrictPlayerDataViewerZones */

void __stdcall GUIBuildRestrictPlayerDataViewerZones(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d957c(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  return;
}


// ====================================================================== //
// addr:      0067ca00
// name:      GUICountDelayStates
// signature: DWS-native: function GUICountDelayStates: Integer
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770ddc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUICountDelayStates: Integer */

int __stdcall GUICountDelayStates(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00770ddc();
  return iVar1;
}


// ====================================================================== //
// addr:      0067bbf0
// name:      GUIDataViewerZonePointListAdd
// signature: DWS-native: procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_004a9d04, FUN_005d9008, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float) */

void __stdcall GUIDataViewerZonePointListAdd(int cindex,float x,float y,float z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d9008(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8),cindex);
  if (iVar1 != 0) {
    FUN_004a9d04(*(undefined4 *)(iVar1 + 0x30));
  }
  return;
}


// ====================================================================== //
// addr:      0067bbbc
// name:      GUIDataViewerZonePointListClear
// signature: DWS-native: procedure GUIDataViewerZonePointListClear(cindex: Integer)
// body_size: 52
// callers (0): (none)
// callees (4): FUN_004a96c4, FUN_005d9008, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDataViewerZonePointListClear(cindex: Integer) */

void __stdcall GUIDataViewerZonePointListClear(int cindex)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d9008(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8),cindex);
  if (iVar1 != 0) {
    FUN_004a96c4(*(undefined4 *)(iVar1 + 0x30));
  }
  return;
}


// ====================================================================== //
// addr:      0067bb48
// name:      GUIDeleteDataViewerZone
// signature: DWS-native: procedure GUIDeleteDataViewerZone(cindex: Integer)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00404574, FUN_005d9008, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDeleteDataViewerZone(cindex: Integer) */

void __stdcall GUIDeleteDataViewerZone(int cindex)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d9008(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8),cindex);
  if (iVar1 != 0) {
    FUN_00404574();
  }
  return;
}


// ====================================================================== //
// addr:      00678d64
// name:      GUIDeleteGroupDataViewer
// signature: DWS-native: procedure GUIDeleteGroupDataViewer(agrhandle:integer)
// body_size: 60
// callers (0): (none)
// callees (4): FUN_005d70d0, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDeleteGroupDataViewer(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewer(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    FUN_005d70d0(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xa4),iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006790f8
// name:      GUIDeleteGroupDataViewerCurrentSelection
// signature: DWS-native: procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_005d89a0, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewerCurrentSelection(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007060d8(uVar1,agrhandle);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  if (*(int *)(*(int *)(iVar2 + 0xe8) + 0xf8) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
    FUN_005d89a0(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xf8),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00678e28
// name:      GUIDeleteGroupDataViewerFixed
// signature: DWS-native: procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer)
// body_size: 98
// callers (0): (none)
// callees (5): FUN_004260dc, FUN_005d715c, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewerFixed(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_005d715c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xac),iVar2);
    if (-1 < iVar2) {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
      FUN_004260dc(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xac),iVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00678f6c
// name:      GUIDeleteGroupDataViewerZone
// signature: DWS-native: procedure GUIDeleteGroupDataViewerZone(agrhandle:integer)
// body_size: 65
// callers (0): (none)
// callees (5): FUN_00404574, FUN_005d7808, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDeleteGroupDataViewerZone(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewerZone(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    FUN_005d7808(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb4),iVar2);
    FUN_00404574();
  }
  return;
}


// ====================================================================== //
// addr:      0067b84c
// name:      GUIDeletePlayerDataViewerZone
// signature: DWS-native: procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer)
// body_size: 101
// callers (0): (none)
// callees (5): FUN_00404574, FUN_005d8fd8, FUN_00706180, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer) */

void __stdcall GUIDeletePlayerDataViewerZone(int cplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,cplhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_005d8fd8(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb8),iVar2);
    if (iVar3 != 0) {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
      FUN_005d8fd8(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb8),iVar2);
      FUN_00404574();
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675834
// name:      GUIDirectCursorUpdate
// signature: DWS-native: procedure GUIDirectCursorUpdate
// body_size: 19
// callers (0): (none)
// callees (3): FUN_005a6ba0, FUN_007174b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIDirectCursorUpdate */

void __stdcall GUIDirectCursorUpdate(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007174b4(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005a6ba0();
  return;
}


// ====================================================================== //
// addr:      0067ca30
// name:      GUIEvaluateDelayStates
// signature: DWS-native: procedure GUIEvaluateDelayStates
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIEvaluateDelayStates */

void __stdcall GUIEvaluateDelayStates(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00770df4();
  return;
}


// ====================================================================== //
// addr:      00674118
// name:      GUIExecuteState
// signature: DWS-native: procedure GUIExecuteState(const state: String)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIExecuteState(const state: String) */

void __stdcall GUIExecuteState(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_008638e0(*(undefined4 *)(iVar1 + 0x2c0),state);
  return;
}


// ====================================================================== //
// addr:      0067ca14
// name:      GUIFindDelayState
// signature: DWS-native: function GUIFindDelayState(const state: String): Integer
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770de8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIFindDelayState(const state: String): Integer */

int __stdcall GUIFindDelayState(char *state)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00770de8(uVar2,state);
  return iVar1;
}


// ====================================================================== //
// addr:      00678f14
// name:      GUIFullClearGroupDataViewer
// signature: DWS-native: procedure GUIFullClearGroupDataViewer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005d8460, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIFullClearGroupDataViewer */

void __stdcall GUIFullClearGroupDataViewer(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d8460(*(undefined4 *)(iVar1 + 0xe8));
  return;
}


// ====================================================================== //
// addr:      0067caa4
// name:      GUIInternalMouseEnter
// signature: DWS-native: procedure GUIInternalMouseEnter(index: Integer)
// body_size: 80
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_0086aa58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIInternalMouseEnter(index: Integer) */

void __stdcall GUIInternalMouseEnter(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint extraout_EDX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    uVar1 = *(undefined4 *)(iVar3 + 0x36c);
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0086aa58(iVar2,extraout_EDX & 0xffffff00,*(undefined4 *)(iVar3 + 0x368),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006788c0
// name:      GUIInvalidateChildrenPositions
// signature: DWS-native: procedure GUIInvalidateChildrenPositions(aindex: Integer)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_008698cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIInvalidateChildrenPositions(aindex: Integer) */

void __stdcall GUIInvalidateChildrenPositions(int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,aindex);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
    FUN_008698cc();
  }
  else {
    FUN_008698cc();
  }
  return;
}


// ====================================================================== //
// addr:      006788f4
// name:      GUIInvalidateParentPositions
// signature: DWS-native: procedure GUIInvalidateParentPositions(aindex: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_008699dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIInvalidateParentPositions(aindex: Integer) */

void __stdcall GUIInvalidateParentPositions(int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,aindex);
  if (iVar2 != 0) {
    FUN_008699dc();
  }
  return;
}


// ====================================================================== //
// addr:      0067c6ec
// name:      GUIInvokeMouseMove
// signature: DWS-native: procedure GUIInvokeMouseMove
// body_size: 16
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIInvokeMouseMove */

void __stdcall GUIInvokeMouseMove(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x17d) = 1;
  return;
}


// ====================================================================== //
// addr:      0067dc38
// name:      GUIIsEventAccepted
// signature: DWS-native: function GUIIsEventAccepted(index: Integer): Boolean
// body_size: 52
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770fd4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIIsEventAccepted(index: Integer): Boolean */

bool __stdcall GUIIsEventAccepted(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    iVar4 = GetDMScriptRoot();
    uVar2 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
    uVar1 = FUN_00770fd4(uVar2,iVar3);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067c6a0
// name:      GUILoadTextures
// signature: DWS-native: procedure GUILoadTextures
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0087105c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUILoadTextures */

void __stdcall GUILoadTextures(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0087105c(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x68) + 0x1c));
  return;
}


// ====================================================================== //
// addr:      0067c6fc
// name:      GUIMouseMove
// signature: DWS-native: procedure GUIMouseMove(x, y: Integer)
// body_size: 218
// callers (0): (none)
// callees (6): FUN_00423680, FUN_0047a1c4, FUN_0047a1d0, FUN_0048b64c, FUN_004a6a5c, mouse_event
// ====================================================================== //


/* DWS-native: procedure GUIMouseMove(x, y: Integer) */

void __stdcall GUIMouseMove(int x,int y)

{
  DWORD dx;
  DWORD dy;
  undefined1 local_14 [8];
  undefined1 local_c [8];
  
  FUN_00423680(x,y,local_14);
  FUN_0048b64c(*(undefined4 *)(*(int *)PTR_DAT_008fc6ac + 0x44),local_14,local_c);
  FUN_0047a1d0(*(undefined4 *)PTR_DAT_008fcd5c);
  dx = FUN_004a6a5c();
  FUN_00423680(dx,y,local_14);
  FUN_0048b64c(*(undefined4 *)(*(int *)PTR_DAT_008fc6ac + 0x44),local_14,local_c);
  FUN_0047a1c4(*(undefined4 *)PTR_DAT_008fcd5c);
  dy = FUN_004a6a5c();
  mouse_event(0x8001,dx,dy,0,0);
  return;
}


// ====================================================================== //
// addr:      0067a780
// name:      GUIPageControlRemovePage
// signature: DWS-native: procedure GUIPageControlRemovePage(aindex: Integer; const sname: String)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6ab0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIPageControlRemovePage(aindex: Integer; const sname: String) */

void __stdcall GUIPageControlRemovePage(int aindex,char *sname)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f67f8);
    if (cVar1 != '\0') {
      FUN_005f6ab0(iVar3,sname);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067c56c
// name:      GUIPrepareLoad
// signature: DWS-native: procedure GUIPrepareLoad
// body_size: 31
// callers (0): (none)
// callees (3): FUN_004bfa1c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIPrepareLoad */

void __stdcall GUIPrepareLoad(void)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = FUN_004bfa1c();
  if (iVar1 != 0) {
    iVar1 = GetDMScriptRoot();
    piVar2 = (int *)FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
    (**(code **)(*piVar2 + 0xe4))();
  }
  return;
}


// ====================================================================== //
// addr:      0067c6d0
// name:      GUIReloadTextures
// signature: DWS-native: procedure GUIReloadTextures
// body_size: 26
// callers (0): (none)
// callees (2): FUN_004f1a18, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIReloadTextures */

void __stdcall GUIReloadTextures(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_004f1a18(*(undefined4 *)
                (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x68) + 0x1c) + 0x38));
  return;
}


// ====================================================================== //
// addr:      0067c9d0
// name:      GUIRemoveDelayState
// signature: DWS-native: procedure GUIRemoveDelayState(const state: String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770d94, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIRemoveDelayState(const state: String) */

void __stdcall GUIRemoveDelayState(char *state)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00770d94(uVar2,state);
  return;
}


// ====================================================================== //
// addr:      0067de50
// name:      GUIResetFonts
// signature: DWS-native: procedure GUIResetFonts
// body_size: 21
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076c728, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIResetFonts */

void __stdcall GUIResetFonts(void)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076c728(uVar2,0);
  return;
}


// ====================================================================== //
// addr:      0067bc30
// name:      GUISetupDataViewerZone
// signature: DWS-native: procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)
// body_size: 131
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)
    */

void __stdcall GUISetupDataViewerZone(bool raycastenabled,float size,float offset,float step)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb8) + 0x1c) = raycastenabled;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb8) + 0x20) = size;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb8) + 0x24) = offset;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb8) + 0x28) = step;
  return;
}


// ====================================================================== //
// addr:      00676990
// name:      GUISetupElementFromCollection
// signature: DWS-native: procedure GUISetupElementFromCollection(index: Integer; const itemname: String)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_0057e844, FUN_007061c8, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetupElementFromCollection(index: Integer; const itemname: String) */

void __stdcall GUISetupElementFromCollection(int index,char *itemname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0057e844(*(undefined4 *)(iVar3 + 0x268),iVar2,itemname);
  }
  return;
}


// ====================================================================== //
// addr:      00676958
// name:      GUISetupElementFromFile
// signature: DWS-native: procedure GUISetupElementFromFile(index: Integer; const filename: String)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770834, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetupElementFromFile(index: Integer; const filename: String) */

void __stdcall GUISetupElementFromFile(int index,char *filename)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_00770834(uVar1,iVar2,filename);
  }
  return;
}


// ====================================================================== //
// addr:      0067de68
// name:      GUIShowCursor
// signature: DWS-native: procedure GUIShowCursor(show: Boolean)
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0057a96c
// ====================================================================== //


/* DWS-native: procedure GUIShowCursor(show: Boolean) */

void __stdcall GUIShowCursor(bool show)

{
  FUN_0057a96c(show);
  return;
}


// ====================================================================== //
// addr:      00676920
// name:      GUIStoreElementToFile
// signature: DWS-native: procedure GUIStoreElementToFile(index: Integer; const filename: String)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_007707d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIStoreElementToFile(index: Integer; const filename: String) */

void __stdcall GUIStoreElementToFile(int index,char *filename)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_007707d0(uVar1,iVar2,filename);
  }
  return;
}


// ====================================================================== //
// addr:      0067caf8
// name:      GUITestElementUnderMouse
// signature: DWS-native: function GUITestElementUnderMouse: Integer
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076fea0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUITestElementUnderMouse: Integer */

int __stdcall GUITestElementUnderMouse(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076fea0();
  return iVar1;
}


// ====================================================================== //
// addr:      0067c6b8
// name:      GUIUnloadTextures
// signature: DWS-native: procedure GUIUnloadTextures
// body_size: 23
// callers (0): (none)
// callees (2): FUN_008710c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIUnloadTextures */

void __stdcall GUIUnloadTextures(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008710c8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x68) + 0x1c));
  return;
}


// ====================================================================== //
// addr:      0067cb0c
// name:      GUIUpdateElementUnderMouse
// signature: DWS-native: function GUIUpdateElementUnderMouse: Integer
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076feb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIUpdateElementUnderMouse: Integer */

int __stdcall GUIUpdateElementUnderMouse(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076feb4();
  return iVar1;
}


// ====================================================================== //
// addr:      006754b4
// name:      GUIUpdateKeys
// signature: DWS-native: procedure GUIUpdateKeys
// body_size: 11
// callers (0): (none)
// callees (1): FUN_005a23b4
// ====================================================================== //


/* DWS-native: procedure GUIUpdateKeys */

void __stdcall GUIUpdateKeys(void)

{
  FUN_005a23b4(&PTR_LAB_005a21d0);
  return;
}


// ====================================================================== //
// addr:      006754c0
// name:      GUIUpdateKeysUpState
// signature: DWS-native: function GUIUpdateKeysUpState: Boolean
// body_size: 11
// callers (0): (none)
// callees (1): FUN_005a23cc
// ====================================================================== //


/* DWS-native: function GUIUpdateKeysUpState: Boolean */

bool __stdcall GUIUpdateKeysUpState(void)

{
  undefined1 uVar1;
  
  uVar1 = FUN_005a23cc(&PTR_LAB_005a21d0);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00677028
// name:      GetGUIAllowEvents
// signature: DWS-native: procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean)
// body_size: 86
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard:
   Boolean; var focus: Boolean) */

void __stdcall GetGUIAllowEvents(int index,bool *mouse,bool *keyboard,bool *focus)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    *mouse = false;
    *keyboard = false;
    *focus = false;
  }
  else {
    *mouse = (*(byte *)(iVar2 + 0x170) & 1) != 0;
    *keyboard = (*(byte *)(iVar2 + 0x170) & 2) != 0;
    *focus = (*(byte *)(iVar2 + 0x170) & 4) != 0;
  }
  return;
}


// ====================================================================== //
// addr:      0067413c
// name:      GetGUIBaseControlVisible
// signature: DWS-native: function GetGUIBaseControlVisible(): Boolean
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIBaseControlVisible(): Boolean */

bool __stdcall GetGUIBaseControlVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 100);
}


// ====================================================================== //
// addr:      00673f90
// name:      GetGUIBoolValue
// signature: DWS-native: function GetGUIBoolValue(const key: String): Boolean
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIBoolValue(const key: String): Boolean */

bool __stdcall GetGUIBoolValue(char *key)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_0086414c(*(undefined4 *)(iVar2 + 0x2c0),key);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006740cc
// name:      GetGUIBoolValueInd
// signature: DWS-native: function GetGUIBoolValueInd(index: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIBoolValueInd(index: Integer): Boolean */

bool __stdcall GetGUIBoolValueInd(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_008643a8(*(undefined4 *)(iVar2 + 0x2c0),index);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00676dd8
// name:      GetGUIClickStretchLogicIndex
// signature: DWS-native: function GetGUIClickStretchLogicIndex(): Integer
// body_size: 339
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGUIClickStretchLogicIndex(): Integer */

int __stdcall GetGUIClickStretchLogicIndex(void)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x68);
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (*(int *)(iVar2 + 0x5c) == *(int *)(iVar1 + 0x120)) {
    return 1;
  }
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (*(int *)(iVar2 + 100) == *(int *)(iVar1 + 0x120)) {
    iVar1 = 2;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    if (*(int *)(iVar2 + 0x4c) == *(int *)(iVar1 + 0x120)) {
      iVar1 = 3;
    }
    else {
      GetDMScriptRoot();
      iVar2 = GetPlayersCollection();
      if (*(int *)(iVar2 + 0x54) == *(int *)(iVar1 + 0x120)) {
        iVar1 = 4;
      }
      else {
        GetDMScriptRoot();
        iVar2 = GetPlayersCollection();
        if (*(int *)(iVar2 + 0x60) == *(int *)(iVar1 + 0x120)) {
          iVar1 = 5;
        }
        else {
          GetDMScriptRoot();
          iVar2 = GetPlayersCollection();
          if (*(int *)(iVar2 + 0x68) == *(int *)(iVar1 + 0x120)) {
            iVar1 = 6;
          }
          else {
            GetDMScriptRoot();
            iVar2 = GetPlayersCollection();
            if (*(int *)(iVar2 + 0x50) == *(int *)(iVar1 + 0x120)) {
              iVar1 = 7;
            }
            else {
              GetDMScriptRoot();
              iVar2 = GetPlayersCollection();
              if (*(int *)(iVar2 + 0x58) == *(int *)(iVar1 + 0x120)) {
                iVar1 = 8;
              }
              else {
                GetDMScriptRoot();
                iVar2 = GetPlayersCollection();
                if (*(int *)(iVar2 + 0x70) == *(int *)(iVar1 + 0x120)) {
                  iVar1 = 9;
                }
                else {
                  GetDMScriptRoot();
                  iVar2 = GetPlayersCollection();
                  if (*(int *)(iVar2 + 0x78) == *(int *)(iVar1 + 0x120)) {
                    iVar1 = 10;
                  }
                  else {
                    GetDMScriptRoot();
                    iVar2 = GetPlayersCollection();
                    if (*(int *)(iVar2 + 0x7c) == *(int *)(iVar1 + 0x120)) {
                      iVar1 = 0xb;
                    }
                    else {
                      iVar1 = 0;
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0067e0b0
// name:      GetGUIClipboardAsText
// signature: DWS-native: function GetGUIClipboardAsText: String
// body_size: 20
// callers (0): (none)
// callees (2): FUN_004462e8, FUN_004467d4
// ====================================================================== //


/* DWS-native: function GetGUIClipboardAsText: String */

char * __stdcall GetGUIClipboardAsText(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  uVar1 = FUN_004467d4();
  pcVar2 = (char *)FUN_004462e8(uVar1,in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      0067a384
// name:      GetGUIComboBoxCurrent
// signature: DWS-native: function GetGUIComboBoxCurrent: Integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_005f486c
// ====================================================================== //


/* DWS-native: function GetGUIComboBoxCurrent: Integer */

int __stdcall GetGUIComboBoxCurrent(void)

{
  int iVar1;
  
  iVar1 = FUN_005f486c();
  return iVar1;
}


// ====================================================================== //
// addr:      0067a0ac
// name:      GetGUIComboBoxDropDown
// signature: DWS-native: function GetGUIComboBoxDropDown(index: Integer): Boolean
// body_size: 56
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6390, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIComboBoxDropDown(index: Integer): Boolean */

bool __stdcall GetGUIComboBoxDropDown(int index)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if ((iVar4 != 0) && (cVar1 = FUN_0040470c(iVar4,&PTR_FUN_005f469c), cVar1 != '\0')) {
    uVar2 = FUN_005f6390(iVar4);
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0067a23c
// name:      GetGUIComboBoxListBoxHandle
// signature: DWS-native: function GetGUIComboBoxListBoxHandle(index: Integer): Integer
// body_size: 78
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIComboBoxListBoxHandle(index: Integer): Integer */

int __stdcall GetGUIComboBoxListBoxHandle(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 == '\0')) {
    iVar3 = 0;
  }
  return iVar3;
}


// ====================================================================== //
// addr:      006756f0
// name:      GetGUICursorByIndex
// signature: DWS-native: function GetGUICursorByIndex(): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICursorByIndex(): Integer */

int __stdcall GetGUICursorByIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0xb0);
}


// ====================================================================== //
// addr:      00675684
// name:      GetGUICursorByName
// signature: DWS-native: function GetGUICursorByName(): String
// body_size: 87
// callers (0): (none)
// callees (4): FUN_00405454, FUN_005a68c0, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICursorByName(): String */

char * __stdcall GetGUICursorByName(void)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = *(undefined4 *)(iVar2 + 0xb0);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_005a68c0(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0xf0),uVar1);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,"crDefault");
  }
  else {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0x10));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0067c58c
// name:      GetGUICursorIndexByName
// signature: DWS-native: function GetGUICursorIndexByName(const cursor: String): Integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_005a6908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICursorIndexByName(const cursor: String): Integer */

int __stdcall GetGUICursorIndexByName(char *cursor)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005a6908(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xf0),cursor);
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0xc);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0067afb4
// name:      GetGUIDeltaTime
// signature: DWS-native: function  GetGUIDeltaTime:Float
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function  GetGUIDeltaTime:Float */

float __stdcall GetGUIDeltaTime(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(float *)(iVar1 + 0x4c);
}


// ====================================================================== //
// addr:      00675820
// name:      GetGUIDirectCursorByIndex
// signature: DWS-native: function GetGUIDirectCursorByIndex(): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007174b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIDirectCursorByIndex(): Integer */

int __stdcall GetGUIDirectCursorByIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007174b4(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x188);
}


// ====================================================================== //
// addr:      006757b4
// name:      GetGUIDirectCursorByName
// signature: DWS-native: function GetGUIDirectCursorByName(): String
// body_size: 87
// callers (0): (none)
// callees (4): FUN_00405454, FUN_005a68c0, FUN_007174b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIDirectCursorByName(): String */

char * __stdcall GetGUIDirectCursorByName(void)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007174b4(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = *(undefined4 *)(iVar2 + 0x188);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_005a68c0(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0xf0),uVar1);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,"crDefault");
  }
  else {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0x10));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00673f64
// name:      GetGUIFloatValue
// signature: DWS-native: function GetGUIFloatValue(const key: String): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIFloatValue(const key: String): Float */

float __stdcall GetGUIFloatValue(char *key)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_00863fdc(*(undefined4 *)(iVar1 + 0x2c0),key);
  return fVar2;
}


// ====================================================================== //
// addr:      00674078
// name:      GetGUIFloatValueInd
// signature: DWS-native: function GetGUIFloatValueInd(index: Integer): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIFloatValueInd(index: Integer): Float */

float __stdcall GetGUIFloatValueInd(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_00864238(*(undefined4 *)(iVar1 + 0x2c0),index);
  return fVar2;
}


// ====================================================================== //
// addr:      00678894
// name:      GetGUIFocusedElementHandle
// signature: DWS-native: function GetGUIFocusedElementHandle: Integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_00867f24
// ====================================================================== //


/* DWS-native: function GetGUIFocusedElementHandle: Integer */

int __stdcall GetGUIFocusedElementHandle(void)

{
  int iVar1;
  
  iVar1 = FUN_00867f24();
  return iVar1;
}


// ====================================================================== //
// addr:      006778b8
// name:      GetGUIFontCharOffsetX
// signature: DWS-native: function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer
// body_size: 111
// callers (0): (none)
// callees (7): FUN_004a6a5c, FUN_0053c318, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer */

int __stdcall GetGUIFontCharOffsetX(char *fontname,int ch)

{
  int iVar1;
  int unaff_ESI;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 != 0) {
      FUN_005a4e78(iVar1);
      unaff_ESI = FUN_004a6a5c();
    }
  }
  else {
    unaff_ESI = FUN_0053c318(*(undefined4 *)(iVar1 + 0xc),ch);
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      00677994
// name:      GetGUIFontCharWidth
// signature: DWS-native: function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer
// body_size: 120
// callers (0): (none)
// callees (8): FUN_004a6a5c, FUN_0053c340, FUN_0053f5b8, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer */

int __stdcall GetGUIFontCharWidth(char *fontname,int ch)

{
  int iVar1;
  undefined4 uVar2;
  int unaff_ESI;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 != 0) {
      uVar2 = FUN_005a4e78(iVar1);
      FUN_0053f5b8(uVar2,ch & 0xff);
      unaff_ESI = FUN_004a6a5c();
    }
  }
  else {
    unaff_ESI = FUN_0053c340(*(undefined4 *)(iVar1 + 0xc),ch);
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      0067de14
// name:      GetGUIFontCollectionFileName
// signature: DWS-native: function GetGUIFontCollectionFileName: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIFontCollectionFileName: String */

char * __stdcall GetGUIFontCollectionFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xfc));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c650
// name:      GetGUIHintWaitDelay
// signature: DWS-native: function GetGUIHintWaitDelay: Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIHintWaitDelay: Float */

float __stdcall GetGUIHintWaitDelay(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x290);
}


// ====================================================================== //
// addr:      00673f18
// name:      GetGUIIntValue
// signature: DWS-native: function GetGUIIntValue(const key: String): Integer
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIIntValue(const key: String): Integer */

int __stdcall GetGUIIntValue(char *key)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0086409c(*(undefined4 *)(iVar1 + 0x2c0),key);
  return iVar1;
}


// ====================================================================== //
// addr:      0067402c
// name:      GetGUIIntValueInd
// signature: DWS-native: function GetGUIIntValueInd(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIIntValueInd(index: Integer): Integer */

int __stdcall GetGUIIntValueInd(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_008642f8(*(undefined4 *)(iVar1 + 0x2c0),index);
  return iVar1;
}


// ====================================================================== //
// addr:      0067c614
// name:      GetGUIKeyDoubleDelay
// signature: DWS-native: function GetGUIKeyDoubleDelay: Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIKeyDoubleDelay: Float */

float __stdcall GetGUIKeyDoubleDelay(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x28c);
}


// ====================================================================== //
// addr:      0067c5d8
// name:      GetGUIKeyRepeatDelay
// signature: DWS-native: function GetGUIKeyRepeatDelay: Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIKeyRepeatDelay: Float */

float __stdcall GetGUIKeyRepeatDelay(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x288);
}


// ====================================================================== //
// addr:      00676498
// name:      GetGUILoadProgressBarActiveIndex
// signature: DWS-native: function GetGUILoadProgressBarActiveIndex(): Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUILoadProgressBarActiveIndex(): Integer */

int __stdcall GetGUILoadProgressBarActiveIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x5c);
}


// ====================================================================== //
// addr:      006764a8
// name:      GetGUILoadProgressBarActiveName
// signature: DWS-native: function GetGUILoadProgressBarActiveName(): String
// body_size: 48
// callers (0): (none)
// callees (2): FUN_005dcc9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUILoadProgressBarActiveName(): String */

char * __stdcall GetGUILoadProgressBarActiveName(void)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x5c);
  iVar2 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_005dcc9c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x108),
                                uVar1,in_stack_00000004);
  return pcVar3;
}


// ====================================================================== //
// addr:      0067883c
// name:      GetGUIMinimapUnderMouse
// signature: DWS-native: function GetGUIMinimapUnderMouse:Boolean
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076c7f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMinimapUnderMouse:Boolean */

bool __stdcall GetGUIMinimapUnderMouse(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_0076c7f0(iVar2,*(undefined4 *)(iVar2 + 0x368),*(undefined4 *)(iVar2 + 0x36c));
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067639c
// name:      GetGUIMinimapZoom
// signature: DWS-native: function GetGUIMinimapZoom(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMinimapZoom(): Float */

float __stdcall GetGUIMinimapZoom(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0x11c) + 0x210);
}


// ====================================================================== //
// addr:      0067a7b8
// name:      GetGUIPageControlActivePage
// signature: DWS-native: function GetGUIPageControlActivePage(aindex: Integer): Integer
// body_size: 56
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6ae4, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIPageControlActivePage(aindex: Integer): Integer */

int __stdcall GetGUIPageControlActivePage(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f67f8), cVar1 != '\0')) {
    iVar3 = FUN_005f6ae4(iVar3);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0067a738
// name:      GetGUIPageControlAddNewPage
// signature: DWS-native: function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag: Integer): Integer
// body_size: 69
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6a30, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag:
   Integer): Integer */

int __stdcall GetGUIPageControlAddNewPage(int aindex,char *sname,int atag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f67f8), cVar1 != '\0')) {
    iVar3 = FUN_005f6a30(iVar3,sname);
    if (iVar3 == 0) {
      return 0;
    }
    *(int *)(iVar3 + 0xc) = atag;
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0067878c
// name:      GetGUIPreviousMouseCoord
// signature: DWS-native: procedure GetGUIPreviousMouseCoord(var ax, ay: Integer)
// body_size: 42
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIPreviousMouseCoord(var ax, ay: Integer) */

void __stdcall GetGUIPreviousMouseCoord(int *ax,int ay)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *ax = *(int *)(iVar1 + 0x360);
  *(undefined4 *)ay = *(undefined4 *)(iVar1 + 0x364);
  return;
}


// ====================================================================== //
// addr:      00676458
// name:      GetGUISaveProgressBarActiveIndex
// signature: DWS-native: function GetGUISaveProgressBarActiveIndex(): Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUISaveProgressBarActiveIndex(): Integer */

int __stdcall GetGUISaveProgressBarActiveIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x60);
}


// ====================================================================== //
// addr:      00676468
// name:      GetGUISaveProgressBarActiveName
// signature: DWS-native: function GetGUISaveProgressBarActiveName(): String
// body_size: 48
// callers (0): (none)
// callees (2): FUN_005dcc9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUISaveProgressBarActiveName(): String */

char * __stdcall GetGUISaveProgressBarActiveName(void)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x60);
  iVar2 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_005dcc9c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x108),
                                uVar1,in_stack_00000004);
  return pcVar3;
}


// ====================================================================== //
// addr:      00675850
// name:      GetGUISelectionEnable
// signature: DWS-native: function GetGUISelectionEnable(): Boolean
// body_size: 3
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetGUISelectionEnable(): Boolean */

bool __stdcall GetGUISelectionEnable(void)

{
  return false;
}


// ====================================================================== //
// addr:      00675400
// name:      GetGUIShiftStateAlt
// signature: DWS-native: function GetGUIShiftStateAlt(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateAlt(): Boolean */

bool __stdcall GetGUIShiftStateAlt(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 2) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      0067541c
// name:      GetGUIShiftStateCtrl
// signature: DWS-native: function GetGUIShiftStateCtrl(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateCtrl(): Boolean */

bool __stdcall GetGUIShiftStateCtrl(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 4) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      006753c8
// name:      GetGUIShiftStateDouble
// signature: DWS-native: function GetGUIShiftStateDouble(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateDouble(): Boolean */

bool __stdcall GetGUIShiftStateDouble(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 0x40) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      00675374
// name:      GetGUIShiftStateLeft
// signature: DWS-native: function GetGUIShiftStateLeft(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateLeft(): Boolean */

bool __stdcall GetGUIShiftStateLeft(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 8) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      006753ac
// name:      GetGUIShiftStateMiddle
// signature: DWS-native: function GetGUIShiftStateMiddle(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateMiddle(): Boolean */

bool __stdcall GetGUIShiftStateMiddle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 0x20) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      00675390
// name:      GetGUIShiftStateRight
// signature: DWS-native: function GetGUIShiftStateRight(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateRight(): Boolean */

bool __stdcall GetGUIShiftStateRight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 0x10) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      006753e4
// name:      GetGUIShiftStateShift
// signature: DWS-native: function GetGUIShiftStateShift(): Boolean
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIShiftStateShift(): Boolean */

bool __stdcall GetGUIShiftStateShift(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x114) & 1) != 0) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      0067c894
// name:      GetGUITextureHeight
// signature: DWS-native: function GetGUITextureHeight(const libmaterialname: String): Integer
// body_size: 188
// callers (0): (none)
// callees (9): FUN_004a6a5c, FUN_004bfa1c, FUN_004c0464, FUN_004c04c8, FUN_004ed140, FUN_004ef158, FUN_004f0d48, FUN_00710070, ... +1 more
// ====================================================================== //


/* DWS-native: function GetGUITextureHeight(const libmaterialname: String): Integer */

int __stdcall GetGUITextureHeight(char *libmaterialname)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_004f0d48(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x68)
                                          + 0x1c) + 0x38) + 0x34),libmaterialname);
  if (iVar2 == 0) {
    return 0;
  }
  FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
  cVar1 = FUN_004ed140();
  if (cVar1 != '\0') goto LAB_0067c929;
  iVar3 = FUN_004bfa1c();
  if (iVar3 == 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710070(*(undefined4 *)(iVar3 + 0x4c));
    if (*(int *)(iVar3 + 0x50) == 0) goto LAB_0067c904;
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710070(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = *(int *)(*(int *)(iVar3 + 0x50) + 0x20);
  }
  else {
LAB_0067c904:
    iVar3 = 0;
  }
  if (iVar3 != 0) {
    FUN_004c0464(iVar3);
  }
  piVar4 = (int *)FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
  (**(code **)(*piVar4 + 0x14))();
  if (iVar3 != 0) {
    FUN_004c04c8(iVar3);
  }
LAB_0067c929:
  FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
  iVar2 = FUN_004a6a5c();
  return iVar2;
}


// ====================================================================== //
// addr:      0067c7d8
// name:      GetGUITextureWidth
// signature: DWS-native: function GetGUITextureWidth(const libmaterialname: String): Integer
// body_size: 188
// callers (0): (none)
// callees (9): FUN_004a6a5c, FUN_004bfa1c, FUN_004c0464, FUN_004c04c8, FUN_004ed140, FUN_004ef158, FUN_004f0d48, FUN_00710070, ... +1 more
// ====================================================================== //


/* DWS-native: function GetGUITextureWidth(const libmaterialname: String): Integer */

int __stdcall GetGUITextureWidth(char *libmaterialname)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_004f0d48(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x68)
                                          + 0x1c) + 0x38) + 0x34),libmaterialname);
  if (iVar2 == 0) {
    return 0;
  }
  FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
  cVar1 = FUN_004ed140();
  if (cVar1 != '\0') goto LAB_0067c86d;
  iVar3 = FUN_004bfa1c();
  if (iVar3 == 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710070(*(undefined4 *)(iVar3 + 0x4c));
    if (*(int *)(iVar3 + 0x50) == 0) goto LAB_0067c848;
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710070(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = *(int *)(*(int *)(iVar3 + 0x50) + 0x20);
  }
  else {
LAB_0067c848:
    iVar3 = 0;
  }
  if (iVar3 != 0) {
    FUN_004c0464(iVar3);
  }
  piVar4 = (int *)FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
  (**(code **)(*piVar4 + 0x14))();
  if (iVar3 != 0) {
    FUN_004c04c8(iVar3);
  }
LAB_0067c86d:
  FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
  iVar2 = FUN_004a6a5c();
  return iVar2;
}


// ====================================================================== //
// addr:      00673ec8
// name:      GetGUIValue
// signature: DWS-native: function GetGUIValue(const key: String): String
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIValue(const key: String): String */

char * __stdcall GetGUIValue(char *key)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(iVar1 + 0x2c0),in_stack_00000008,key);
  return pcVar2;
}


// ====================================================================== //
// addr:      00674004
// name:      GetGUIValueInd
// signature: DWS-native: function GetGUIValueInd(index: Integer): String
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIValueInd(index: Integer): String */

char * __stdcall GetGUIValueInd(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00864210(*(undefined4 *)(iVar1 + 0x2c0),in_stack_00000008,index);
  return pcVar2;
}


// ====================================================================== //
// addr:      00676a60
// name:      GetGUIVisibleStretchBrushVisualizer
// signature: DWS-native: function GetGUIVisibleStretchBrushVisualizer(): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00742070, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIVisibleStretchBrushVisualizer(): Boolean */

bool __stdcall GetGUIVisibleStretchBrushVisualizer(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return (bool)*(undefined1 *)(iVar1 + 100);
}


// ====================================================================== //
// addr:      00677a40
// name:      GetGUIWrappedTextByFont
// signature: DWS-native: function GetGUIWrappedTextByFont(const fontname: String; const text: String; width: Integer): String
// body_size: 157
// callers (0): (none)
// callees (8): FUN_00405454, FUN_0053cbac, FUN_0053f200, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIWrappedTextByFont(const fontname: String; const text: String; width:
   Integer): String */

char * __stdcall GetGUIWrappedTextByFont(char *fontname,char *text,int width)

{
  char *pcVar1;
  int iVar2;
  undefined4 uVar3;
  int in_stack_00000010;
  float fVar4;
  
  pcVar1 = (char *)FUN_00405454(fontname,width);
  if ((width != 0) && (0 < in_stack_00000010)) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = FUN_005a4734(*(undefined4 *)(iVar2 + 0x26c),text);
    if (iVar2 == 0) {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x100),text);
      pcVar1 = (char *)0x0;
      if (iVar2 != 0) {
        fVar4 = (float)in_stack_00000010;
        uVar3 = FUN_005a4e78(iVar2);
        pcVar1 = (char *)FUN_0053f200(uVar3,width,0xd,fontname,fVar4);
      }
    }
    else {
      pcVar1 = (char *)FUN_0053cbac(*(undefined4 *)(iVar2 + 0xc),width,in_stack_00000010,fontname,0)
      ;
    }
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0067ccc8
// name:      GetGUIWrappedTextFormatByFont
// signature: DWS-native: function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer): String
// body_size: 157
// callers (0): (none)
// callees (8): FUN_00405454, FUN_0053cbac, FUN_0053f200, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer):
   String */

char * __stdcall GetGUIWrappedTextFormatByFont(char *fontname,char *text,int width)

{
  char *pcVar1;
  int iVar2;
  undefined4 uVar3;
  int in_stack_00000010;
  float fVar4;
  
  pcVar1 = (char *)FUN_00405454(fontname,width);
  if ((width != 0) && (0 < in_stack_00000010)) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = FUN_005a4734(*(undefined4 *)(iVar2 + 0x26c),text);
    if (iVar2 == 0) {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x100),text);
      pcVar1 = (char *)0x0;
      if (iVar2 != 0) {
        fVar4 = (float)in_stack_00000010;
        uVar3 = FUN_005a4e78(iVar2);
        pcVar1 = (char *)FUN_0053f200(uVar3,width,0xd,fontname,fVar4);
      }
    }
    else {
      pcVar1 = (char *)FUN_0053cbac(*(undefined4 *)(iVar2 + 0xc),width,in_stack_00000010,fontname,1)
      ;
    }
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      00677ae0
// name:      GetGUIWrappedWideTextByFont
// signature: DWS-native: procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width: Integer)
// body_size: 268
// callers (0): (none)
// callees (13): FUN_00405424, FUN_00405688, FUN_00405b48, FUN_00405b84, FUN_00405cf8, FUN_004a6e54, FUN_0053cbac, FUN_0053f3dc, ... +5 more
// ====================================================================== //


/* DWS-native: procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width:
   Integer) */

void __stdcall GetGUIWrappedWideTextByFont(char *fontname,int arg,int width)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 extraout_var;
  int *in_FS_OFFSET;
  undefined4 *in_stack_ffffffcc;
  undefined4 uVar4;
  float fVar5;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_28 = &LAB_00677bec;
  puStack_2c = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_2c;
  iVar2 = FUN_004a6e54(arg,0,0xff);
  if (0 < width) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_005a4734(*(undefined4 *)(iVar3 + 0x26c),fontname);
    if (iVar3 == 0) {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x100),fontname
                          );
      if (iVar3 != 0) {
        fVar5 = (float)width;
        in_stack_ffffffcc = &local_10;
        uVar4 = FUN_005a4e78(iVar3);
        FUN_0053f3dc(uVar4,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4),CONCAT22(extraout_var,0xd),
                     in_stack_ffffffcc,fVar5);
        FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_10);
      }
    }
    else {
      uVar4 = 0;
      in_stack_ffffffcc = &local_8;
      FUN_00405688(&local_c,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4));
      FUN_0053cbac(*(undefined4 *)(iVar3 + 0xc),local_c,width,in_stack_ffffffcc,uVar4);
      FUN_00405cf8(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
    }
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = (int)in_stack_ffffffcc;
  puStack_2c = &LAB_00677bf3;
  FUN_00405b48(&local_10,in_stack_ffffffcc,puVar1);
  FUN_00405424(&local_c,2);
  return;
}


// ====================================================================== //
// addr:      0067cd68
// name:      GetGUIWrappedWideTextFormatByFont
// signature: DWS-native: procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width: Integer)
// body_size: 268
// callers (0): (none)
// callees (13): FUN_00405424, FUN_00405688, FUN_00405b48, FUN_00405b84, FUN_00405cf8, FUN_004a6e54, FUN_0053cbac, FUN_0053f3dc, ... +5 more
// ====================================================================== //


/* DWS-native: procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width:
   Integer) */

void __stdcall GetGUIWrappedWideTextFormatByFont(char *fontname,int arg,int width)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 extraout_var;
  int *in_FS_OFFSET;
  undefined4 *in_stack_ffffffcc;
  undefined4 uVar4;
  float fVar5;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_28 = &LAB_0067ce74;
  puStack_2c = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_2c;
  iVar2 = FUN_004a6e54(arg,0,0xff);
  if (0 < width) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_005a4734(*(undefined4 *)(iVar3 + 0x26c),fontname);
    if (iVar3 == 0) {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x100),fontname
                          );
      if (iVar3 != 0) {
        fVar5 = (float)width;
        in_stack_ffffffcc = &local_10;
        uVar4 = FUN_005a4e78(iVar3);
        FUN_0053f3dc(uVar4,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4),CONCAT22(extraout_var,0xd),
                     in_stack_ffffffcc,fVar5);
        FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_10);
      }
    }
    else {
      uVar4 = 1;
      in_stack_ffffffcc = &local_8;
      FUN_00405688(&local_c,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4));
      FUN_0053cbac(*(undefined4 *)(iVar3 + 0xc),local_c,width,in_stack_ffffffcc,uVar4);
      FUN_00405cf8(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
    }
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = (int)in_stack_ffffffcc;
  puStack_2c = &LAB_0067ce7b;
  FUN_00405b48(&local_10,in_stack_ffffffcc,puVar1);
  FUN_00405424(&local_c,2);
  return;
}


// ====================================================================== //
// addr:      00676870
// name:      IsGUIShortcutPressed
// signature: DWS-native: function IsGUIShortcutPressed(const name: String): Boolean
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770440, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsGUIShortcutPressed(const name: String): Boolean */

bool __stdcall IsGUIShortcutPressed(char *name)

{
  int iVar1;
  undefined4 uVar2;
  bool bVar3;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00770440(uVar2,name);
  if (iVar1 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = *(char *)(iVar1 + 0x20) == '\x01';
  }
  return bVar3;
}


// ====================================================================== //
// addr:      00676f2c
// name:      SetGUIAllowDrag
// signature: DWS-native: procedure SetGUIAllowDrag(index: Integer; drag: Boolean)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIAllowDrag(index: Integer; drag: Boolean) */

void __stdcall SetGUIAllowDrag(int index,bool drag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    if (drag) {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) | 8;
    }
    else {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) & 0xf7;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676f78
// name:      SetGUIAllowEvents
// signature: DWS-native: procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean)
// body_size: 164
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus:
   Boolean) */

void __stdcall SetGUIAllowEvents(int index,bool mouse,bool keyboard,bool focus)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    if (mouse) {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) | 1;
    }
    else {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) & 0xfe;
    }
    if (keyboard) {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) | 2;
    }
    else {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) & 0xfd;
    }
    if (focus) {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) | 4;
    }
    else {
      *(byte *)(iVar2 + 0x170) = *(byte *)(iVar2 + 0x170) & 0xfb;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00677080
// name:      SetGUIAllowMouseButtons
// signature: DWS-native: procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean)
// body_size: 108
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle:
   Boolean) */

void __stdcall SetGUIAllowMouseButtons(int index,bool btnleft,bool btnright,bool btnmiddle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(undefined1 *)(iVar2 + 0x171) = 0;
    if (btnleft) {
      *(byte *)(iVar2 + 0x171) = *(byte *)(iVar2 + 0x171) | 1;
    }
    if (btnright) {
      *(byte *)(iVar2 + 0x171) = *(byte *)(iVar2 + 0x171) | 2;
    }
    if (btnmiddle) {
      *(byte *)(iVar2 + 0x171) = *(byte *)(iVar2 + 0x171) | 4;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00674150
// name:      SetGUIBaseControlVisible
// signature: DWS-native: procedure SetGUIBaseControlVisible(visible: Boolean)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIBaseControlVisible(visible: Boolean) */

void __stdcall SetGUIBaseControlVisible(bool visible)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  return;
}


// ====================================================================== //
// addr:      00673fb4
// name:      SetGUIBoolValue
// signature: DWS-native: procedure SetGUIBoolValue(const key: String; value: Boolean)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIBoolValue(const key: String; value: Boolean) */

void __stdcall SetGUIBoolValue(char *key,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_008641d8(*(undefined4 *)(iVar1 + 0x2c0),key,value);
  return;
}


// ====================================================================== //
// addr:      006740f0
// name:      SetGUIBoolValueInd
// signature: DWS-native: procedure SetGUIBoolValueInd(index: Integer; value: Boolean)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetGUIBoolValueInd(int index,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0086444c(*(undefined4 *)(iVar1 + 0x2c0),index,value);
  return;
}


// ====================================================================== //
// addr:      00678760
// name:      SetGUICameraControl
// signature: DWS-native: procedure SetGUICameraControl(index: Integer)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUICameraControl(index: Integer) */

void __stdcall SetGUICameraControl(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007061c8(uVar1,index);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  *(undefined4 *)(iVar2 + 0x2ac) = uVar1;
  return;
}


// ====================================================================== //
// addr:      00676bec
// name:      SetGUIClickStretchLogicByIndex
// signature: DWS-native: procedure SetGUIClickStretchLogicByIndex(logicindex: Integer)
// body_size: 444
// callers (0): (none)
// callees (3): FUN_007424fc, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetGUIClickStretchLogicByIndex(logicindex: Integer) */

void __stdcall SetGUIClickStretchLogicByIndex(int logicindex)

{
  undefined4 uVar1;
  int iVar2;
  
  switch(logicindex) {
  default:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x74);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 1:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x5c);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 2:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 100);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 3:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x4c);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 4:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x54);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 5:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x60);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 6:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x68);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 7:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x50);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 8:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x58);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 9:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x70);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 10:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x78);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
    break;
  case 0xb:
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    uVar1 = *(undefined4 *)(iVar2 + 0x7c);
    iVar2 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      0067e0c4
// name:      SetGUIClipboardAsText
// signature: DWS-native: procedure SetGUIClipboardAsText(const v: String)
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00446368, FUN_004467d4
// ====================================================================== //


/* DWS-native: procedure SetGUIClipboardAsText(const v: String) */

void __stdcall SetGUIClipboardAsText(char *v)

{
  undefined4 uVar1;
  
  uVar1 = FUN_004467d4();
  FUN_00446368(uVar1,v);
  return;
}


// ====================================================================== //
// addr:      0067a068
// name:      SetGUIComboBoxDropDown
// signature: DWS-native: procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean)
// body_size: 67
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005f629c, FUN_005f62c0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean) */

void __stdcall SetGUIComboBoxDropDown(int index,bool adropdown)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      if (adropdown) {
        FUN_005f62c0(iVar3);
      }
      else {
        FUN_005f629c(iVar3);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675664
// name:      SetGUICursorByIndex
// signature: DWS-native: procedure SetGUICursorByIndex(cursor: Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUICursorByIndex(cursor: Integer) */

void __stdcall SetGUICursorByIndex(int cursor)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(iVar1 + 0xb0) = cursor;
  return;
}


// ====================================================================== //
// addr:      0067560c
// name:      SetGUICursorByName
// signature: DWS-native: procedure SetGUICursorByName(const cursor: String)
// body_size: 85
// callers (0): (none)
// callees (3): FUN_005a6908, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUICursorByName(const cursor: String) */

void __stdcall SetGUICursorByName(char *cursor)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005a6908(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xf0),cursor);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
    *(undefined4 *)(iVar1 + 0xb0) = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
    *(undefined4 *)(iVar2 + 0xb0) = *(undefined4 *)(iVar1 + 0xc);
  }
  return;
}


// ====================================================================== //
// addr:      00675780
// name:      SetGUIDirectCursorByIndex
// signature: DWS-native: procedure SetGUIDirectCursorByIndex(value: Integer)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_005a6b60, FUN_00710248, FUN_007174b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIDirectCursorByIndex(value: Integer) */

void __stdcall SetGUIDirectCursorByIndex(int value)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(iVar1 + 0xb0) = value;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007174b4(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005a6b60(uVar2,value);
  return;
}


// ====================================================================== //
// addr:      00675704
// name:      SetGUIDirectCursorByName
// signature: DWS-native: procedure SetGUIDirectCursorByName(const value: String)
// body_size: 124
// callers (0): (none)
// callees (5): FUN_005a6908, FUN_005a6b60, FUN_00710248, FUN_007174b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIDirectCursorByName(const value: String) */

void __stdcall SetGUIDirectCursorByName(char *value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_005a6908(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0xf0),value);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
    *(undefined4 *)(iVar2 + 0xb0) = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    *(undefined4 *)(iVar3 + 0xb0) = *(undefined4 *)(iVar2 + 0xc);
  }
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = *(undefined4 *)(iVar2 + 0xb0);
  iVar2 = GetDMScriptRoot();
  uVar4 = FUN_007174b4(*(undefined4 *)(iVar2 + 0x4c));
  FUN_005a6b60(uVar4,uVar1);
  return;
}


// ====================================================================== //
// addr:      00673f3c
// name:      SetGUIFloatValue
// signature: DWS-native: procedure SetGUIFloatValue(const key: String; value: Float)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIFloatValue(const key: String; value: Float) */

void __stdcall SetGUIFloatValue(char *key,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00864040(*(undefined4 *)(iVar1 + 0x2c0),key,extraout_ECX,value);
  return;
}


// ====================================================================== //
// addr:      006740a4
// name:      SetGUIFloatValueInd
// signature: DWS-native: procedure SetGUIFloatValueInd(index: Integer; value: Float)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIFloatValueInd(index: Integer; value: Float) */

void __stdcall SetGUIFloatValueInd(int index,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0086429c(*(undefined4 *)(iVar1 + 0x2c0),index,extraout_ECX,value);
  return;
}


// ====================================================================== //
// addr:      00677928
// name:      SetGUIFontCharOffsetX
// signature: DWS-native: procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer)
// body_size: 105
// callers (0): (none)
// callees (6): FUN_0053c32c, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer) */

void __stdcall SetGUIFontCharOffsetX(char *fontname,int ch,int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 != 0) {
      iVar1 = FUN_005a4e78(iVar1);
      *(float *)(iVar1 + 0xfc) = (float)val;
    }
  }
  else {
    FUN_0053c32c(*(undefined4 *)(iVar1 + 0xc),ch,val);
  }
  return;
}


// ====================================================================== //
// addr:      00677a0c
// name:      SetGUIFontCharWidth
// signature: DWS-native: procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer)
// body_size: 52
// callers (0): (none)
// callees (4): FUN_0053c354, FUN_005a4734, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer) */

void __stdcall SetGUIFontCharWidth(char *fontname,int ch,int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 != 0) {
    FUN_0053c354(*(undefined4 *)(iVar1 + 0xc),ch,val);
  }
  return;
}


// ====================================================================== //
// addr:      0067de34
// name:      SetGUIFontCollectionFileName
// signature: DWS-native: procedure SetGUIFontCollectionFileName(const val: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00753914, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIFontCollectionFileName(const val: String) */

void __stdcall SetGUIFontCollectionFileName(char *val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00753914(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),val);
  return;
}


// ====================================================================== //
// addr:      0067c630
// name:      SetGUIHintWaitDelay
// signature: DWS-native: procedure SetGUIHintWaitDelay(const val: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIHintWaitDelay(const val: Float) */

void __stdcall SetGUIHintWaitDelay(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x290) = val;
  return;
}


// ====================================================================== //
// addr:      00673ef0
// name:      SetGUIIntValue
// signature: DWS-native: procedure SetGUIIntValue(const key: String; value: Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIIntValue(const key: String; value: Integer) */

void __stdcall SetGUIIntValue(char *key,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_008640f4(*(undefined4 *)(iVar1 + 0x2c0),key,value);
  return;
}


// ====================================================================== //
// addr:      00674050
// name:      SetGUIIntValueInd
// signature: DWS-native: procedure SetGUIIntValueInd(index: Integer; value: Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIIntValueInd(index: Integer; value: Integer) */

void __stdcall SetGUIIntValueInd(int index,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00864350(*(undefined4 *)(iVar1 + 0x2c0),index,value);
  return;
}


// ====================================================================== //
// addr:      0067c5f4
// name:      SetGUIKeyDoubleDelay
// signature: DWS-native: procedure SetGUIKeyDoubleDelay(const val: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIKeyDoubleDelay(const val: Float) */

void __stdcall SetGUIKeyDoubleDelay(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x28c) = val;
  return;
}


// ====================================================================== //
// addr:      0067c5b8
// name:      SetGUIKeyRepeatDelay
// signature: DWS-native: procedure SetGUIKeyRepeatDelay(const val: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIKeyRepeatDelay(const val: Float) */

void __stdcall SetGUIKeyRepeatDelay(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x288) = val;
  return;
}


// ====================================================================== //
// addr:      006763c0
// name:      SetGUILoadProgressBarActiveIndex
// signature: DWS-native: procedure SetGUILoadProgressBarActiveIndex(index: Integer)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUILoadProgressBarActiveIndex(index: Integer) */

void __stdcall SetGUILoadProgressBarActiveIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x5c) = index;
  return;
}


// ====================================================================== //
// addr:      006763d8
// name:      SetGUILoadProgressBarActiveName
// signature: DWS-native: procedure SetGUILoadProgressBarActiveName(const name: String)
// body_size: 50
// callers (0): (none)
// callees (2): FUN_005dcc24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUILoadProgressBarActiveName(const name: String) */

void __stdcall SetGUILoadProgressBarActiveName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005dcc24(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x108),name);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x5c) = uVar2;
  return;
}


// ====================================================================== //
// addr:      00676378
// name:      SetGUIMinimapZoom
// signature: DWS-native: procedure SetGUIMinimapZoom(zoom: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMinimapZoom(zoom: Float) */

void __stdcall SetGUIMinimapZoom(float zoom)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0x11c) + 0x210) = zoom;
  return;
}


// ====================================================================== //
// addr:      0067a828
// name:      SetGUIPageControlActivePage
// signature: DWS-native: procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer)
// body_size: 92
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6af0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer) */

void __stdcall SetGUIPageControlActivePage(int aindex,int apageindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar2,apageindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f67f8), cVar1 != '\0')) {
    if ((iVar4 != 0) && (cVar1 = FUN_0040470c(iVar4,&PTR_FUN_005f65e8), cVar1 == '\0')) {
      return;
    }
    FUN_005f6af0(iVar3,iVar4);
  }
  return;
}


// ====================================================================== //
// addr:      0067a7f0
// name:      SetGUIPageControlActivePageByName
// signature: DWS-native: procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6b10, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)
    */

void __stdcall SetGUIPageControlActivePageByName(int aindex,char *spagename)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f67f8);
    if (cVar1 != '\0') {
      FUN_005f6b10(iVar3,spagename);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067b714
// name:      SetGUIPlayerByHandle
// signature: DWS-native: procedure SetGUIPlayerByHandle(plhandle: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00740878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIPlayerByHandle(plhandle: Integer) */

void __stdcall SetGUIPlayerByHandle(int plhandle)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00740878(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),plhandle);
  return;
}


// ====================================================================== //
// addr:      0067640c
// name:      SetGUISaveProgressBarActiveIndex
// signature: DWS-native: procedure SetGUISaveProgressBarActiveIndex(index: Integer)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUISaveProgressBarActiveIndex(index: Integer) */

void __stdcall SetGUISaveProgressBarActiveIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x60) = index;
  return;
}


// ====================================================================== //
// addr:      00676424
// name:      SetGUISaveProgressBarActiveName
// signature: DWS-native: procedure SetGUISaveProgressBarActiveName(const name: String)
// body_size: 50
// callers (0): (none)
// callees (2): FUN_005dcc24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUISaveProgressBarActiveName(const name: String) */

void __stdcall SetGUISaveProgressBarActiveName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005dcc24(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x108),name);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x60) = uVar2;
  return;
}


// ====================================================================== //
// addr:      00675848
// name:      SetGUISelectionEnable
// signature: DWS-native: procedure SetGUISelectionEnable(enable: Boolean)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetGUISelectionEnable(enable: Boolean) */

void __stdcall SetGUISelectionEnable(bool enable)

{
  return;
}


// ====================================================================== //
// addr:      00676a90
// name:      SetGUIStretchBrushRenderAddMode
// signature: DWS-native: procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00742070, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean) */

void __stdcall SetGUIStretchBrushRenderAddMode(bool bvalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  *(bool *)(iVar1 + 0x10c) = bvalue;
  return;
}


// ====================================================================== //
// addr:      00673ea0
// name:      SetGUIValue
// signature: DWS-native: procedure SetGUIValue(const key: String; const value: String)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIValue(const key: String; const value: String) */

void __stdcall SetGUIValue(char *key,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00863fd0(*(undefined4 *)(iVar1 + 0x2c0),key,value);
  return;
}


// ====================================================================== //
// addr:      00673fdc
// name:      SetGUIValueInd
// signature: DWS-native: procedure SetGUIValueInd(index: Integer; const value: String)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIValueInd(index: Integer; const value: String) */

void __stdcall SetGUIValueInd(int index,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0086422c(*(undefined4 *)(iVar1 + 0x2c0),index,value);
  return;
}


// ====================================================================== //
// addr:      00676a74
// name:      SetGUIVisibleStretchBrushRender
// signature: DWS-native: procedure SetGUIVisibleStretchBrushRender(brender: Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIVisibleStretchBrushRender(brender: Boolean) */

void __stdcall SetGUIVisibleStretchBrushRender(bool brender)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x136) = brender;
  return;
}


// ====================================================================== //
// addr:      006769d0
// name:      SetGUIVisibleStretchBrushVisualizer
// signature: DWS-native: procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)
// body_size: 143
// callers (0): (none)
// callees (8): FUN_00706180, FUN_007415a0, FUN_00742070, FUN_00742a2c, FUN_00795ccc, FUN_00795d20, FUN_00795e18, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)
    */

void __stdcall SetGUIVisibleStretchBrushVisualizer(int plhandle,bool busetarget)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_007415a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),2);
  if (cVar1 == '\0') {
    uVar3 = GetDMScriptRoot();
    iVar2 = FUN_00706180(uVar3,plhandle);
    if (iVar2 == 0) {
      iVar4 = GetDMScriptRoot();
      uVar3 = FUN_00742070(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x68));
      FUN_00795ccc(uVar3,0);
    }
    else {
      iVar4 = GetDMScriptRoot();
      FUN_00742070(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x68));
      FUN_00795d20();
    }
    iVar4 = GetDMScriptRoot();
    FUN_00742a2c(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x68),busetarget);
    if (iVar2 != 0) {
      iVar4 = GetDMScriptRoot();
      uVar3 = FUN_00742070(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x68));
      FUN_00795e18(uVar3,*(undefined4 *)(iVar2 + 0x48));
    }
  }
  return;
}


