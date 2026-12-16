// =============================================================== //
// Bucket: gui/_misc
// Functions: 129
// =============================================================== //
//
// Table of contents:
//   GUIBaseControlClear                                          @ 0067416c  body=37, c=0/3
//   GUIBuildRestrictPlayerDataViewerZones                        @ 0067b91c  body=31, c=0/3
//   GUICountDelayStates                                          @ 0067ca00  body=19, c=0/3
//   GUIDataViewerZonePointListAdd                                @ 0067bbf0  body=61, c=0/4
//   GUIDataViewerZonePointListClear                              @ 0067bbbc  body=52, c=0/4
//   GUIDeleteDataViewerZone                                      @ 0067bb48  body=49, c=0/4
//   GUIDeleteGroupDataViewer                                     @ 00678d64  body=60, c=0/4
//   GUIDeleteGroupDataViewerCurrentSelection                     @ 006790f8  body=84, c=0/4
//   GUIDeleteGroupDataViewerFixed                                @ 00678e28  body=98, c=0/5
//   GUIDeleteGroupDataViewerZone                                 @ 00678f6c  body=65, c=0/5
//   GUIDeletePlayerDataViewerZone                                @ 0067b84c  body=101, c=0/5
//   GUIDirectCursorUpdate                                        @ 00675834  body=19, c=0/3
//   GUIEvaluateDelayStates                                       @ 0067ca30  body=19, c=0/3
//   GUIExecuteState                                              @ 00674118  body=34, c=0/3
//   GUIFindDelayState                                            @ 0067ca14  body=28, c=0/3
//   GUIFullClearGroupDataViewer                                  @ 00678f14  body=25, c=0/3
//   GUIInternalMouseEnter                                        @ 0067caa4  body=80, c=0/4
//   GUIInvalidateChildrenPositions                               @ 006788c0  body=49, c=0/4
//   GUIInvalidateParentPositions                                 @ 006788f4  body=29, c=0/3
//   GUIInvokeMouseMove                                           @ 0067c6ec  body=16, c=0/1
//   GUIIsEventAccepted                                           @ 0067dc38  body=52, c=0/4
//   GUILoadTextures                                              @ 0067c6a0  body=23, c=0/2
//   GUIMouseMove                                                 @ 0067c6fc  body=218, c=0/6
//   GUIPageControlRemovePage                                     @ 0067a780  body=55, c=0/4
//   GUIPrepareLoad                                               @ 0067c56c  body=31, c=0/3
//   GUIReloadTextures                                            @ 0067c6d0  body=26, c=0/2
//   GUIRemoveDelayState                                          @ 0067c9d0  body=28, c=0/3
//   GUIResetFonts                                                @ 0067de50  body=21, c=0/3
//   GUISetupDataViewerZone                                       @ 0067bc30  body=131, c=0/2
//   GUISetupElementFromCollection                                @ 00676990  body=61, c=0/4
//   GUISetupElementFromFile                                      @ 00676958  body=55, c=0/4
//   GUIShowCursor                                                @ 0067de68  body=15, c=0/1
//   GUIStoreElementToFile                                        @ 00676920  body=55, c=0/4
//   GUITestElementUnderMouse                                     @ 0067caf8  body=19, c=0/3
//   GUIUnloadTextures                                            @ 0067c6b8  body=23, c=0/2
//   GUIUpdateElementUnderMouse                                   @ 0067cb0c  body=19, c=0/3
//   GUIUpdateKeys                                                @ 006754b4  body=11, c=0/1
//   GUIUpdateKeysUpState                                         @ 006754c0  body=11, c=0/1
//   GetGUIAllowEvents                                            @ 00677028  body=86, c=0/2
//   GetGUIBaseControlVisible                                     @ 0067413c  body=17, c=0/2
//   GetGUIBoolValue                                              @ 00673f90  body=34, c=0/3
//   GetGUIBoolValueInd                                           @ 006740cc  body=34, c=0/3
//   GetGUIClickStretchLogicIndex                                 @ 00676dd8  body=339, c=0/2
//   GetGUIClipboardAsText                                        @ 0067e0b0  body=20, c=0/2
//   GetGUIComboBoxCurrent                                        @ 0067a384  body=6, c=0/1
//   GetGUIComboBoxDropDown                                       @ 0067a0ac  body=56, c=0/4
//   GetGUIComboBoxListBoxHandle                                  @ 0067a23c  body=78, c=0/3
//   GetGUICursorByIndex                                          @ 006756f0  body=20, c=0/2
//   GetGUICursorByName                                           @ 00675684  body=87, c=0/4
//   GetGUICursorIndexByName                                      @ 0067c58c  body=44, c=0/2
//   GetGUIDeltaTime                                              @ 0067afb4  body=24, c=0/1
//   GetGUIDirectCursorByIndex                                    @ 00675820  body=20, c=0/2
//   GetGUIDirectCursorByName                                     @ 006757b4  body=87, c=0/4
//   GetGUIFloatValue                                             @ 00673f64  body=43, c=0/3
//   GetGUIFloatValueInd                                          @ 00674078  body=43, c=0/3
//   GetGUIFocusedElementHandle                                   @ 00678894  body=6, c=0/1
//   GetGUIFontCharOffsetX                                        @ 006778b8  body=111, c=0/7
//   GetGUIFontCharWidth                                          @ 00677994  body=120, c=0/8
//   GetGUIFontCollectionFileName                                 @ 0067de14  body=32, c=0/2
//   GetGUIHintWaitDelay                                          @ 0067c650  body=28, c=0/2
//   GetGUIIntValue                                               @ 00673f18  body=34, c=0/3
//   GetGUIIntValueInd                                            @ 0067402c  body=34, c=0/3
//   GetGUIKeyDoubleDelay                                         @ 0067c614  body=28, c=0/2
//   GetGUIKeyRepeatDelay                                         @ 0067c5d8  body=28, c=0/2
//   GetGUILoadProgressBarActiveIndex                             @ 00676498  body=15, c=0/1
//   GetGUILoadProgressBarActiveName                              @ 006764a8  body=48, c=0/2
//   GetGUIMinimapUnderMouse                                      @ 0067883c  body=31, c=0/3
//   GetGUIMinimapZoom                                            @ 0067639c  body=34, c=0/2
//   GetGUIPageControlActivePage                                  @ 0067a7b8  body=56, c=0/4
//   GetGUIPageControlAddNewPage                                  @ 0067a738  body=69, c=0/4
//   GetGUIPreviousMouseCoord                                     @ 0067878c  body=42, c=0/2
//   GetGUISaveProgressBarActiveIndex                             @ 00676458  body=15, c=0/1
//   GetGUISaveProgressBarActiveName                              @ 00676468  body=48, c=0/2
//   GetGUISelectionEnable                                        @ 00675850  body=3, c=0/0
//   GetGUIShiftStateAlt                                          @ 00675400  body=26, c=0/1
//   GetGUIShiftStateCtrl                                         @ 0067541c  body=26, c=0/1
//   GetGUIShiftStateDouble                                       @ 006753c8  body=26, c=0/1
//   GetGUIShiftStateLeft                                         @ 00675374  body=26, c=0/1
//   GetGUIShiftStateMiddle                                       @ 006753ac  body=26, c=0/1
//   GetGUIShiftStateRight                                        @ 00675390  body=26, c=0/1
//   GetGUIShiftStateShift                                        @ 006753e4  body=26, c=0/1
//   GetGUITextureHeight                                          @ 0067c894  body=188, c=0/9
//   GetGUITextureWidth                                           @ 0067c7d8  body=188, c=0/9
//   GetGUIValue                                                  @ 00673ec8  body=37, c=0/3
//   GetGUIValueInd                                               @ 00674004  body=37, c=0/3
//   GetGUIVisibleStretchBrushVisualizer                          @ 00676a60  body=20, c=0/2
//   GetGUIWrappedTextByFont                                      @ 00677a40  body=157, c=0/8
//   GetGUIWrappedTextFormatByFont                                @ 0067ccc8  body=157, c=0/8
//   GetGUIWrappedWideTextByFont                                  @ 00677ae0  body=268, c=0/13
//   GetGUIWrappedWideTextFormatByFont                            @ 0067cd68  body=268, c=0/13
//   IsGUIShortcutPressed                                         @ 00676870  body=43, c=0/3
//   SetGUIAllowDrag                                              @ 00676f2c  body=72, c=0/2
//   SetGUIAllowEvents                                            @ 00676f78  body=164, c=0/2
//   SetGUIAllowMouseButtons                                      @ 00677080  body=108, c=0/2
//   SetGUIBaseControlVisible                                     @ 00674150  body=28, c=0/2
//   SetGUIBoolValue                                              @ 00673fb4  body=37, c=0/3
//   SetGUIBoolValueInd                                           @ 006740f0  body=37, c=0/3
//   SetGUICameraControl                                          @ 00678760  body=43, c=0/3
//   SetGUIClickStretchLogicByIndex                               @ 00676bec  body=444, c=0/3
//   SetGUIClipboardAsText                                        @ 0067e0c4  body=20, c=0/2
//   SetGUIComboBoxDropDown                                       @ 0067a068  body=67, c=0/5
//   SetGUICursorByIndex                                          @ 00675664  body=29, c=0/2
//   SetGUICursorByName                                           @ 0067560c  body=85, c=0/3
//   SetGUIDirectCursorByIndex                                    @ 00675780  body=51, c=0/4
//   SetGUIDirectCursorByName                                     @ 00675704  body=124, c=0/5
//   SetGUIFloatValue                                             @ 00673f3c  body=37, c=0/3
//   SetGUIFloatValueInd                                          @ 006740a4  body=37, c=0/3
//   SetGUIFontCharOffsetX                                        @ 00677928  body=105, c=0/6
//   SetGUIFontCharWidth                                          @ 00677a0c  body=52, c=0/4
//   SetGUIFontCollectionFileName                                 @ 0067de34  body=26, c=0/2
//   SetGUIHintWaitDelay                                          @ 0067c630  body=29, c=0/2
//   SetGUIIntValue                                               @ 00673ef0  body=37, c=0/3
//   SetGUIIntValueInd                                            @ 00674050  body=37, c=0/3
//   SetGUIKeyDoubleDelay                                         @ 0067c5f4  body=29, c=0/2
//   SetGUIKeyRepeatDelay                                         @ 0067c5b8  body=29, c=0/2
//   SetGUILoadProgressBarActiveIndex                             @ 006763c0  body=24, c=0/1
//   SetGUILoadProgressBarActiveName                              @ 006763d8  body=50, c=0/2
//   SetGUIMinimapZoom                                            @ 00676378  body=35, c=0/2
//   SetGUIPageControlActivePage                                  @ 0067a828  body=92, c=0/4
//   SetGUIPageControlActivePageByName                            @ 0067a7f0  body=55, c=0/4
//   SetGUIPlayerByHandle                                         @ 0067b714  body=26, c=0/2
//   SetGUISaveProgressBarActiveIndex                             @ 0067640c  body=24, c=0/1
//   SetGUISaveProgressBarActiveName                              @ 00676424  body=50, c=0/2
//   SetGUISelectionEnable                                        @ 00675848  body=7, c=0/0
//   SetGUIStretchBrushRenderAddMode                              @ 00676a90  body=32, c=0/2
//   SetGUIValue                                                  @ 00673ea0  body=37, c=0/3
//   SetGUIValueInd                                               @ 00673fdc  body=37, c=0/3
//   SetGUIVisibleStretchBrushRender                              @ 00676a74  body=27, c=0/1
//   SetGUIVisibleStretchBrushVisualizer                          @ 006769d0  body=143, c=0/8
//
// =============================================================== //

// --- GUIBaseControlClear  @0067416c  body=37  c=0/3 ---
//   callees: FUN_0076fd10, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIBaseControlClear() */

void __stdcall GUIBaseControlClear(void)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetGUIRoot((undefined *)pDVar1->submanager);
  (**(code **)(*piVar2 + 0x78))();
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076fd10();
  return;
}


// --- GUIBuildRestrictPlayerDataViewerZones  @0067b91c  body=31  c=0/3 ---
//   callees: FUN_005d957c, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIBuildRestrictPlayerDataViewerZones */

void __stdcall GUIBuildRestrictPlayerDataViewerZones(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_005d957c(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8));
  return;
}


// --- GUICountDelayStates  @0067ca00  body=19  c=0/3 ---
//   callees: FUN_00770ddc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUICountDelayStates: Integer */

int __stdcall GUICountDelayStates(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  iVar2 = FUN_00770ddc();
  return iVar2;
}


// --- GUIDataViewerZonePointListAdd  @0067bbf0  body=61  c=0/4 ---
//   callees: FUN_004a9d04, FUN_005d9008, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float) */

void __stdcall GUIDataViewerZonePointListAdd(int cindex,float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  iVar3 = FUN_005d9008(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8),cindex);
  if (iVar3 != 0) {
    FUN_004a9d04(*(undefined4 *)(iVar3 + 0x30));
  }
  return;
}


// --- GUIDataViewerZonePointListClear  @0067bbbc  body=52  c=0/4 ---
//   callees: FUN_004a96c4, FUN_005d9008, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIDataViewerZonePointListClear(cindex: Integer) */

void __stdcall GUIDataViewerZonePointListClear(int cindex)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  iVar3 = FUN_005d9008(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8),cindex);
  if (iVar3 != 0) {
    FUN_004a96c4(*(undefined4 *)(iVar3 + 0x30));
  }
  return;
}


// --- GUIDeleteDataViewerZone  @0067bb48  body=49  c=0/4 ---
//   callees: FUN_005d9008, GetDMScriptRoot, GetUIRootManager, _TObject_Free


/* DWS-native: procedure GUIDeleteDataViewerZone(cindex: Integer) */

void __stdcall GUIDeleteDataViewerZone(int cindex)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  puVar2 = (undefined *)FUN_005d9008(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8),cindex);
  if (puVar2 != (undefined *)0x0) {
    _TObject_Free(puVar2);
  }
  return;
}


// --- GUIDeleteGroupDataViewer  @00678d64  body=60  c=0/4 ---
//   callees: FUN_005d70d0, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIDeleteGroupDataViewer(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewer(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d70d0(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xa4),puVar2);
  }
  return;
}


// --- GUIDeleteGroupDataViewerCurrentSelection  @006790f8  body=84  c=0/4 ---
//   callees: FUN_005d89a0, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewerCurrentSelection(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
  if (*(int *)(*(int *)(puVar3 + 0xe8) + 0xf8) != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d89a0(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xf8),puVar2);
  }
  return;
}


// --- GUIDeleteGroupDataViewerFixed  @00678e28  body=98  c=0/5 ---
//   callees: FUN_004260dc, FUN_005d715c, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewerFixed(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d715c(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xac),puVar2);
    if (-1 < iVar4) {
      pDVar1 = GetDMScriptRoot();
      puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
      FUN_004260dc(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xac),iVar4);
    }
  }
  return;
}


// --- GUIDeleteGroupDataViewerZone  @00678f6c  body=65  c=0/5 ---
//   callees: FUN_005d7808, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle, _TObject_Free


/* DWS-native: procedure GUIDeleteGroupDataViewerZone(agrhandle:integer) */

void __stdcall GUIDeleteGroupDataViewerZone(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    puVar2 = (undefined *)FUN_005d7808(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb4),puVar2);
    _TObject_Free(puVar2);
  }
  return;
}


// --- GUIDeletePlayerDataViewerZone  @0067b84c  body=101  c=0/5 ---
//   callees: FUN_005d8fd8, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle, _TObject_Free


/* DWS-native: procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer) */

void __stdcall GUIDeletePlayerDataViewerZone(int cplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,cplhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d8fd8(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb8),pTVar2);
    if (iVar4 != 0) {
      pDVar1 = GetDMScriptRoot();
      puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
      puVar3 = (undefined *)FUN_005d8fd8(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb8),pTVar2);
      _TObject_Free(puVar3);
    }
  }
  return;
}


// --- GUIDirectCursorUpdate  @00675834  body=19  c=0/3 ---
//   callees: FUN_005a6ba0, FUN_007174b4, GetDMScriptRoot


/* DWS-native: procedure GUIDirectCursorUpdate */

void __stdcall GUIDirectCursorUpdate(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007174b4(pDVar1->submanager);
  FUN_005a6ba0();
  return;
}


// --- GUIEvaluateDelayStates  @0067ca30  body=19  c=0/3 ---
//   callees: FUN_00770df4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIEvaluateDelayStates */

void __stdcall GUIEvaluateDelayStates(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00770df4();
  return;
}


// --- GUIExecuteState  @00674118  body=34  c=0/3 ---
//   callees: FUN_008638e0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIExecuteState(const state: String) */

void __stdcall GUIExecuteState(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_008638e0(*(undefined4 *)(puVar2 + 0x2c0),state);
  return;
}


// --- GUIFindDelayState  @0067ca14  body=28  c=0/3 ---
//   callees: FUN_00770de8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIFindDelayState(const state: String): Integer */

int __stdcall GUIFindDelayState(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_00770de8(puVar2,state);
  return iVar3;
}


// --- GUIFullClearGroupDataViewer  @00678f14  body=25  c=0/3 ---
//   callees: FUN_005d8460, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIFullClearGroupDataViewer */

void __stdcall GUIFullClearGroupDataViewer(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_005d8460(*(undefined4 *)(puVar2 + 0xe8));
  return;
}


// --- GUIInternalMouseEnter  @0067caa4  body=80  c=0/4 ---
//   callees: FUN_0086aa58, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIInternalMouseEnter(index: Integer) */

void __stdcall GUIInternalMouseEnter(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  uint extraout_EDX;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    uVar4 = *(undefined4 *)(puVar3 + 0x36c);
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_0086aa58(iVar2,extraout_EDX & 0xffffff00,*(undefined4 *)(puVar3 + 0x368),uVar4);
  }
  return;
}


// --- GUIInvalidateChildrenPositions  @006788c0  body=49  c=0/4 ---
//   callees: FUN_008698cc, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIInvalidateChildrenPositions(aindex: Integer) */

void __stdcall GUIInvalidateChildrenPositions(int aindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,aindex);
  if (iVar2 == 0) {
    pDVar1 = GetDMScriptRoot();
    GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_008698cc();
  }
  else {
    FUN_008698cc();
  }
  return;
}


// --- GUIInvalidateParentPositions  @006788f4  body=29  c=0/3 ---
//   callees: FUN_008699dc, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GUIInvalidateParentPositions(aindex: Integer) */

void __stdcall GUIInvalidateParentPositions(int aindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,aindex);
  if (iVar2 != 0) {
    FUN_008699dc();
  }
  return;
}


// --- GUIInvokeMouseMove  @0067c6ec  body=16  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GUIInvokeMouseMove */

void __stdcall GUIInvokeMouseMove(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0x17d = 1;
  return;
}


// --- GUIIsEventAccepted  @0067dc38  body=52  c=0/4 ---
//   callees: FUN_00770fd4, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIIsEventAccepted(index: Integer): Boolean */

bool __stdcall GUIIsEventAccepted(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
    uVar1 = FUN_00770fd4(puVar4,iVar3);
  }
  return (bool)uVar1;
}


// --- GUILoadTextures  @0067c6a0  body=23  c=0/2 ---
//   callees: FUN_0087105c, GetDMScriptRoot


/* DWS-native: procedure GUILoadTextures */

void __stdcall GUILoadTextures(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0087105c(*(undefined4 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x68) + 0x1c));
  return;
}


// --- GUIMouseMove  @0067c6fc  body=218  c=0/6 ---
//   callees: FUN_00423680, FUN_0047a1c4, FUN_0047a1d0, FUN_0048b64c, _System_RoundFloatToInt, mouse_event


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
  dx = _System_RoundFloatToInt();
  FUN_00423680(dx,y,local_14);
  FUN_0048b64c(*(undefined4 *)(*(int *)PTR_DAT_008fc6ac + 0x44),local_14,local_c);
  FUN_0047a1c4(*(undefined4 *)PTR_DAT_008fcd5c);
  dy = _System_RoundFloatToInt();
  mouse_event(0x8001,dx,dy,0,0);
  return;
}


// --- GUIPageControlRemovePage  @0067a780  body=55  c=0/4 ---
//   callees: FUN_005f6ab0, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIPageControlRemovePage(aindex: Integer; const sname: String) */

void __stdcall GUIPageControlRemovePage(int aindex,char *sname)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f67f8);
    if (bVar1) {
      FUN_005f6ab0(obj,sname);
    }
  }
  return;
}


// --- GUIPrepareLoad  @0067c56c  body=31  c=0/3 ---
//   callees: FUN_004bfa1c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIPrepareLoad */

void __stdcall GUIPrepareLoad(void)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int *piVar3;
  
  iVar1 = FUN_004bfa1c();
  if (iVar1 != 0) {
    pDVar2 = GetDMScriptRoot();
    piVar3 = (int *)GetGUIRoot((undefined *)pDVar2->submanager);
    (**(code **)(*piVar3 + 0xe4))();
  }
  return;
}


// --- GUIReloadTextures  @0067c6d0  body=26  c=0/2 ---
//   callees: FUN_004f1a18, GetDMScriptRoot


/* DWS-native: procedure GUIReloadTextures */

void __stdcall GUIReloadTextures(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_004f1a18(*(undefined4 *)
                (*(int *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x68) + 0x1c) + 0x38));
  return;
}


// --- GUIRemoveDelayState  @0067c9d0  body=28  c=0/3 ---
//   callees: FUN_00770d94, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIRemoveDelayState(const state: String) */

void __stdcall GUIRemoveDelayState(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00770d94(puVar2,state);
  return;
}


// --- GUIResetFonts  @0067de50  body=21  c=0/3 ---
//   callees: FUN_0076c728, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIResetFonts */

void __stdcall GUIResetFonts(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076c728(puVar2,0);
  return;
}


// --- GUISetupDataViewerZone  @0067bc30  body=131  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)
    */

void __stdcall GUISetupDataViewerZone(bool raycastenabled,float size,float offset,float step)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(*(int *)(puVar2 + 0xe8) + 0xb8) + 0x1c) = raycastenabled;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(*(int *)(puVar2 + 0xe8) + 0xb8) + 0x20) = size;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(*(int *)(puVar2 + 0xe8) + 0xb8) + 0x24) = offset;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(*(int *)(puVar2 + 0xe8) + 0xb8) + 0x28) = step;
  return;
}


// --- GUISetupElementFromCollection  @00676990  body=61  c=0/4 ---
//   callees: FUN_0057e844, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUISetupElementFromCollection(index: Integer; const itemname: String) */

void __stdcall GUISetupElementFromCollection(int index,char *itemname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_0057e844(*(undefined4 *)(puVar3 + 0x268),iVar2,itemname);
  }
  return;
}


// --- GUISetupElementFromFile  @00676958  body=55  c=0/4 ---
//   callees: FUN_00770834, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUISetupElementFromFile(index: Integer; const filename: String) */

void __stdcall GUISetupElementFromFile(int index,char *filename)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_00770834(puVar3,iVar2,filename);
  }
  return;
}


// --- GUIShowCursor  @0067de68  body=15  c=0/1 ---
//   callees: FUN_0057a96c


/* DWS-native: procedure GUIShowCursor(show: Boolean) */

void __stdcall GUIShowCursor(bool show)

{
  FUN_0057a96c(show);
  return;
}


// --- GUIStoreElementToFile  @00676920  body=55  c=0/4 ---
//   callees: FUN_007707d0, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIStoreElementToFile(index: Integer; const filename: String) */

void __stdcall GUIStoreElementToFile(int index,char *filename)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_007707d0(puVar3,iVar2,filename);
  }
  return;
}


// --- GUITestElementUnderMouse  @0067caf8  body=19  c=0/3 ---
//   callees: FUN_0076fea0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUITestElementUnderMouse: Integer */

int __stdcall GUITestElementUnderMouse(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  iVar2 = FUN_0076fea0();
  return iVar2;
}


// --- GUIUnloadTextures  @0067c6b8  body=23  c=0/2 ---
//   callees: FUN_008710c8, GetDMScriptRoot


/* DWS-native: procedure GUIUnloadTextures */

void __stdcall GUIUnloadTextures(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008710c8(*(undefined4 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x68) + 0x1c));
  return;
}


// --- GUIUpdateElementUnderMouse  @0067cb0c  body=19  c=0/3 ---
//   callees: FUN_0076feb4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIUpdateElementUnderMouse: Integer */

int __stdcall GUIUpdateElementUnderMouse(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  iVar2 = FUN_0076feb4();
  return iVar2;
}


// --- GUIUpdateKeys  @006754b4  body=11  c=0/1 ---
//   callees: FUN_005a23b4


/* DWS-native: procedure GUIUpdateKeys */

void __stdcall GUIUpdateKeys(void)

{
  FUN_005a23b4(&PTR_LAB_005a21d0);
  return;
}


// --- GUIUpdateKeysUpState  @006754c0  body=11  c=0/1 ---
//   callees: FUN_005a23cc


/* DWS-native: function GUIUpdateKeysUpState: Boolean */

bool __stdcall GUIUpdateKeysUpState(void)

{
  undefined1 uVar1;
  
  uVar1 = FUN_005a23cc(&PTR_LAB_005a21d0);
  return (bool)uVar1;
}


// --- GetGUIAllowEvents  @00677028  body=86  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard:
   Boolean; var focus: Boolean) */

void __stdcall GetGUIAllowEvents(int index,bool *mouse,bool *keyboard,bool *focus)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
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


// --- GetGUIBaseControlVisible  @0067413c  body=17  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIBaseControlVisible(): Boolean */

bool __stdcall GetGUIBaseControlVisible(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return (bool)puVar2[100];
}


// --- GetGUIBoolValue  @00673f90  body=34  c=0/3 ---
//   callees: FUN_0086414c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIBoolValue(const key: String): Boolean */

bool __stdcall GetGUIBoolValue(char *key)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  uVar1 = FUN_0086414c(*(undefined4 *)(puVar3 + 0x2c0),key);
  return (bool)uVar1;
}


// --- GetGUIBoolValueInd  @006740cc  body=34  c=0/3 ---
//   callees: FUN_008643a8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIBoolValueInd(index: Integer): Boolean */

bool __stdcall GetGUIBoolValueInd(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  uVar1 = FUN_008643a8(*(undefined4 *)(puVar3 + 0x2c0),index);
  return (bool)uVar1;
}


// --- GetGUIClickStretchLogicIndex  @00676dd8  body=339  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetGUIClickStretchLogicIndex(): Integer */

int __stdcall GetGUIClickStretchLogicIndex(void)

{
  DMScriptRoot *pDVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar4 = *(int *)&pDVar1->submanager->field_0x68;
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (*(int *)(puVar3 + 0x5c) == *(int *)(iVar4 + 0x120)) {
    return 1;
  }
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (*(int *)(puVar3 + 100) == *(int *)(iVar4 + 0x120)) {
    iVar4 = 2;
  }
  else {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    if (*(int *)(puVar3 + 0x4c) == *(int *)(iVar4 + 0x120)) {
      iVar4 = 3;
    }
    else {
      pTVar2 = (TGameSubManager *)GetDMScriptRoot();
      puVar3 = GetPlayersCollection(pTVar2);
      if (*(int *)(puVar3 + 0x54) == *(int *)(iVar4 + 0x120)) {
        iVar4 = 4;
      }
      else {
        pTVar2 = (TGameSubManager *)GetDMScriptRoot();
        puVar3 = GetPlayersCollection(pTVar2);
        if (*(int *)(puVar3 + 0x60) == *(int *)(iVar4 + 0x120)) {
          iVar4 = 5;
        }
        else {
          pTVar2 = (TGameSubManager *)GetDMScriptRoot();
          puVar3 = GetPlayersCollection(pTVar2);
          if (*(int *)(puVar3 + 0x68) == *(int *)(iVar4 + 0x120)) {
            iVar4 = 6;
          }
          else {
            pTVar2 = (TGameSubManager *)GetDMScriptRoot();
            puVar3 = GetPlayersCollection(pTVar2);
            if (*(int *)(puVar3 + 0x50) == *(int *)(iVar4 + 0x120)) {
              iVar4 = 7;
            }
            else {
              pTVar2 = (TGameSubManager *)GetDMScriptRoot();
              puVar3 = GetPlayersCollection(pTVar2);
              if (*(int *)(puVar3 + 0x58) == *(int *)(iVar4 + 0x120)) {
                iVar4 = 8;
              }
              else {
                pTVar2 = (TGameSubManager *)GetDMScriptRoot();
                puVar3 = GetPlayersCollection(pTVar2);
                if (*(int *)(puVar3 + 0x70) == *(int *)(iVar4 + 0x120)) {
                  iVar4 = 9;
                }
                else {
                  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
                  puVar3 = GetPlayersCollection(pTVar2);
                  if (*(int *)(puVar3 + 0x78) == *(int *)(iVar4 + 0x120)) {
                    iVar4 = 10;
                  }
                  else {
                    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
                    puVar3 = GetPlayersCollection(pTVar2);
                    if (*(int *)(puVar3 + 0x7c) == *(int *)(iVar4 + 0x120)) {
                      iVar4 = 0xb;
                    }
                    else {
                      iVar4 = 0;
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
  return iVar4;
}


// --- GetGUIClipboardAsText  @0067e0b0  body=20  c=0/2 ---
//   callees: FUN_004462e8, FUN_004467d4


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


// --- GetGUIComboBoxCurrent  @0067a384  body=6  c=0/1 ---
//   callees: FUN_005f486c


/* DWS-native: function GetGUIComboBoxCurrent: Integer */

int __stdcall GetGUIComboBoxCurrent(void)

{
  int iVar1;
  
  iVar1 = FUN_005f486c();
  return iVar1;
}


// --- GetGUIComboBoxDropDown  @0067a0ac  body=56  c=0/4 ---
//   callees: FUN_005f6390, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIComboBoxDropDown(index: Integer): Boolean */

bool __stdcall GetGUIComboBoxDropDown(int index)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar3,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    uVar2 = FUN_005f6390(obj);
    return (bool)uVar2;
  }
  return false;
}


// --- GetGUIComboBoxListBoxHandle  @0067a23c  body=78  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIComboBoxListBoxHandle(index: Integer): Integer */

int __stdcall GetGUIComboBoxListBoxHandle(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    obj = *(undefined **)(obj + 0x268);
  }
  if ((obj == (undefined *)0x0) ||
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f44a4), !bVar1)) {
    obj = (undefined *)0x0;
  }
  return (int)obj;
}


// --- GetGUICursorByIndex  @006756f0  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUICursorByIndex(): Integer */

int __stdcall GetGUICursorByIndex(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0xb0);
}


// --- GetGUICursorByName  @00675684  body=87  c=0/4 ---
//   callees: FUN_005a68c0, GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUICursorByName(): String */

char * __stdcall GetGUICursorByName(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
  char **in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  uVar1 = *(undefined4 *)(puVar3 + 0xb0);
  pDVar2 = GetDMScriptRoot();
  iVar4 = FUN_005a68c0(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xf0),uVar1);
  if (iVar4 == 0) {
    _System_LStrAsg(in_stack_00000004,"crDefault");
  }
  else {
    _System_LStrAsg(in_stack_00000004,*(char **)(iVar4 + 0x10));
  }
  return (char *)in_stack_00000004;
}


// --- GetGUICursorIndexByName  @0067c58c  body=44  c=0/2 ---
//   callees: FUN_005a6908, GetDMScriptRoot


/* DWS-native: function GetGUICursorIndexByName(const cursor: String): Integer */

int __stdcall GetGUICursorIndexByName(char *cursor)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005a6908(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0xf0),cursor);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// --- GetGUIDeltaTime  @0067afb4  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function  GetGUIDeltaTime:Float */

float __stdcall GetGUIDeltaTime(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (float)pDVar1->submanager;
}


// --- GetGUIDirectCursorByIndex  @00675820  body=20  c=0/2 ---
//   callees: FUN_007174b4, GetDMScriptRoot


/* DWS-native: function GetGUIDirectCursorByIndex(): Integer */

int __stdcall GetGUIDirectCursorByIndex(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007174b4(pDVar1->submanager);
  return *(int *)(iVar2 + 0x188);
}


// --- GetGUIDirectCursorByName  @006757b4  body=87  c=0/4 ---
//   callees: FUN_005a68c0, FUN_007174b4, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIDirectCursorByName(): String */

char * __stdcall GetGUIDirectCursorByName(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  char **in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_007174b4(pDVar2->submanager);
  uVar1 = *(undefined4 *)(iVar3 + 0x188);
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_005a68c0(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xf0),uVar1);
  if (iVar3 == 0) {
    _System_LStrAsg(in_stack_00000004,"crDefault");
  }
  else {
    _System_LStrAsg(in_stack_00000004,*(char **)(iVar3 + 0x10));
  }
  return (char *)in_stack_00000004;
}


// --- GetGUIFloatValue  @00673f64  body=43  c=0/3 ---
//   callees: FUN_00863fdc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIFloatValue(const key: String): Float */

float __stdcall GetGUIFloatValue(char *key)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_00863fdc(*(undefined4 *)(puVar2 + 0x2c0),key);
  return fVar3;
}


// --- GetGUIFloatValueInd  @00674078  body=43  c=0/3 ---
//   callees: FUN_00864238, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIFloatValueInd(index: Integer): Float */

float __stdcall GetGUIFloatValueInd(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_00864238(*(undefined4 *)(puVar2 + 0x2c0),index);
  return fVar3;
}


// --- GetGUIFocusedElementHandle  @00678894  body=6  c=0/1 ---
//   callees: FUN_00867f24


/* DWS-native: function GetGUIFocusedElementHandle: Integer */

int __stdcall GetGUIFocusedElementHandle(void)

{
  int iVar1;
  
  iVar1 = FUN_00867f24();
  return iVar1;
}


// --- GetGUIFontCharOffsetX  @006778b8  body=111  c=0/7 ---
//   callees: FUN_0053c318, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_RoundFloatToInt


/* DWS-native: function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer */

int __stdcall GetGUIFontCharOffsetX(char *fontname,int ch)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int unaff_ESI;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 != 0) {
      FUN_005a4e78(iVar3);
      unaff_ESI = _System_RoundFloatToInt();
    }
  }
  else {
    unaff_ESI = FUN_0053c318(*(undefined4 *)(iVar3 + 0xc),ch);
  }
  return unaff_ESI;
}


// --- GetGUIFontCharWidth  @00677994  body=120  c=0/8 ---
//   callees: FUN_0053c340, FUN_0053f5b8, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_RoundFloatToInt


/* DWS-native: function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer */

int __stdcall GetGUIFontCharWidth(char *fontname,int ch)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  int unaff_ESI;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 != 0) {
      uVar4 = FUN_005a4e78(iVar3);
      FUN_0053f5b8(uVar4,ch & 0xff);
      unaff_ESI = _System_RoundFloatToInt();
    }
  }
  else {
    unaff_ESI = FUN_0053c340(*(undefined4 *)(iVar3 + 0xc),ch);
  }
  return unaff_ESI;
}


// --- GetGUIFontCollectionFileName  @0067de14  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIFontCollectionFileName: String */

char * __stdcall GetGUIFontCollectionFileName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)&pDVar1->submanager->field_0x50 + 0xfc));
  return (char *)in_stack_00000004;
}


// --- GetGUIHintWaitDelay  @0067c650  body=28  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIHintWaitDelay: Float */

float __stdcall GetGUIHintWaitDelay(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x290);
}


// --- GetGUIIntValue  @00673f18  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _StateMachine_GetVariableInt


/* DWS-native: function GetGUIIntValue(const key: String): Integer */

int __stdcall GetGUIIntValue(char *key)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = _StateMachine_GetVariableInt(*(undefined4 *)(puVar2 + 0x2c0),key);
  return iVar3;
}


// --- GetGUIIntValueInd  @0067402c  body=34  c=0/3 ---
//   callees: FUN_008642f8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIIntValueInd(index: Integer): Integer */

int __stdcall GetGUIIntValueInd(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_008642f8(*(undefined4 *)(puVar2 + 0x2c0),index);
  return iVar3;
}


// --- GetGUIKeyDoubleDelay  @0067c614  body=28  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIKeyDoubleDelay: Float */

float __stdcall GetGUIKeyDoubleDelay(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x28c);
}


// --- GetGUIKeyRepeatDelay  @0067c5d8  body=28  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIKeyRepeatDelay: Float */

float __stdcall GetGUIKeyRepeatDelay(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x288);
}


// --- GetGUILoadProgressBarActiveIndex  @00676498  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUILoadProgressBarActiveIndex(): Integer */

int __stdcall GetGUILoadProgressBarActiveIndex(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(pDVar1->submanager->path_pool_holder + 0x5c);
}


// --- GetGUILoadProgressBarActiveName  @006764a8  body=48  c=0/2 ---
//   callees: FUN_005dcc9c, GetDMScriptRoot


/* DWS-native: function GetGUILoadProgressBarActiveName(): String */

char * __stdcall GetGUILoadProgressBarActiveName(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x5c);
  pDVar2 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_005dcc9c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x108),
                                uVar1,in_stack_00000004);
  return pcVar3;
}


// --- GetGUIMinimapUnderMouse  @0067883c  body=31  c=0/3 ---
//   callees: FUN_0076c7f0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMinimapUnderMouse:Boolean */

bool __stdcall GetGUIMinimapUnderMouse(void)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  uVar1 = FUN_0076c7f0(puVar3,*(undefined4 *)(puVar3 + 0x368),*(undefined4 *)(puVar3 + 0x36c));
  return (bool)uVar1;
}


// --- GetGUIMinimapZoom  @0067639c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetGUIMinimapZoom(): Float */

float __stdcall GetGUIMinimapZoom(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 0x11c) + 0x210);
}


// --- GetGUIPageControlActivePage  @0067a7b8  body=56  c=0/4 ---
//   callees: FUN_005f6ae4, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIPageControlActivePage(aindex: Integer): Integer */

int __stdcall GetGUIPageControlActivePage(int aindex)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f67f8), bVar1)) {
    iVar3 = FUN_005f6ae4(obj);
    return iVar3;
  }
  return 0;
}


// --- GetGUIPageControlAddNewPage  @0067a738  body=69  c=0/4 ---
//   callees: FUN_005f6a30, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag:
   Integer): Integer */

int __stdcall GetGUIPageControlAddNewPage(int aindex,char *sname,int atag)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f67f8), bVar1)) {
    iVar3 = FUN_005f6a30(obj,sname);
    if (iVar3 == 0) {
      return 0;
    }
    *(int *)(iVar3 + 0xc) = atag;
    return iVar3;
  }
  return 0;
}


// --- GetGUIPreviousMouseCoord  @0067878c  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GetGUIPreviousMouseCoord(var ax, ay: Integer) */

void __stdcall GetGUIPreviousMouseCoord(int *ax,int ay)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *ax = *(int *)(puVar2 + 0x360);
  *(undefined4 *)ay = *(undefined4 *)(puVar2 + 0x364);
  return;
}


// --- GetGUISaveProgressBarActiveIndex  @00676458  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUISaveProgressBarActiveIndex(): Integer */

int __stdcall GetGUISaveProgressBarActiveIndex(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(pDVar1->submanager->path_pool_holder + 0x60);
}


// --- GetGUISaveProgressBarActiveName  @00676468  body=48  c=0/2 ---
//   callees: FUN_005dcc9c, GetDMScriptRoot


/* DWS-native: function GetGUISaveProgressBarActiveName(): String */

char * __stdcall GetGUISaveProgressBarActiveName(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x60);
  pDVar2 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_005dcc9c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x108),
                                uVar1,in_stack_00000004);
  return pcVar3;
}


// --- GetGUISelectionEnable  @00675850  body=3  c=0/0 ---


/* DWS-native: function GetGUISelectionEnable(): Boolean */

bool __stdcall GetGUISelectionEnable(void)

{
  return false;
}


// --- GetGUIShiftStateAlt  @00675400  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateAlt(): Boolean */

bool __stdcall GetGUIShiftStateAlt(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 2) != 0) {
    return true;
  }
  return false;
}


// --- GetGUIShiftStateCtrl  @0067541c  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateCtrl(): Boolean */

bool __stdcall GetGUIShiftStateCtrl(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 4) != 0) {
    return true;
  }
  return false;
}


// --- GetGUIShiftStateDouble  @006753c8  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateDouble(): Boolean */

bool __stdcall GetGUIShiftStateDouble(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 0x40) != 0) {
    return true;
  }
  return false;
}


// --- GetGUIShiftStateLeft  @00675374  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateLeft(): Boolean */

bool __stdcall GetGUIShiftStateLeft(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 8) != 0) {
    return true;
  }
  return false;
}


// --- GetGUIShiftStateMiddle  @006753ac  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateMiddle(): Boolean */

bool __stdcall GetGUIShiftStateMiddle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 0x20) != 0) {
    return true;
  }
  return false;
}


// --- GetGUIShiftStateRight  @00675390  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateRight(): Boolean */

bool __stdcall GetGUIShiftStateRight(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 0x10) != 0) {
    return true;
  }
  return false;
}


// --- GetGUIShiftStateShift  @006753e4  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGUIShiftStateShift(): Boolean */

bool __stdcall GetGUIShiftStateShift(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(byte *)(*(int *)&pDVar1->submanager->field_0x68 + 0x114) & 1) != 0) {
    return true;
  }
  return false;
}


// --- GetGUITextureHeight  @0067c894  body=188  c=0/9 ---
//   callees: FUN_004bfa1c, FUN_004c0464, FUN_004c04c8, FUN_004ed140, FUN_004ef158, FUN_004f0d48, FUN_00710070, GetDMScriptRoot, ... +1 more


/* DWS-native: function GetGUITextureHeight(const libmaterialname: String): Integer */

int __stdcall GetGUITextureHeight(char *libmaterialname)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_004f0d48(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(*(int *)&pDVar2->submanager->field_0x50 + 0x68)
                                          + 0x1c) + 0x38) + 0x34),libmaterialname);
  if (iVar3 == 0) {
    return 0;
  }
  FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
  cVar1 = FUN_004ed140();
  if (cVar1 != '\0') goto LAB_0067c929;
  iVar4 = FUN_004bfa1c();
  if (iVar4 == 0) {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_00710070(pDVar2->submanager);
    if (*(int *)(iVar4 + 0x50) == 0) goto LAB_0067c904;
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_00710070(pDVar2->submanager);
    iVar4 = *(int *)(*(int *)(iVar4 + 0x50) + 0x20);
  }
  else {
LAB_0067c904:
    iVar4 = 0;
  }
  if (iVar4 != 0) {
    FUN_004c0464(iVar4);
  }
  piVar5 = (int *)FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
  (**(code **)(*piVar5 + 0x14))();
  if (iVar4 != 0) {
    FUN_004c04c8(iVar4);
  }
LAB_0067c929:
  FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
  iVar3 = _System_RoundFloatToInt();
  return iVar3;
}


// --- GetGUITextureWidth  @0067c7d8  body=188  c=0/9 ---
//   callees: FUN_004bfa1c, FUN_004c0464, FUN_004c04c8, FUN_004ed140, FUN_004ef158, FUN_004f0d48, FUN_00710070, GetDMScriptRoot, ... +1 more


/* DWS-native: function GetGUITextureWidth(const libmaterialname: String): Integer */

int __stdcall GetGUITextureWidth(char *libmaterialname)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_004f0d48(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(*(int *)&pDVar2->submanager->field_0x50 + 0x68)
                                          + 0x1c) + 0x38) + 0x34),libmaterialname);
  if (iVar3 == 0) {
    return 0;
  }
  FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
  cVar1 = FUN_004ed140();
  if (cVar1 != '\0') goto LAB_0067c86d;
  iVar4 = FUN_004bfa1c();
  if (iVar4 == 0) {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_00710070(pDVar2->submanager);
    if (*(int *)(iVar4 + 0x50) == 0) goto LAB_0067c848;
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_00710070(pDVar2->submanager);
    iVar4 = *(int *)(*(int *)(iVar4 + 0x50) + 0x20);
  }
  else {
LAB_0067c848:
    iVar4 = 0;
  }
  if (iVar4 != 0) {
    FUN_004c0464(iVar4);
  }
  piVar5 = (int *)FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
  (**(code **)(*piVar5 + 0x14))();
  if (iVar4 != 0) {
    FUN_004c04c8(iVar4);
  }
LAB_0067c86d:
  FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
  iVar3 = _System_RoundFloatToInt();
  return iVar3;
}


// --- GetGUIValue  @00673ec8  body=37  c=0/3 ---
//   callees: FUN_00863fb4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIValue(const key: String): String */

char * __stdcall GetGUIValue(char *key)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  pcVar3 = (char *)FUN_00863fb4(*(undefined4 *)(puVar2 + 0x2c0),in_stack_00000008,key);
  return pcVar3;
}


// --- GetGUIValueInd  @00674004  body=37  c=0/3 ---
//   callees: FUN_00864210, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIValueInd(index: Integer): String */

char * __stdcall GetGUIValueInd(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  pcVar3 = (char *)FUN_00864210(*(undefined4 *)(puVar2 + 0x2c0),in_stack_00000008,index);
  return pcVar3;
}


// --- GetGUIVisibleStretchBrushVisualizer  @00676a60  body=20  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: function GetGUIVisibleStretchBrushVisualizer(): Boolean */

bool __stdcall GetGUIVisibleStretchBrushVisualizer(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00742070(*(undefined4 *)&pDVar1->submanager->field_0x68);
  return (bool)*(undefined1 *)(iVar2 + 100);
}


// --- GetGUIWrappedTextByFont  @00677a40  body=157  c=0/8 ---
//   callees: FUN_0053cbac, FUN_0053f200, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIWrappedTextByFont(const fontname: String; const text: String; width:
   Integer): String */

char * __stdcall GetGUIWrappedTextByFont(char *fontname,char *text,int width)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 uVar5;
  int in_stack_00000010;
  float fVar6;
  
  pcVar4 = fontname;
  _System_LStrAsg((char **)fontname,(char *)width);
  if ((width != 0) && (0 < in_stack_00000010)) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
    iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),text);
    if (iVar3 == 0) {
      pDVar1 = GetDMScriptRoot();
      iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),text);
      pcVar4 = (char *)0x0;
      if (iVar3 != 0) {
        fVar6 = (float)in_stack_00000010;
        uVar5 = FUN_005a4e78(iVar3);
        pcVar4 = (char *)FUN_0053f200(uVar5,width,0xd,fontname,fVar6);
      }
    }
    else {
      pcVar4 = (char *)FUN_0053cbac(*(undefined4 *)(iVar3 + 0xc),width,in_stack_00000010,fontname,0)
      ;
    }
  }
  return pcVar4;
}


// --- GetGUIWrappedTextFormatByFont  @0067ccc8  body=157  c=0/8 ---
//   callees: FUN_0053cbac, FUN_0053f200, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIWrappedTextFormatByFont(const fontname, text: String; width: Integer):
   String */

char * __stdcall GetGUIWrappedTextFormatByFont(char *fontname,char *text,int width)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 uVar5;
  int in_stack_00000010;
  float fVar6;
  
  pcVar4 = fontname;
  _System_LStrAsg((char **)fontname,(char *)width);
  if ((width != 0) && (0 < in_stack_00000010)) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
    iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),text);
    if (iVar3 == 0) {
      pDVar1 = GetDMScriptRoot();
      iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),text);
      pcVar4 = (char *)0x0;
      if (iVar3 != 0) {
        fVar6 = (float)in_stack_00000010;
        uVar5 = FUN_005a4e78(iVar3);
        pcVar4 = (char *)FUN_0053f200(uVar5,width,0xd,fontname,fVar6);
      }
    }
    else {
      pcVar4 = (char *)FUN_0053cbac(*(undefined4 *)(iVar3 + 0xc),width,in_stack_00000010,fontname,1)
      ;
    }
  }
  return pcVar4;
}


// --- GetGUIWrappedWideTextByFont  @00677ae0  body=268  c=0/13 ---
//   callees: FUN_00405688, FUN_00405b84, FUN_00405cf8, FUN_004a6e54, FUN_0053cbac, FUN_0053f3dc, FUN_005a4734, FUN_005a4e78, ... +5 more


/* DWS-native: procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width:
   Integer) */

void __stdcall GetGUIWrappedWideTextByFont(char *fontname,int arg,int width)

{
  undefined1 *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  int iVar5;
  undefined2 extraout_var;
  int *in_FS_OFFSET;
  undefined4 *in_stack_ffffffcc;
  undefined4 uVar6;
  float fVar7;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_10;
  char *local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  local_10 = 0;
  puStack_28 = &LAB_00677bec;
  puStack_2c = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_2c;
  iVar2 = FUN_004a6e54(arg,0,0xff);
  if (0 < width) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar3->submanager);
    iVar5 = FUN_005a4734(*(undefined4 *)(puVar4 + 0x26c),fontname);
    if (iVar5 == 0) {
      pDVar3 = GetDMScriptRoot();
      iVar5 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x100),fontname
                          );
      if (iVar5 != 0) {
        fVar7 = (float)width;
        in_stack_ffffffcc = &local_10;
        uVar6 = FUN_005a4e78(iVar5);
        FUN_0053f3dc(uVar6,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4),CONCAT22(extraout_var,0xd),
                     in_stack_ffffffcc,fVar7);
        FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_10);
      }
    }
    else {
      uVar6 = 0;
      in_stack_ffffffcc = &local_8;
      FUN_00405688(&local_c,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4));
      FUN_0053cbac(*(undefined4 *)(iVar5 + 0xc),local_c,width,in_stack_ffffffcc,uVar6);
      FUN_00405cf8(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
    }
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = (int)in_stack_ffffffcc;
  puStack_2c = &LAB_00677bf3;
  _System_WStrClr(&local_10,in_stack_ffffffcc,puVar1);
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- GetGUIWrappedWideTextFormatByFont  @0067cd68  body=268  c=0/13 ---
//   callees: FUN_00405688, FUN_00405b84, FUN_00405cf8, FUN_004a6e54, FUN_0053cbac, FUN_0053f3dc, FUN_005a4734, FUN_005a4e78, ... +5 more


/* DWS-native: procedure GetGUIWrappedWideTextFormatByFont(const fontname: String; arg, width:
   Integer) */

void __stdcall GetGUIWrappedWideTextFormatByFont(char *fontname,int arg,int width)

{
  undefined1 *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  int iVar5;
  undefined2 extraout_var;
  int *in_FS_OFFSET;
  undefined4 *in_stack_ffffffcc;
  undefined4 uVar6;
  float fVar7;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_10;
  char *local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  local_10 = 0;
  puStack_28 = &LAB_0067ce74;
  puStack_2c = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_2c;
  iVar2 = FUN_004a6e54(arg,0,0xff);
  if (0 < width) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar3->submanager);
    iVar5 = FUN_005a4734(*(undefined4 *)(puVar4 + 0x26c),fontname);
    if (iVar5 == 0) {
      pDVar3 = GetDMScriptRoot();
      iVar5 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x100),fontname
                          );
      if (iVar5 != 0) {
        fVar7 = (float)width;
        in_stack_ffffffcc = &local_10;
        uVar6 = FUN_005a4e78(iVar5);
        FUN_0053f3dc(uVar6,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4),CONCAT22(extraout_var,0xd),
                     in_stack_ffffffcc,fVar7);
        FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_10);
      }
    }
    else {
      uVar6 = 1;
      in_stack_ffffffcc = &local_8;
      FUN_00405688(&local_c,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar2 * 4));
      FUN_0053cbac(*(undefined4 *)(iVar5 + 0xc),local_c,width,in_stack_ffffffcc,uVar6);
      FUN_00405cf8(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
    }
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = (int)in_stack_ffffffcc;
  puStack_2c = &LAB_0067ce7b;
  _System_WStrClr(&local_10,in_stack_ffffffcc,puVar1);
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- IsGUIShortcutPressed  @00676870  body=43  c=0/3 ---
//   callees: FUN_00770440, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function IsGUIShortcutPressed(const name: String): Boolean */

bool __stdcall IsGUIShortcutPressed(char *name)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  bool bVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_00770440(puVar2,name);
  if (iVar3 == 0) {
    bVar4 = false;
  }
  else {
    bVar4 = *(char *)(iVar3 + 0x20) == '\x01';
  }
  return bVar4;
}


// --- SetGUIAllowDrag  @00676f2c  body=72  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIAllowDrag(index: Integer; drag: Boolean) */

void __stdcall SetGUIAllowDrag(int index,bool drag)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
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


// --- SetGUIAllowEvents  @00676f78  body=164  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus:
   Boolean) */

void __stdcall SetGUIAllowEvents(int index,bool mouse,bool keyboard,bool focus)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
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


// --- SetGUIAllowMouseButtons  @00677080  body=108  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle:
   Boolean) */

void __stdcall SetGUIAllowMouseButtons(int index,bool btnleft,bool btnright,bool btnmiddle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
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


// --- SetGUIBaseControlVisible  @00674150  body=28  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIBaseControlVisible(visible: Boolean) */

void __stdcall SetGUIBaseControlVisible(bool visible)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetGUIRoot((undefined *)pDVar1->submanager);
  (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  return;
}


// --- SetGUIBoolValue  @00673fb4  body=37  c=0/3 ---
//   callees: FUN_008641d8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIBoolValue(const key: String; value: Boolean) */

void __stdcall SetGUIBoolValue(char *key,bool value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_008641d8(*(undefined4 *)(puVar2 + 0x2c0),key,value);
  return;
}


// --- SetGUIBoolValueInd  @006740f0  body=37  c=0/3 ---
//   callees: FUN_0086444c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetGUIBoolValueInd(int index,bool value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0086444c(*(undefined4 *)(puVar2 + 0x2c0),index,value);
  return;
}


// --- SetGUICameraControl  @00678760  body=43  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUICameraControl(index: Integer) */

void __stdcall SetGUICameraControl(int index)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = GetCollectionItemByIndex(pDVar1,index);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(undefined4 *)(puVar3 + 0x2ac) = uVar2;
  return;
}


// --- SetGUIClickStretchLogicByIndex  @00676bec  body=444  c=0/3 ---
//   callees: FUN_007424fc, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetGUIClickStretchLogicByIndex(logicindex: Integer) */

void __stdcall SetGUIClickStretchLogicByIndex(int logicindex)

{
  undefined4 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  DMScriptRoot *pDVar4;
  
  switch(logicindex) {
  default:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x74);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 1:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x5c);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 2:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 100);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 3:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x4c);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 4:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x54);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 5:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x60);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 6:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x68);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 7:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x50);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 8:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x58);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 9:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x70);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 10:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x78);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
    break;
  case 0xb:
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar1 = *(undefined4 *)(puVar3 + 0x7c);
    pDVar4 = GetDMScriptRoot();
    FUN_007424fc(*(undefined4 *)&pDVar4->submanager->field_0x68,uVar1);
  }
  return;
}


// --- SetGUIClipboardAsText  @0067e0c4  body=20  c=0/2 ---
//   callees: FUN_00446368, FUN_004467d4


/* DWS-native: procedure SetGUIClipboardAsText(const v: String) */

void __stdcall SetGUIClipboardAsText(char *v)

{
  undefined4 uVar1;
  
  uVar1 = FUN_004467d4();
  FUN_00446368(uVar1,v);
  return;
}


// --- SetGUIComboBoxDropDown  @0067a068  body=67  c=0/5 ---
//   callees: FUN_005f629c, FUN_005f62c0, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean) */

void __stdcall SetGUIComboBoxDropDown(int index,bool adropdown)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      if (adropdown) {
        FUN_005f62c0(obj);
      }
      else {
        FUN_005f629c(obj);
      }
    }
  }
  return;
}


// --- SetGUICursorByIndex  @00675664  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUICursorByIndex(cursor: Integer) */

void __stdcall SetGUICursorByIndex(int cursor)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(int *)(puVar2 + 0xb0) = cursor;
  return;
}


// --- SetGUICursorByName  @0067560c  body=85  c=0/3 ---
//   callees: FUN_005a6908, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUICursorByName(const cursor: String) */

void __stdcall SetGUICursorByName(char *cursor)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005a6908(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0xf0),cursor);
  if (iVar2 == 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    *(undefined4 *)(puVar3 + 0xb0) = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    *(undefined4 *)(puVar3 + 0xb0) = *(undefined4 *)(iVar2 + 0xc);
  }
  return;
}


// --- SetGUIDirectCursorByIndex  @00675780  body=51  c=0/4 ---
//   callees: FUN_005a6b60, FUN_007174b4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIDirectCursorByIndex(value: Integer) */

void __stdcall SetGUIDirectCursorByIndex(int value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(int *)(puVar2 + 0xb0) = value;
  pDVar1 = GetDMScriptRoot();
  uVar3 = FUN_007174b4(pDVar1->submanager);
  FUN_005a6b60(uVar3,value);
  return;
}


// --- SetGUIDirectCursorByName  @00675704  body=124  c=0/5 ---
//   callees: FUN_005a6908, FUN_005a6b60, FUN_007174b4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIDirectCursorByName(const value: String) */

void __stdcall SetGUIDirectCursorByName(char *value)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *puVar4;
  undefined4 uVar5;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_005a6908(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xf0),value);
  if (iVar3 == 0) {
    pDVar2 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
    *(undefined4 *)(puVar4 + 0xb0) = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
    *(undefined4 *)(puVar4 + 0xb0) = *(undefined4 *)(iVar3 + 0xc);
  }
  pDVar2 = GetDMScriptRoot();
  puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
  uVar1 = *(undefined4 *)(puVar4 + 0xb0);
  pDVar2 = GetDMScriptRoot();
  uVar5 = FUN_007174b4(pDVar2->submanager);
  FUN_005a6b60(uVar5,uVar1);
  return;
}


// --- SetGUIFloatValue  @00673f3c  body=37  c=0/3 ---
//   callees: FUN_00864040, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIFloatValue(const key: String; value: Float) */

void __stdcall SetGUIFloatValue(char *key,float value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00864040(*(undefined4 *)(puVar2 + 0x2c0),key,extraout_ECX,value);
  return;
}


// --- SetGUIFloatValueInd  @006740a4  body=37  c=0/3 ---
//   callees: FUN_0086429c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIFloatValueInd(index: Integer; value: Float) */

void __stdcall SetGUIFloatValueInd(int index,float value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0086429c(*(undefined4 *)(puVar2 + 0x2c0),index,extraout_ECX,value);
  return;
}


// --- SetGUIFontCharOffsetX  @00677928  body=105  c=0/6 ---
//   callees: FUN_0053c32c, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer) */

void __stdcall SetGUIFontCharOffsetX(char *fontname,int ch,int val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 != 0) {
      iVar3 = FUN_005a4e78(iVar3);
      *(float *)(iVar3 + 0xfc) = (float)val;
    }
  }
  else {
    FUN_0053c32c(*(undefined4 *)(iVar3 + 0xc),ch,val);
  }
  return;
}


// --- SetGUIFontCharWidth  @00677a0c  body=52  c=0/4 ---
//   callees: FUN_0053c354, FUN_005a4734, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer) */

void __stdcall SetGUIFontCharWidth(char *fontname,int ch,int val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 != 0) {
    FUN_0053c354(*(undefined4 *)(iVar3 + 0xc),ch,val);
  }
  return;
}


// --- SetGUIFontCollectionFileName  @0067de34  body=26  c=0/2 ---
//   callees: FUN_00753914, GetDMScriptRoot


/* DWS-native: procedure SetGUIFontCollectionFileName(const val: String) */

void __stdcall SetGUIFontCollectionFileName(char *val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00753914(*(undefined4 *)&pDVar1->submanager->field_0x50,val);
  return;
}


// --- SetGUIHintWaitDelay  @0067c630  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIHintWaitDelay(const val: Float) */

void __stdcall SetGUIHintWaitDelay(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x290) = val;
  return;
}


// --- SetGUIIntValue  @00673ef0  body=37  c=0/3 ---
//   callees: FUN_008640f4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIIntValue(const key: String; value: Integer) */

void __stdcall SetGUIIntValue(char *key,int value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_008640f4(*(undefined4 *)(puVar2 + 0x2c0),key,value);
  return;
}


// --- SetGUIIntValueInd  @00674050  body=37  c=0/3 ---
//   callees: FUN_00864350, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIIntValueInd(index: Integer; value: Integer) */

void __stdcall SetGUIIntValueInd(int index,int value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00864350(*(undefined4 *)(puVar2 + 0x2c0),index,value);
  return;
}


// --- SetGUIKeyDoubleDelay  @0067c5f4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIKeyDoubleDelay(const val: Float) */

void __stdcall SetGUIKeyDoubleDelay(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x28c) = val;
  return;
}


// --- SetGUIKeyRepeatDelay  @0067c5b8  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIKeyRepeatDelay(const val: Float) */

void __stdcall SetGUIKeyRepeatDelay(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x288) = val;
  return;
}


// --- SetGUILoadProgressBarActiveIndex  @006763c0  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetGUILoadProgressBarActiveIndex(index: Integer) */

void __stdcall SetGUILoadProgressBarActiveIndex(int index)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)(pDVar1->submanager->path_pool_holder + 0x5c) = index;
  return;
}


// --- SetGUILoadProgressBarActiveName  @006763d8  body=50  c=0/2 ---
//   callees: FUN_005dcc24, GetDMScriptRoot


/* DWS-native: procedure SetGUILoadProgressBarActiveName(const name: String) */

void __stdcall SetGUILoadProgressBarActiveName(char *name)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_005dcc24(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x108),name);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x5c) = uVar2;
  return;
}


// --- SetGUIMinimapZoom  @00676378  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetGUIMinimapZoom(zoom: Float) */

void __stdcall SetGUIMinimapZoom(float zoom)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(puVar2 + 0x11c) + 0x210) = zoom;
  return;
}


// --- SetGUIPageControlActivePage  @0067a828  body=92  c=0/4 ---
//   callees: FUN_005f6af0, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer) */

void __stdcall SetGUIPageControlActivePage(int aindex,int apageindex)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined *obj_00;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  pDVar2 = GetDMScriptRoot();
  obj_00 = (undefined *)GetCollectionItemByIndex(pDVar2,apageindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f67f8), bVar1)) {
    if ((obj_00 != (undefined *)0x0) &&
       (bVar1 = _System_IsClass(obj_00,(undefined *)&PTR_FUN_005f65e8), !bVar1)) {
      return;
    }
    FUN_005f6af0(obj,obj_00);
  }
  return;
}


// --- SetGUIPageControlActivePageByName  @0067a7f0  body=55  c=0/4 ---
//   callees: FUN_005f6b10, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)
    */

void __stdcall SetGUIPageControlActivePageByName(int aindex,char *spagename)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f67f8);
    if (bVar1) {
      FUN_005f6b10(obj,spagename);
    }
  }
  return;
}


// --- SetGUIPlayerByHandle  @0067b714  body=26  c=0/2 ---
//   callees: FUN_00740878, GetDMScriptRoot


/* DWS-native: procedure SetGUIPlayerByHandle(plhandle: Integer) */

void __stdcall SetGUIPlayerByHandle(int plhandle)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00740878(*(undefined4 *)&pDVar1->submanager->field_0x68,plhandle);
  return;
}


// --- SetGUISaveProgressBarActiveIndex  @0067640c  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetGUISaveProgressBarActiveIndex(index: Integer) */

void __stdcall SetGUISaveProgressBarActiveIndex(int index)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)(pDVar1->submanager->path_pool_holder + 0x60) = index;
  return;
}


// --- SetGUISaveProgressBarActiveName  @00676424  body=50  c=0/2 ---
//   callees: FUN_005dcc24, GetDMScriptRoot


/* DWS-native: procedure SetGUISaveProgressBarActiveName(const name: String) */

void __stdcall SetGUISaveProgressBarActiveName(char *name)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_005dcc24(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x108),name);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x60) = uVar2;
  return;
}


// --- SetGUISelectionEnable  @00675848  body=7  c=0/0 ---


/* DWS-native: procedure SetGUISelectionEnable(enable: Boolean) */

void __stdcall SetGUISelectionEnable(bool enable)

{
  return;
}


// --- SetGUIStretchBrushRenderAddMode  @00676a90  body=32  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean) */

void __stdcall SetGUIStretchBrushRenderAddMode(bool bvalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00742070(*(undefined4 *)&pDVar1->submanager->field_0x68);
  *(bool *)(iVar2 + 0x10c) = bvalue;
  return;
}


// --- SetGUIValue  @00673ea0  body=37  c=0/3 ---
//   callees: FUN_00863fd0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIValue(const key: String; const value: String) */

void __stdcall SetGUIValue(char *key,char *value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00863fd0(*(undefined4 *)(puVar2 + 0x2c0),key,value);
  return;
}


// --- SetGUIValueInd  @00673fdc  body=37  c=0/3 ---
//   callees: FUN_0086422c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIValueInd(index: Integer; const value: String) */

void __stdcall SetGUIValueInd(int index,char *value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0086422c(*(undefined4 *)(puVar2 + 0x2c0),index,value);
  return;
}


// --- SetGUIVisibleStretchBrushRender  @00676a74  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetGUIVisibleStretchBrushRender(brender: Boolean) */

void __stdcall SetGUIVisibleStretchBrushRender(bool brender)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)&pDVar1->submanager->field_0x68 + 0x136) = brender;
  return;
}


// --- SetGUIVisibleStretchBrushVisualizer  @006769d0  body=143  c=0/8 ---
//   callees: FUN_007415a0, FUN_00742070, FUN_00742a2c, FUN_00795ccc, FUN_00795d20, FUN_00795e18, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)
    */

void __stdcall SetGUIVisibleStretchBrushVisualizer(int plhandle,bool busetarget)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TPlayer *pTVar3;
  undefined4 uVar4;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_007415a0(*(undefined4 *)&pDVar2->submanager->field_0x68,2);
  if (cVar1 == '\0') {
    pDVar2 = GetDMScriptRoot();
    pTVar3 = ValidatePlayerHandle((undefined *)pDVar2,plhandle);
    if (pTVar3 == (TPlayer *)0x0) {
      pDVar2 = GetDMScriptRoot();
      uVar4 = FUN_00742070(*(undefined4 *)&pDVar2->submanager->field_0x68);
      FUN_00795ccc(uVar4,0);
    }
    else {
      pDVar2 = GetDMScriptRoot();
      FUN_00742070(*(undefined4 *)&pDVar2->submanager->field_0x68);
      FUN_00795d20();
    }
    pDVar2 = GetDMScriptRoot();
    FUN_00742a2c(*(undefined4 *)&pDVar2->submanager->field_0x68,busetarget);
    if (pTVar3 != (TPlayer *)0x0) {
      pDVar2 = GetDMScriptRoot();
      uVar4 = FUN_00742070(*(undefined4 *)&pDVar2->submanager->field_0x68);
      FUN_00795e18(uVar4,*(undefined4 *)&pTVar3->field_0x48);
    }
  }
  return;
}


